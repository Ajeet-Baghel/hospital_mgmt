# 🏥 Hospital Management System Database

A PostgreSQL-based database project that simulates the core operations of a hospital, including patient management, doctor appointments, room admissions, medicines, and prescriptions.

---

## 📖 About The Project

This project was built to practice **Database Design**, **SQL Queries**, and **Relational Modeling** using PostgreSQL.

The system models real-world hospital entities and their relationships through normalized tables and foreign key constraints.

### Key Concepts Covered

* Database Creation
* Table Relationships
* Primary & Foreign Keys
* Data Constraints
* Data Insertion
* Indexing & Query Optimization
* Real-world Database Modeling

---

## 🛠 Tech Stack

* **Database:** PostgreSQL
* **Language:** SQL
* **Tools:** pgAdmin, psql

---

## 📂 Database Modules

| Module       | Description                                   |
| ------------ | --------------------------------------------- |
| Department   | Stores hospital departments                   |
| Doctors      | Stores doctor information and specializations |
| Patients     | Stores patient details                        |
| Rooms        | Stores room availability and charges          |
| Admissions   | Tracks patient admissions                     |
| Appointments | Manages doctor appointments                   |
| Medicine     | Maintains medicine inventory                  |
| Prescription | Stores prescribed medicines                   |

---

## 🗂 Database Structure

```text id="y9k0cq"
Department
     │
     └── Doctors
              │
              ├── Appointments
              │          │
              │          └── Patients
              │
              └── Prescriptions
                          │
Patients ───── Admissions ───── Rooms
     │
     └──────── Prescriptions ─── Medicine
```

---

## 📁 Project Structure

```bash id="nlxqyx"
📦 Hospital-Management-System
 ┣ 📜 create-databases.sql
 ┣ 📜 01_create_department_table.sql
 ┣ 📜 01_insert_department_table.sql
 ┣ 📜 02_create_doctors_table.sql
 ┣ 📜 02_insert_doctors_table.sql
 ┣ 📜 03_create_patients_table.sql
 ┣ 📜 03_insert_patients_table.sql
 ┣ 📜 04_create_admission_table.sql
 ┣ 📜 04_insert_admissions_table.sql
 ┣ 📜 05_create_rooms_table.sql
 ┣ 📜 05_insert_rooms_table.sql
 ┣ 📜 06_create_appointment_table.sql
 ┣ 📜 alter_appointment_table.sql
 ┣ 📜 06_insert_appointment_table.sql
 ┣ 📜 07_create_medicine.sql
 ┣ 📜 07_insert_medicine_table.sql
 ┣ 📜 08_create_prescription_table.sql
 ┣ 📜 08_insert_prescription.sql
 ┗ 📜 index.sql
```

---

## 🚀 Getting Started

### 1. Create Database

```sql id="n1j8x1"
CREATE DATABASE hospital_db;
```

### 2. Connect Database

```bash id="ek4wkk"
\c hospital_db
```

### 3. Execute SQL Files

Run the files in sequence:

```sql id="6lnskq"
\i 01_create_department_table.sql
\i 02_create_doctors_table.sql
\i 03_create_patients_table.sql
\i 05_create_rooms_table.sql
\i 04_create_admission_table.sql
\i 06_create_appointment_table.sql
\i alter_appointment_table.sql
\i 07_create_medicine.sql
\i 08_create_prescription_table.sql
```

Then execute all insert files.

---

## 🧩 Database Relationships

| Parent Table | Child Table  | Relationship |
| ------------ | ------------ | ------------ |
| Department   | Doctors      | One → Many   |
| Doctors      | Appointment  | One → Many   |
| Patients     | Appointment  | One → Many   |
| Patients     | Admission    | One → Many   |
| Rooms        | Admission    | One → Many   |
| Medicine     | Prescription | One → Many   |

---

## ⚡ Indexing

An index has been added to improve patient search performance.

```sql id="x1o1lr"
CREATE INDEX idx_active_patients_gender
ON patients(patient_name, gender);
```

Example:

```sql id="48v2ig"
SELECT *
FROM patients
WHERE patient_name = 'Aarav Gupta';
```

---

## 📚 What I Learned

* Designing normalized schemas
* Implementing foreign key relationships
* Writing SQL DDL and DML queries
* Using constraints effectively
* Optimizing queries using indexes
* Building real-world relational database projects

---

## 🔮 Future Improvements

* Billing Module
* Employee Management
* Authentication System
* Audit Logs
* Stored Procedures
* Triggers
* Role Based Access Control (RBAC)
* Pharmacy Billing

---

## 👨‍💻 Author

**Ajeet Baghel**

B.Tech CSE Graduate | Java Backend Developer | PostgreSQL Learner

---

⭐ If you found this project useful, consider giving it a star.
