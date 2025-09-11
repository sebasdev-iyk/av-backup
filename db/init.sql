CREATE DATABASE IF NOT EXISTS auth_db;
USE auth_db;

CREATE TABLE IF NOT EXISTS roles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    name VARCHAR(100) NOT NULL,
    role_id INT,
    FOREIGN KEY (role_id) REFERENCES roles(id)
);

INSERT INTO roles (name) VALUES 
('alumno'),
('padre'),
('profesor'),
('administrativo');

-- Sample users for testing
INSERT INTO users (username, password, name, role_id) VALUES 
('alumno1', 'password123', 'Juan Alumno', 1),
('padre1', 'password123', 'Maria Padre', 2),
('profesor1', 'password123', 'Carlos Profesor', 3),
('admin1', 'password123', 'Ana Admin', 4);