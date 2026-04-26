CREATE TABLE IF NOT EXISTS students (
  id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  department VARCHAR(80) NOT NULL,
  email VARCHAR(120) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  deleted_at TIMESTAMP NULL DEFAULT NULL,
  deleted_by INT NULL
);

CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  password_hash VARCHAR(100) NOT NULL,
  display_name VARCHAR(100) NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS user_roles (
  user_id INT NOT NULL,
  role VARCHAR(30) NOT NULL,
  PRIMARY KEY (user_id, role),
  CONSTRAINT fk_user_roles_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS audit_log (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  actor_user_id INT NULL,
  action VARCHAR(50) NOT NULL,
  entity_type VARCHAR(50) NOT NULL,
  entity_id VARCHAR(64) NOT NULL,
  details_json TEXT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO students (id, name, department, email) VALUES
  (1, 'Melvin', 'AIDS', 'melvin@example.com'),
  (2, 'Priya', 'AI', 'priya@example.com'),
  (3, 'Karthik', 'DS', 'karthik@example.com')
ON DUPLICATE KEY UPDATE
  name = VALUES(name),
  department = VALUES(department),
  email = VALUES(email);

-- Default demo users (BCrypt hashes)
-- admin/admin  (role: ADMIN)
-- staff/staff  (role: STAFF)
INSERT INTO users (id, username, password_hash, display_name, is_active) VALUES
  (1, 'admin', '$2a$10$wBID9euUys68cVpZYDyW.ev0fQVll88VuGx3XFQVRfCVIYbONVam2', 'Administrator', TRUE),
  (2, 'staff', '$2a$10$Qwqt4VR3JLoHapKGZWZdxuH8yg7Hkaa/KsKGyLvFWVbYk0oRWAGlq', 'Staff User', TRUE)
ON DUPLICATE KEY UPDATE
  password_hash = VALUES(password_hash),
  display_name = VALUES(display_name),
  is_active = VALUES(is_active);

INSERT INTO user_roles (user_id, role) VALUES
  (1, 'ADMIN'),
  (2, 'STAFF')
ON DUPLICATE KEY UPDATE
  role = VALUES(role);

