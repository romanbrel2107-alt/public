-- ADR-0003: запрет пересечения записей врача и кабинета на уровне СУБД
CREATE EXTENSION IF NOT EXISTS btree_gist;

ALTER TABLE appointment
    ADD CONSTRAINT appointment_doctor_no_overlap
    EXCLUDE USING gist (doctor_id WITH =, slot WITH &&)
    WHERE (status = 'planned');

ALTER TABLE appointment
    ADD CONSTRAINT appointment_room_no_overlap
    EXCLUDE USING gist (room_id WITH =, slot WITH &&)
    WHERE (status = 'planned');
