CREATE TABLE admission(
    admission_id SERIAL PRIMARY KEY,
    patient_id INT NOT NULL,
    room_id INT NOT NULL,
    admit_date DATE,
    discharge_date DATE,


    CONSTRAINT fk_admission_patients FOREIGN KEY(patient_id) REFERENCES patients(patient_id),
    CONSTRAINT fk_admission_rooms FOREIGN KEY(room_id) REFERENCES rooms(room_id)
);