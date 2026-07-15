CREATE TABLE patients(
    patient_id SERIAL PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    gender CHAR(1) CHECK(gender IN ('M','F')),
    age INT,
    city VARCHAR(100),
    phone VARCHAR(20),
    admission_date DATE
);