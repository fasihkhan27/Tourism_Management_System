Run in VS Code (needs Python, PostgreSQL and the Python extension)
1. Unzip. In VS Code: File > Open Folder > the folder with app.py.
2. Open .env and replace put_your_postgres_password_here with your PostgreSQL password.
3. Terminal > New Terminal, then:
   python -m venv .venv
   .venv\Scripts\python -m pip install -r requirements.txt
   .venv\Scripts\python -m flask --app app setup
4. Ctrl+Shift+P > Python: Select Interpreter > .venv, then press F5.
5. Open http://127.0.0.1:5000
Mac/Linux: use .venv/bin/python instead of .venv\Scripts\python
