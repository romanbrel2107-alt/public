-- ClinicIS: схема БД (итерация 1, функция F01)
CREATE TABLE patient (
    id          serial PRIMARY KEY,
    full_name   text        NOT NULL,
    birth_date  date        NOT NULL,
    phone       text,
    email       text,
    email_consent boolean   NOT NULL DEFAULT false
);

CREATE TABLE doctor (
    id          serial PRIMARY KEY,
    full_name   text NOT NULL,
    speciality  text NOT NULL
);

CREATE TABLE room (
    id          serial PRIMARY KEY,
    number      text NOT NULL UNIQUE
);

CREATE TABLE service (
    id           serial PRIMARY KEY,
    name         text NOT NULL,
    duration_min integer NOT NULL CHECK (duration_min IN (15, 20, 30, 60))
);

CREATE TABLE appointment (
    id          serial PRIMARY KEY,
    patient_id  integer NOT NULL REFERENCES patient(id),
    doctor_id   integer NOT NULL REFERENCES doctor(id),
    room_id     integer NOT NULL REFERENCES room(id),
    service_id  integer NOT NULL REFERENCES service(id),
    slot        tstzrange NOT NULL,
    status      text NOT NULL DEFAULT 'planned'
                CHECK (status IN ('planned', 'completed', 'cancelled', 'no_show'))
);

CREATE INDEX appointment_patient_idx ON appointment (patient_id);
