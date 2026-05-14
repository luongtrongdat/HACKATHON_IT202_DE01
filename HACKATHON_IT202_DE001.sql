CREATE DATABASE Hackathon_it202;
USE Hackathon_it202;

CREATE TABLE Movies(
	movie_id varchar(10) primary key ,
    movie_name varchar(100) not null unique,
    gender varchar(100),
    duration int,
    age_rating varchar(10)
);
CREATE TABLE Rooms(
	room_id varchar(10)  primary key ,
    room_name varchar(100) not null unique,
    seat_count int,
    room_type varchar(10),
    room_status int default(1) 
);
CREATE TABLE Showtimes(
	show_id varchar(10) primary key ,
    movie_id varchar(10),
    room_id varchar(10),
    start_time datetime,
    end_time datetime,
    show_status varchar(50),
    foreign key (movie_id) references Movies(movie_id),
    foreign key (room_id) references Rooms(room_id)
);
CREATE TABLE Bookings(
	booking_id varchar(10) primary key ,
    show_id varchar(10),
    seat_no varchar(10),
    hold_time datetime,
    payment_status varchar(50),
    foreign key (show_id) references Showtimes(show_id)
);

INSERT INTO Movies(movie_id,movie_name,gender,duration,age_rating)
VALUES ('PH001', 'Avengers: Secret Wars', 'Action', 180, 13),
	   ('PH002', 'Doraemon movie', 'Animation', 105, 'P' ),
       ('PH003', 'The nun', 'Horror', 120, 18),
       ('PH004', 'Interstellar', 'Sci-fi', 169, 13),
       ('PH005', 'Kungfu Panda 4', 'Animation', 94, 'P');
INSERT INTO Rooms(room_id,room_name,seat_count,room_type,room_status)
VALUES ('PC001', 'Hall A', '120', 'IMAX', 1),
	   ('PC002', 'Hall B', '80', '3D', 1 ),
       ('PC003', 'Hall C', '60', '2D', 0),
       ('PC004', 'Hall D', '100', '3D', 1),
       ('PC005', 'Hall E', '150', 'IMAX', 1);
INSERT INTO Showtimes(show_id,movie_id,room_id,start_time,end_time,show_status)
VALUES ('SC001', 'PH001', 'PC001', '2026-05-20 18:00', '2026-05-20 21:00', 'Scheduled'),
	   ('SC002', 'PH002', 'PC002', '2026-05-20 14:00', '2026-05-20 15:45', 'Scheduled'),
       ('SC003', 'PH003', 'PC003', '2026-05-20 20:00', '2026-05-20 22:00', 'Canceller'),
       ('SC004', 'PH004', 'PC004', '2026-05-21 19:00', '2026-05-20 21:49', 'Scheduled'),
       ('SC005', 'PH005', 'PC002', '2026-05-21 09:00', '2026-05-20 10:34', 'Scheduled'),
       ('SC006', 'PH001', 'PC001', '2026-05-21 14:00', '2026-05-20 17:00', 'Scheduled');
INSERT INTO Bookings(booking_id,show_id,seat_no,hold_time,payment_status)
VALUES ('BK001', 'SC001', 'A12', '2026-05-20 17:45', 'Paid'),
	   ('BK002', 'SC001', 'A13', '2026-05-20 17:46', 'Pending' ),
       ('BK003', 'SC001', 'A14', '2026-05-20 17:40', 'Expired'),
       ('BK004', 'SC001', 'B01', '2026-05-20 17:42', 'Expired'),
       ('BK005', 'SC001', 'B02', '2026-05-20 17:43', 'Expired'),
       ('BK006', 'SC002', 'B05', '2026-05-20 13:55', 'Paid'),
	   ('BK007', 'SC004', 'C20', '2026-05-20 18:50', 'Paid'),
       ('BK008', 'SC005', 'D09', '2026-05-20 18:55', 'Pending'),
       ('BK009', 'SC006', 'E01', '2026-05-20 13:30', 'Paid'),
       ('BK010', 'SC006', 'E02', '2026-05-20 13:35', 'Paid');

-- 1. sự cố kỹ thuật đột xuất ....
UPDATE Showtimes
SET show_status = 'Suspended'
WHERE room_id = 'PC003'
AND start_time > now();
-- 2. thu hồi giấy phép phim ....
UPDATE Movies
SET movie_name = 'XOA PHIM'
WHERE movie_id = 'PH003';

UPDATE Showtimes
SET show_status = 'Canceller'
WHERE  movie_id = 'PH003';

-- III. Nghiep vu dieu phoi va ho tro khachh hang
-- 1. Tra cuu nhanh cho khach ....
SELECT r.room_name, s.start_time
FROM Movies m JOIN Showtimes s ON m.movie_id = s.movie_id
					JOIN Rooms r ON s.room_id = r.room_id
WHERE m.movie_name = 'Avengers: Secret Wars';
-- 2. Ho tro quay ve .....
SELECT seat_no
FROM Bookings
WHERE show_id = 'SC001'
AND payment_status = 'Pending';
-- 3. Bang tin LED sanh cho ....
SELECT *
FROM Showtimes
ORDER BY start_time LIMIT 5 OFFSET 3;

-- IV. Giam sat hieu suat va kiem soat that thoat
-- 1. Bao cao ty le lap day...

-- 2. Toi uu chi phi van hanh...

-- 3. Canh bao gian lan...
SELECT show_id, count(*) as 'EXPIRED'
FROM Bookings
WHERE payment_status = 'Expired'
GROUP BY show_id
HAVING count(*) >= 3

-- V. Phan tich chien luoc va tang truong
-- 1. Tai cau truc phong chieu...

-- 2. Chien dich "Khung gio vang"...
