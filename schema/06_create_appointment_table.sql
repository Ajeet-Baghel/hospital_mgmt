CREATE TABLE appointment(
    appointment_id SERIAL PRIMARY KEY,
    patient_id INT NOT NULL,
    doct_id INT NOT NULL,
    appointment_date DATE,
    status VARCHAR(1) CHECK(status IN ('completed','pending','scheduled') ),

    CONSTRAINT fk_appointment_patients FOREIGN KEY(patient_id) REFERENCES patients(patient_id),
    CONSTRAINT fk_appointment_doctors FOREIGN KEY (doct_id) REFERENCES doctors(doct_id)
);