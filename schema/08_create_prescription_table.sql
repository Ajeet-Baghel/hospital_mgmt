CREATE TABLE prescription (
    prescription_id SERIAL PRIMARY KEY,
    doct_id INT,
    patient_id INT,
    medicine_id INT,
    prescription_date DATE,

    CONSTRAINT fk_prescription FOREIGN KEY(doct_id) REFERENCES doctors(doct_id),
    CONSTRAINT fk_prescription FOREIGN KEY(patient_id) REFERENCES patients(patient_id),
    CONSTRAINT fk_prescription FOREIGN KEY(medicine_id) REFERENCES medicine(medicine_id)
);
