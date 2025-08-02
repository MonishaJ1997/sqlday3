USE hospital_db;

DROP TABLE IF EXISTS appointments;
DROP TABLE IF EXISTS patients;


CREATE TABLE patients (
  patient_id INT PRIMARY KEY,
  name VARCHAR(100),
  birth_date DATE
);

DROP TABLE IF EXISTS doctors;
CREATE TABLE doctors (
  doctor_id INT PRIMARY KEY,
  name VARCHAR(100),
  specialization VARCHAR(100)
);
CREATE TABLE appointments (
  appointment_id INT PRIMARY KEY,
  patient_id INT,
  doctor_id INT,
  appointment_date DATE,
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
  FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);
CREATE TABLE treatments (
  treatment_id INT PRIMARY KEY,
  appointment_id INT,
  treatment_name VARCHAR(100),
  cost DECIMAL(10,2),
  FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);	

INSERT INTO patients VALUES
(1, 'Alice', '1990-01-01'),
(2, 'Bob', '1985-05-10'),
(3, 'Charlie', '1990-01-01'),
(4, 'David', '1992-03-20'),
(5, 'Eva', '1995-12-15');
INSERT INTO doctors VALUES
(1, 'Dr. Smith', 'Cardiology'),
(2, 'Dr. Jones', 'Dermatology'),
(3, 'Dr. Brown', 'Neurology');
INSERT INTO appointments VALUES
(1, 1, 1, '2025-07-01'),
(2, 2, 1, '2025-07-02'),
(3, 3, 2, '2025-07-03'),
(4, 4, 1, '2025-07-04'),
(5, 5, 2, '2025-07-05'),
(6, 1, 1, '2025-07-10'),
(7, 2, 1, '2025-07-11'),
(8, 3, 1, '2025-07-12'),
(9, 4, 1, '2025-07-13'),
(10, 5, 1, '2025-07-14'),
(11, 1, 1, '2025-07-15'),
(12, 2, 1, '2025-07-16');
INSERT INTO treatments VALUES
(1, 1, 'ECG', 100.00),
(2, 2, 'Echo', 150.00),
(3, 3, 'Skin Check', 80.00),
(4, 4, 'Stress Test', 200.00),
(5, 5, 'Allergy Test', 70.00),
(6, 6, 'Heart Monitor', 180.00),
(7, 7, 'BP Check', 50.00),
(8, 8, 'Cholesterol Test', 120.00),
(9, 9, 'Blood Test', 90.00),
(10, 10, 'ECG', 100.00),
(11, 11, 'MRI', 300.00),
(12, 12, 'Consultation', 60.00);
SELECT d.doctor_id, d.name AS doctor_name, COUNT(DISTINCT a.patient_id) AS total_patients
FROM doctors d
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name;
SELECT d.doctor_id, d.name AS doctor_name, AVG(t.cost) AS avg_treatment_cost
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
JOIN treatments t ON a.appointment_id = t.appointment_id
GROUP BY d.doctor_id, d.name;
SELECT d.doctor_id, d.name AS doctor_name, COUNT(DISTINCT a.patient_id) AS total_patients
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name
HAVING COUNT(DISTINCT a.patient_id) > 10;
SELECT a.appointment_id, a.appointment_date, d.name AS doctor_name, d.specialization
FROM appointments a
INNER JOIN doctors d ON a.doctor_id = d.doctor_id;
SELECT d.doctor_id, d.name AS doctor_name, a.appointment_id
FROM appointments a
RIGHT JOIN doctors d ON a.doctor_id = d.doctor_id;
SELECT p1.name AS patient1, p2.name AS patient2, p1.birth_date
FROM patients p1
JOIN patients p2 ON 
  p1.birth_date = p2.birth_date AND 
  p1.patient_id < p2.patient_id;
