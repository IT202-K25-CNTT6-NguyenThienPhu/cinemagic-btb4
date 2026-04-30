CREATE DATABASE IF NOT EXISTS cinemagic;
USE cinemagic;

CREATE TABLE movies (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL UNIQUE,
    duration_minutes INT NOT NULL,
    age_restriction INT DEFAULT 0,
    CHECK (age_restriction IN (0, 13, 16, 18))
);

CREATE TABLE rooms (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL UNIQUE,
    max_seats INT NOT NULL,
    status VARCHAR(20) DEFAULT 'active',
    CHECK (status IN ('active', 'maintenance'))
);


CREATE TABLE showtimes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT NOT NULL,
    room_id INT NOT NULL,
    show_time DATETIME NOT NULL,
    ticket_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id),
    CHECK (ticket_price >= 0)
);

CREATE TABLE bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    showtime_id INT NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);

-- Thêm phim
INSERT INTO movies VALUES
(NULL, 'Deadpool & Wolverine', 127, 16),
(NULL, 'Inside Out 2', 96, 0),
(NULL, 'Dune: Part Two', 166, 13),
(NULL, 'Furiosa: A Mad Max Saga', 148, 18);

-- Thêm phòng chiếu
INSERT INTO rooms VALUES
(NULL, 'Phòng 1 VIP', 80, 'active'),
(NULL, 'Phòng 2', 120, 'active'),
(NULL, 'Phòng 3 3D', 100, 'active'),
(NULL, 'Phòng 4', 90, 'maintenance');

-- Thêm lịch chiếu
INSERT INTO showtimes VALUES
(NULL, 1, 1, '2025-05-01 19:30:00', 150000),
(NULL, 2, 2, '2025-05-01 14:00:00', 120000),
(NULL, 3, 3, '2025-05-02 20:00:00', 180000);

-- Thêm vé đặt
INSERT INTO bookings VALUES
(NULL, 1, 'Nguyễn Văn A', '0987654321', DEFAULT),
(NULL, 2, 'Trần Thị B', '0912345678', DEFAULT);

SELECT * FROM movies;
SELECT * FROM rooms;
SELECT * FROM showtimes;
SELECT * FROM bookings;

-- Xem phim có giới hạn tuổi từ 13 trở lên
SELECT * FROM movies 
WHERE age_restriction >= 13;

-- Xem lịch chiếu có giá vé lớn hơn 150000
SELECT * FROM showtimes 
WHERE ticket_price > 150000;

-- Xem vé đã đặt
SELECT * FROM bookings;