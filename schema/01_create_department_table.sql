CREATE TABLE department(
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    dept_floor_no INT 
);

