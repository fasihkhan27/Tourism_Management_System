import os, secrets, getpass
from functools import wraps
from pathlib import Path
import psycopg
from dotenv import load_dotenv
from psycopg import sql
from psycopg.rows import dict_row
from flask import Flask, render_template, request, redirect, url_for, session, flash, abort
from werkzeug.security import generate_password_hash, check_password_hash

load_dotenv(Path(__file__).with_name(".env"))
app = Flask(__name__)
app.secret_key = os.getenv("SECRET_KEY") or secrets.token_hex(32)

TABLES = {
    "destinations": ["name", "district", "season", "fee", "desc"],
    "hotels": ["name", "district", "destination_name", "stars"],
    "rooms": ["hotel_id", "room_type", "price", "capacity", "qty"],
    "tourists": ["name", "email", "phone", "nationality"],
    "bookings": ["tourist_id", "room_id", "checkin", "checkout", "guests", "status"],
    "payments": ["booking_id", "amount", "status"],
    "reviews": ["destination_id", "rating"],
}
REFS = {
    "hotel_id": "SELECT id, name AS label FROM hotels ORDER BY name",
    "tourist_id": "SELECT id, name AS label FROM tourists ORDER BY name",
    "room_id": "SELECT r.id, h.name || ' - ' || r.room_type AS label FROM rooms r JOIN hotels h ON h.id=r.hotel_id ORDER BY 2",
    "booking_id": "SELECT id, 'Booking ' || id AS label FROM bookings ORDER BY id",
    "destination_id": "SELECT id, name AS label FROM destinations ORDER BY name",
}
TYPES = dict.fromkeys(["fee","stars","price","capacity","qty","guests","amount","rating"], "number")
TYPES |= {"checkin": "date", "checkout": "date", "email": "email"}

def connect(db=None, **kw):
    return psycopg.connect(host=os.getenv("DB_HOST", "localhost"), port=os.getenv("DB_PORT", "5432"),
        dbname=db or os.getenv("DB_NAME", "gb_tourism_db"), user=os.getenv("DB_USER", "postgres"),
        password=os.getenv("DB_PASSWORD", ""), row_factory=dict_row, **kw)

def query(q, args=()):
    with connect() as con:
        cur = con.execute(q, args or None)
        return cur.fetchall() if cur.description else []

def init_db():
    name = os.getenv("DB_NAME", "gb_tourism_db")
    with connect("postgres", autocommit=True) as con:
        if not con.execute("SELECT 1 FROM pg_database WHERE datname=%s", (name,)).fetchone():
            con.execute(sql.SQL("CREATE DATABASE {}").format(sql.Identifier(name)))
    if query("SELECT to_regclass('public.destinations') AS t")[0]["t"] is None:
        query(Path(__file__).with_name("database.sql").read_text(encoding="utf-8"))

@app.cli.command("setup")
def setup():
    """Create the database if needed, then add a login user."""
    init_db()
    query("CREATE TABLE IF NOT EXISTS app_users (username text PRIMARY KEY, password_hash text NOT NULL)")
    for t in TABLES:
        query(f"SELECT setval('public.{t}_id_seq', GREATEST((SELECT COALESCE(MAX(id),1) FROM public.{t}), (SELECT last_value FROM public.{t}_id_seq)))")
    name, pw = input("New username: ").strip(), getpass.getpass("New password: ")
    query("INSERT INTO app_users VALUES (%s,%s) ON CONFLICT (username) DO UPDATE SET password_hash=EXCLUDED.password_hash",
          (name, generate_password_hash(pw)))
    print("Setup done.")

@app.before_request
def csrf():
    session.setdefault("csrf", secrets.token_hex(16))
    if request.method == "POST" and request.form.get("csrf") != session["csrf"]:
        abort(400)

def login_required(f):
    @wraps(f)
    def wrapper(*a, **k):
        return f(*a, **k) if "user" in session else redirect(url_for("login"))
    return wrapper

@app.route("/", methods=["GET", "POST"])
def login():
    if request.method == "POST":
        rows = query("SELECT * FROM app_users WHERE username=%s", (request.form["username"],))
        if rows and check_password_hash(rows[0]["password_hash"], request.form["password"]):
            session.clear()
            session["user"] = rows[0]["username"]
            return redirect(url_for("dashboard"))
        flash("Wrong username or password.")
    return render_template("login.html")

@app.post("/logout")
def logout():
    session.clear()
    return redirect(url_for("login"))

@app.route("/dashboard")
@login_required
def dashboard():
    counts = {t: query(f"SELECT COUNT(*) AS n FROM {t}")[0]["n"] for t in ["destinations", "hotels", "tourists", "bookings"]}
    money = query("""SELECT COALESCE(SUM(amount) FILTER (WHERE status='Paid'),0) AS paid,
        COALESCE(SUM(amount) FILTER (WHERE status='Pending'),0) AS pending FROM payments""")[0]
    places = query("""SELECT d.*, ROUND(AVG(v.rating),1) AS rating FROM destinations d
        LEFT JOIN reviews v ON v.destination_id=d.id GROUP BY d.id ORDER BY d.id""")
    recent = query("""SELECT b.id, t.name AS tourist, h.name || ' - ' || r.room_type AS room, b.checkin, b.checkout, b.status
        FROM bookings b JOIN tourists t ON t.id=b.tourist_id JOIN rooms r ON r.id=b.room_id
        JOIN hotels h ON h.id=r.hotel_id ORDER BY b.checkin DESC LIMIT 6""")
    return render_template("dashboard.html", tables=TABLES, counts=counts, money=money, places=places, recent=recent)

@app.route("/table/<name>", methods=["GET", "POST"])
@app.route("/table/<name>/<int:row_id>", methods=["GET", "POST"])
@login_required
def table(name, row_id=None):
    if name not in TABLES:
        abort(404)
    t, cols = sql.Identifier(name), TABLES[name]
    if request.method == "POST":
        data = {c: request.form.get(c, "").strip() or None for c in cols}
        if row_id is None:
            data = {c: v for c, v in data.items() if v is not None}
        ids = sql.SQL(",").join(map(sql.Identifier, data))
        marks = sql.SQL(",").join([sql.Placeholder()] * len(data))
        try:
            if row_id is None:
                query(sql.SQL("INSERT INTO {} ({}) VALUES ({})").format(t, ids, marks), list(data.values()))
            else:
                sets = sql.SQL(",").join(sql.SQL("{}=%s").format(sql.Identifier(c)) for c in data)
                query(sql.SQL("UPDATE {} SET {} WHERE id=%s").format(t, sets), [*data.values(), row_id])
            flash("Saved.")
            return redirect(url_for("table", name=name))
        except psycopg.Error as e:
            flash(f"Not saved: {e.diag.message_primary}")
    rows = query(sql.SQL("SELECT * FROM {} ORDER BY id").format(t))
    edit = next((r for r in rows if r["id"] == row_id), {})
    options = {c: [(r["id"], r["label"]) for r in query(REFS[c])] for c in cols if c in REFS}
    if "status" in cols:
        choices = ["Pending", "Paid"] if name == "payments" else ["Pending", "Confirmed", "Completed", "Cancelled"]
        options["status"] = [(s, s) for s in choices]
    return render_template("table.html", tables=TABLES, name=name, cols=cols, rows=rows,
                           edit=edit, row_id=row_id, names={c: dict(options[c]) for c in cols if c in REFS}, options=options, types=TYPES)

@app.post("/table/<name>/<int:row_id>/delete")
@login_required
def delete(name, row_id):
    if name not in TABLES:
        abort(404)
    try:
        query(sql.SQL("DELETE FROM {} WHERE id=%s").format(sql.Identifier(name)), (row_id,))
        flash("Deleted.")
    except psycopg.Error as e:
        flash(f"Not deleted: {e.diag.message_primary}")
    return redirect(url_for("table", name=name))

if __name__ == "__main__":
    app.run(debug=os.getenv("FLASK_DEBUG") == "1")
