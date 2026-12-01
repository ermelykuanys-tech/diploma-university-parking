-- 5-жұмыс: ДҚ схемасы. ДҚБЖ: SQLite
-- Жоба: Университет тұрақ орындарын жоспарлаудың интеллектуалды жүйесі
PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS parking_spots;
DROP TABLE IF EXISTS parking_zones;
DROP TABLE IF EXISTS work_schedules;
DROP TABLE IF EXISTS vehicles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;

CREATE TABLE roles (
    id   INTEGER PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE departments (
    id   INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE users (
    id            INTEGER PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role_id       INTEGER NOT NULL,
    department_id INTEGER NOT NULL,
    created_at    DATE NOT NULL,
    FOREIGN KEY (role_id) REFERENCES roles(id),
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE vehicles (
    id           INTEGER PRIMARY KEY,
    user_id      INTEGER NOT NULL,
    plate_number VARCHAR(15) NOT NULL UNIQUE,
    model        VARCHAR(50) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE work_schedules (
    id          INTEGER PRIMARY KEY,
    user_id     INTEGER NOT NULL,
    day_of_week INTEGER NOT NULL CHECK (day_of_week BETWEEN 1 AND 7),
    start_time  TIME NOT NULL,
    end_time    TIME NOT NULL,
    CHECK (end_time > start_time),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE parking_zones (
    id       INTEGER PRIMARY KEY,
    name     VARCHAR(50) NOT NULL UNIQUE,
    location VARCHAR(100) NOT NULL,
    capacity INTEGER NOT NULL CHECK (capacity > 0)
);

CREATE TABLE parking_spots (
    id      INTEGER PRIMARY KEY,
    zone_id INTEGER NOT NULL,
    number  VARCHAR(10) NOT NULL,
    status  VARCHAR(20) NOT NULL DEFAULT 'free'
            CHECK (status IN ('free','blocked')),
    UNIQUE (zone_id, number),
    FOREIGN KEY (zone_id) REFERENCES parking_zones(id)
);

CREATE TABLE bookings (
    id         INTEGER PRIMARY KEY,
    user_id    INTEGER NOT NULL,
    vehicle_id INTEGER NOT NULL,
    spot_id    INTEGER NOT NULL,
    start_at   DATETIME NOT NULL,
    end_at     DATETIME NOT NULL,
    status     VARCHAR(20) NOT NULL DEFAULT 'active'
               CHECK (status IN ('active','cancelled','completed')),
    created_at DATE NOT NULL,
    CHECK (end_at > start_at),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(id),
    FOREIGN KEY (spot_id) REFERENCES parking_spots(id)
);

CREATE TABLE notifications (
    id         INTEGER PRIMARY KEY,
    user_id    INTEGER NOT NULL,
    booking_id INTEGER,
    message    VARCHAR(255) NOT NULL,
    is_read    INTEGER NOT NULL DEFAULT 0 CHECK (is_read IN (0,1)),
    created_at DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (booking_id) REFERENCES bookings(id)
);

CREATE TABLE audit_log (
    id         INTEGER PRIMARY KEY,
    user_id    INTEGER NOT NULL,
    action     VARCHAR(100) NOT NULL,
    created_at DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- ===== Тест деректер (әр кестеге кемінде 5 жазба) =====
INSERT INTO roles VALUES (1,'employee'),(2,'admin'),(3,'security'),(4,'auditor'),(5,'guest');

INSERT INTO departments VALUES
(1,'IT-инженерия кафедрасы'),(2,'Электроэнергетика кафедрасы'),(3,'Бухгалтерия'),
(4,'Кадрлар бөлімі'),(5,'Әкімшілік-шаруашылық бөлімі');

INSERT INTO users VALUES
(1,'Серікбаев Арман','arman@aues.kz','h1',1,1,'2026-09-01'),
(2,'Нұрлан Айгерім','aigerim@aues.kz','h2',1,2,'2026-09-01'),
(3,'Төлеуова Динара','dinara@aues.kz','h3',1,3,'2026-09-02'),
(4,'Қасымов Ержан','erzhan@aues.kz','h4',2,5,'2026-09-02'),
(5,'Омаров Бекзат','bekzat@aues.kz','h5',3,5,'2026-09-03'),
(6,'Мұратова Алия','aliya@aues.kz','h6',1,1,'2026-09-03');

INSERT INTO vehicles VALUES
(1,1,'123ABC02','Toyota Camry'),(2,2,'456DEF02','Hyundai Elantra'),
(3,3,'789GHI02','Kia Rio'),(4,4,'321JKL02','Lexus RX'),
(5,6,'654MNO02','Chevrolet Cobalt');

INSERT INTO work_schedules VALUES
(1,1,1,'09:00','18:00'),(2,1,2,'09:00','18:00'),(3,2,1,'08:00','13:00'),
(4,3,1,'09:00','17:00'),(5,6,3,'10:00','19:00');

INSERT INTO parking_zones VALUES
(1,'A','Бас корпус, алдыңғы аула',4),(2,'B','Зертханалық корпус',3),
(3,'C','Жатақхана жанында',5),(4,'D','Спорт кешені',6),(5,'E','Әкімшілік ғимарат',2);

INSERT INTO parking_spots VALUES
(1,1,'A1','free'),(2,1,'A2','free'),(3,1,'A3','blocked'),
(4,2,'B1','free'),(5,3,'C1','free'),(6,5,'E1','free');

INSERT INTO bookings VALUES
(1,1,1,1,'2026-12-01 08:50','2026-12-01 18:10','active','2026-11-30'),
(2,2,2,2,'2026-12-01 07:50','2026-12-01 13:10','completed','2026-11-30'),
(3,3,3,4,'2026-12-02 08:50','2026-12-02 17:10','active','2026-12-01'),
(4,1,1,1,'2026-12-02 08:50','2026-12-02 18:10','cancelled','2026-12-01'),
(5,6,5,5,'2026-12-03 09:50','2026-12-03 19:10','active','2026-12-01'),
(6,4,4,6,'2026-12-03 08:00','2026-12-03 18:00','active','2026-12-01');

INSERT INTO notifications VALUES
(1,1,1,'Брондау расталды: A1',1,'2026-11-30'),
(2,2,2,'Брондау аяқталды',1,'2026-12-01'),
(3,3,3,'Брондау расталды: B1',0,'2026-12-01'),
(4,1,4,'Брондау бас тартылды',0,'2026-12-01'),
(5,6,5,'Брондау расталды: C1',0,'2026-12-01');

INSERT INTO audit_log VALUES
(1,1,'login','2026-11-30'),(2,1,'create_booking','2026-11-30'),
(3,2,'create_booking','2026-11-30'),(4,1,'cancel_booking','2026-12-01'),
(5,4,'block_spot','2026-12-01');
