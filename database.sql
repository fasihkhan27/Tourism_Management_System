CREATE TABLE public.bookings (
    id integer NOT NULL,
    tourist_id integer NOT NULL,
    room_id integer NOT NULL,
    checkin date NOT NULL,
    checkout date NOT NULL,
    guests integer NOT NULL,
    status character varying(30) DEFAULT 'Pending'::character varying NOT NULL
);
CREATE SEQUENCE public.bookings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.bookings_id_seq OWNED BY public.bookings.id;
CREATE TABLE public.destinations (
    id integer NOT NULL,
    name character varying(120) NOT NULL,
    district character varying(80) NOT NULL,
    season character varying(80) NOT NULL,
    fee integer DEFAULT 0 NOT NULL,
    "desc" text NOT NULL
);
CREATE SEQUENCE public.destinations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.destinations_id_seq OWNED BY public.destinations.id;
CREATE TABLE public.hotels (
    id integer NOT NULL,
    name character varying(120) NOT NULL,
    district character varying(80) NOT NULL,
    destination_name character varying(120) NOT NULL,
    stars integer DEFAULT 3 NOT NULL
);
CREATE SEQUENCE public.hotels_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.hotels_id_seq OWNED BY public.hotels.id;
CREATE TABLE public.payments (
    id integer NOT NULL,
    booking_id integer NOT NULL,
    amount integer NOT NULL,
    status character varying(30) DEFAULT 'Pending'::character varying NOT NULL
);
CREATE SEQUENCE public.payments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.payments_id_seq OWNED BY public.payments.id;
CREATE TABLE public.reviews (
    id integer NOT NULL,
    destination_id integer NOT NULL,
    rating integer NOT NULL
);
CREATE SEQUENCE public.reviews_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.reviews_id_seq OWNED BY public.reviews.id;
CREATE TABLE public.rooms (
    id integer NOT NULL,
    hotel_id integer NOT NULL,
    room_type character varying(60) NOT NULL,
    price integer NOT NULL,
    capacity integer NOT NULL,
    qty integer DEFAULT 1 NOT NULL
);
CREATE SEQUENCE public.rooms_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.rooms_id_seq OWNED BY public.rooms.id;
CREATE TABLE public.tourists (
    id integer NOT NULL,
    name character varying(120) NOT NULL,
    email character varying(120),
    phone character varying(40),
    nationality character varying(80) DEFAULT 'Pakistani'::character varying NOT NULL
);
CREATE SEQUENCE public.tourists_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.tourists_id_seq OWNED BY public.tourists.id;
ALTER TABLE ONLY public.bookings ALTER COLUMN id SET DEFAULT nextval('public.bookings_id_seq'::regclass);
ALTER TABLE ONLY public.destinations ALTER COLUMN id SET DEFAULT nextval('public.destinations_id_seq'::regclass);
ALTER TABLE ONLY public.hotels ALTER COLUMN id SET DEFAULT nextval('public.hotels_id_seq'::regclass);
ALTER TABLE ONLY public.payments ALTER COLUMN id SET DEFAULT nextval('public.payments_id_seq'::regclass);
ALTER TABLE ONLY public.reviews ALTER COLUMN id SET DEFAULT nextval('public.reviews_id_seq'::regclass);
ALTER TABLE ONLY public.rooms ALTER COLUMN id SET DEFAULT nextval('public.rooms_id_seq'::regclass);
ALTER TABLE ONLY public.tourists ALTER COLUMN id SET DEFAULT nextval('public.tourists_id_seq'::regclass);
INSERT INTO public.destinations VALUES ('1','Attabad Lake','Hunza','May–October','0','Turquoise lake surrounded by dramatic mountain scenery.');
INSERT INTO public.destinations VALUES ('2','Baltit Fort','Hunza','April–October','500','Historic fort overlooking Karimabad and the Hunza Valley.');
INSERT INTO public.destinations VALUES ('3','Shangrila Resort','Skardu','April–October','0','A scenic lakeside destination in the Skardu region.');
INSERT INTO public.destinations VALUES ('4','Deosai National Park','Skardu','July–September','1000','High-altitude plateau known for wild landscapes and wildlife.');
INSERT INTO public.destinations VALUES ('5','Naltar Valley','Gilgit','May–October','0','Mountain valley with forests and alpine lakes.');
INSERT INTO public.destinations VALUES ('6','Phander Valley','Ghizer','May–October','0','A peaceful valley known for its lake and green scenery.');
INSERT INTO public.destinations VALUES ('7','Rama Meadows','Astore','June–September','0','Meadows and mountain views near Astore.');
INSERT INTO public.destinations VALUES ('8','Khunjrab Pass','Hunza','May–October','500','In the local Wakhi language, the name is commonly linked to a "waterfall house" / spring-creek reference. Visitors can walk up to the Pakistan–China Friendship Gate for photos, though crossing into China requires advance visas and official transit. Keep a CNIC or passport handy, expect little to no mobile signal near the top, carry warm layers and water (amenities at the summit are minimal), and plan to return before evening as overnight stays at the pass are not permitted for tourists.');
INSERT INTO public.hotels VALUES ('1','Hunza Valley Hotel','Hunza','Attabad Lake','3');
INSERT INTO public.hotels VALUES ('2','Skardu Mountain Inn','Skardu','Shangrila Resort','4');
INSERT INTO public.hotels VALUES ('3','Gilgit View Hotel','Gilgit','Naltar Valley','3');
INSERT INTO public.hotels VALUES ('4','Gilgit Serena Hotel','Gilgit','Jutial','5');
INSERT INTO public.hotels VALUES ('5','Avari Xpress','Gilgit','Jutial plaza','5');
INSERT INTO public.rooms VALUES ('1','1','Standard','6000','2','10');
INSERT INTO public.rooms VALUES ('2','1','Deluxe','10000','3','5');
INSERT INTO public.rooms VALUES ('3','2','Standard','8000','2','12');
INSERT INTO public.rooms VALUES ('4','2','Family','15000','5','4');
INSERT INTO public.rooms VALUES ('5','3','Standard','5000','2','8');
INSERT INTO public.rooms VALUES ('6','4','Premium','25000','2','5');
INSERT INTO public.rooms VALUES ('7','4','Premium','25000','3','4');
INSERT INTO public.rooms VALUES ('8','5','Modern Bussiness','20000','2','5');
INSERT INTO public.tourists VALUES ('1','Ali Ahmed','ali@example.com','03001234567','Pakistani');
INSERT INTO public.tourists VALUES ('2','Sara Khan','sara@example.com','03007654321','Pakistani');
INSERT INTO public.tourists VALUES ('3','John Smith','john@example.com','+441234567890','British');
INSERT INTO public.tourists VALUES ('4','Abdullah','ab@gmail.com','+92 12345671','Pakistani');
INSERT INTO public.tourists VALUES ('5','Arthur Morgan','arthur01@gmail.com','+441234777890','British');
INSERT INTO public.tourists VALUES ('6','Sabih','sab@Gmail.com','+92 11145671','Pakistani');
INSERT INTO public.tourists VALUES ('7','George S','geo@gmail.com','+441234779690','American');
INSERT INTO public.tourists VALUES ('8','Mr shane','shane@gmail.com','+441234567891','Canadian');
INSERT INTO public.tourists VALUES ('9','Zuhair','zuhair@gmail.com','+9234324933878','Pakistani');
INSERT INTO public.tourists VALUES ('10','Arbaz','arbaz@gmail.com','+923432493875','Pakistani');
INSERT INTO public.tourists VALUES ('11','Junaid','jun@gmail.com','+92343249354','Pakistani');
INSERT INTO public.tourists VALUES ('12','Umair Saleem','Umair@gmailcom','+923432493396','Pakistani');
INSERT INTO public.bookings VALUES ('1004','1','2','2026-12-12','2026-12-20','2','Confirmed');
INSERT INTO public.bookings VALUES ('1005','3','7','2026-12-20','2026-12-31','2','Confirmed');
INSERT INTO public.bookings VALUES ('1003','3','4','2026-12-01','2026-12-05','4','Completed');
INSERT INTO public.bookings VALUES ('1001','1','1','2026-11-10','2026-11-13','2','Completed');
INSERT INTO public.bookings VALUES ('1002','2','3','2026-11-15','2026-11-17','2','Completed');
INSERT INTO public.bookings VALUES ('1006','8','8','2026-12-17','2026-12-27','2','Pending');
INSERT INTO public.bookings VALUES ('1007','9','4','2027-02-18','2027-03-03','4','Confirmed');
INSERT INTO public.bookings VALUES ('1009','11','3','2027-12-10','2027-12-30','2','Confirmed');
INSERT INTO public.bookings VALUES ('1008','10','6','2030-12-20','2030-12-27','2','Confirmed');
INSERT INTO public.bookings VALUES ('1010','12','5','2031-12-01','2032-12-01','2','Confirmed');
INSERT INTO public.bookings VALUES ('1011','2','7','2026-12-25','2027-01-10','1','Pending');
INSERT INTO public.payments VALUES ('1','1001','18000','Paid');
INSERT INTO public.payments VALUES ('3','1003','60000','Paid');
INSERT INTO public.payments VALUES ('4','1004','80000','Paid');
INSERT INTO public.payments VALUES ('5','1005','275000','Paid');
INSERT INTO public.payments VALUES ('2','1002','16000','Paid');
INSERT INTO public.payments VALUES ('6','1006','200000','Pending');
INSERT INTO public.payments VALUES ('7','1007','195000','Paid');
INSERT INTO public.payments VALUES ('9','1009','160000','Paid');
INSERT INTO public.payments VALUES ('8','1008','175000','Paid');
INSERT INTO public.payments VALUES ('10','1010','1830000','Paid');
INSERT INTO public.payments VALUES ('11','1011','400000','Pending');
INSERT INTO public.reviews VALUES ('1','1','5');
INSERT INTO public.reviews VALUES ('2','2','4');
INSERT INTO public.reviews VALUES ('3','3','5');
INSERT INTO public.reviews VALUES ('4','1','5');
INSERT INTO public.reviews VALUES ('5','3','5');
INSERT INTO public.reviews VALUES ('6','7','5');
INSERT INTO public.reviews VALUES ('7','5','5');
INSERT INTO public.reviews VALUES ('8','4','5');
INSERT INTO public.reviews VALUES ('9','8','5');
ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.destinations
    ADD CONSTRAINT destinations_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.hotels
    ADD CONSTRAINT hotels_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.rooms
    ADD CONSTRAINT rooms_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.tourists
    ADD CONSTRAINT tourists_email_key UNIQUE (email);
ALTER TABLE ONLY public.tourists
    ADD CONSTRAINT tourists_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_room_id_fkey FOREIGN KEY (room_id) REFERENCES public.rooms(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_tourist_id_fkey FOREIGN KEY (tourist_id) REFERENCES public.tourists(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_booking_id_fkey FOREIGN KEY (booking_id) REFERENCES public.bookings(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_destination_id_fkey FOREIGN KEY (destination_id) REFERENCES public.destinations(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.rooms
    ADD CONSTRAINT rooms_hotel_id_fkey FOREIGN KEY (hotel_id) REFERENCES public.hotels(id) ON DELETE CASCADE;
SELECT setval('public.bookings_id_seq',(SELECT MAX(id) FROM public.bookings));
SELECT setval('public.destinations_id_seq',(SELECT MAX(id) FROM public.destinations));
SELECT setval('public.hotels_id_seq',(SELECT MAX(id) FROM public.hotels));
SELECT setval('public.payments_id_seq',(SELECT MAX(id) FROM public.payments));
SELECT setval('public.reviews_id_seq',(SELECT MAX(id) FROM public.reviews));
SELECT setval('public.rooms_id_seq',(SELECT MAX(id) FROM public.rooms));
SELECT setval('public.tourists_id_seq',(SELECT MAX(id) FROM public.tourists));
