CREATE TABLE doctors(
    doct_id SERIAL PRIMARY KEY,
    doct_name VARCHAR(100) NOT NULL,
    doct_specialization VARCHAR NOT NULL,
    doct_salary INT,
    doct_ph VARCHAR(20),
    dept_id INT,
    CONSTRAINT fk_doctors_department
        FOREIGN KEY (dept_id)
        REFERENCES department(dept_id)
);


