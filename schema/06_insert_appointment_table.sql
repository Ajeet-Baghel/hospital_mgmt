INSERT INTO appointment (patient_id, doct_id, appointment_date, status)
VALUES
(1, 1, '2026-07-10', 'completed'),
(2, 2, '2026-07-11', 'scheduled'),
(3, 3, '2026-07-12', 'pending'),
(4, 4, '2026-07-13', 'completed'),
(5, 5, '2026-07-14', 'scheduled'),
(6, 6, '2026-07-15', 'pending'),
(7, 7, '2026-07-16', 'scheduled'),
(8, 8, '2026-07-17', 'completed');

SELECT * FROM appointment;