CREATE DATABASE IF NOT EXISTS login_detection;

USE login_detection;

CREATE TABLE IF NOT EXISTS login_events (
    event_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50),
    login_time DATETIME,
    ip_address VARCHAR(45),
    country VARCHAR(2),
    status VARCHAR(10),
    device VARCHAR(100)
);
