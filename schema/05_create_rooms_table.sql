CREATE TABLE rooms(
    room_id SERIAL PRIMARY KEY,
    room_no INT,
    room_type VARCHAR(50),
    charges_per_day INT CHECK  (charges_per_day > 0)
)