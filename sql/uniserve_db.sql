CREATE DATABASE IF NOT EXISTS uniserve_db CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE uniserve_db;

DROP TABLE IF EXISTS requests;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    role ENUM('student','admin') DEFAULT 'student',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE requests (
    request_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    category_id INT NOT NULL,
    title VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    location VARCHAR(150) NOT NULL,
    priority ENUM('Low','Medium','High') DEFAULT 'Medium',
    urgent TINYINT(1) DEFAULT 0,
    status ENUM('Pending','In Progress','Solved','Rejected') DEFAULT 'Pending',
    admin_note TEXT,
    assigned_office VARCHAR(100) DEFAULT 'Not assigned',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE CASCADE
);

INSERT INTO users (full_name, email, password, role) VALUES
('Mohamad Student', 'student@test.com', '123456', 'student'),
('Sara Student', 'sara@test.com', '123456', 'student'),
('Admin User', 'admin@test.com', '123456', 'admin');

INSERT INTO categories (category_name) VALUES
('IT Support'),
('Student ID Request'),
('Certificate Request'),
('Event Registration'),
('Lost and Found'),
('Complaint'),
('Classroom Issue');

INSERT INTO requests (user_id, category_id, title, description, location, priority, urgent, status, admin_note, assigned_office) VALUES
(1, 2, 'Student ID Replacement', 'I lost my student ID and I need a replacement card.', 'Student Affairs Office', 'Medium', 0, 'Pending', '', 'Not assigned'),
(1, 1, 'Internet Issue in Computer Lab', 'The WiFi connection is weak in the computer lab.', 'Computer Lab 2', 'High', 1, 'In Progress', 'The IT office is checking the access point.', 'IT Office'),
(1, 3, 'Certificate Request', 'I need an enrollment certificate for my file.', 'Registration Office', 'Low', 0, 'Solved', 'Certificate prepared and ready for pickup.', 'Registration Office'),
(2, 5, 'Lost Wallet', 'I lost my wallet near the cafeteria.', 'Cafeteria', 'High', 1, 'Pending', '', 'Lost and Found Office'),
(2, 4, 'Event Registration Request', 'I want to register for the technology workshop.', 'Student Activities Office', 'Medium', 0, 'Rejected', 'Registration is closed for this event.', 'Events Office');
