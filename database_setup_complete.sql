-- Complete Database Setup Script for Study Material Sharing System
-- Run this script to create the entire database from scratch

-- Create database
CREATE DATABASE IF NOT EXISTS study_material_db;
USE study_material_db;

-- =====================================================
-- Table 1: users
-- =====================================================
CREATE TABLE IF NOT EXISTS users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    user_type VARCHAR(20) DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- Table 2: categories
-- =====================================================
CREATE TABLE IF NOT EXISTS categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- Table 3: study_materials
-- =====================================================
CREATE TABLE IF NOT EXISTS study_materials (
    material_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    file_name VARCHAR(255) NOT NULL,
    file_path VARCHAR(500) NOT NULL,
    category_id INT NOT NULL,
    uploaded_by INT NOT NULL,
    upload_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    download_count INT DEFAULT 0,
    approval_status VARCHAR(20) DEFAULT 'pending' NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE CASCADE,
    FOREIGN KEY (uploaded_by) REFERENCES users(user_id) ON DELETE CASCADE
);

-- =====================================================
-- Create Indexes for Better Performance
-- =====================================================
CREATE INDEX idx_approval_status ON study_materials(approval_status);
CREATE INDEX idx_category ON study_materials(category_id);
CREATE INDEX idx_uploader ON study_materials(uploaded_by);
CREATE INDEX idx_upload_date ON study_materials(upload_date);

-- =====================================================
-- Insert Default Admin User
-- =====================================================
-- Password: admin123 (you should change this after first login)
INSERT INTO users (username, password, email, full_name, user_type) VALUES
('admin', 'admin123', 'admin@example.com', 'System Administrator', 'admin');

-- =====================================================
-- Insert Sample Regular Users
-- =====================================================
INSERT INTO users (username, password, email, full_name, user_type) VALUES
('john', 'john123', 'john@example.com', 'John Doe', 'user'),
('jane', 'jane123', 'jane@example.com', 'Jane Smith', 'user');

-- =====================================================
-- Insert Categories
-- =====================================================
INSERT INTO categories (category_name, description) VALUES
('Advanced Java Programming', 'Advanced concepts in Java including multithreading, collections, and frameworks'),
('Algorithms', 'Algorithm design, analysis, and problem-solving techniques'),
('Web Development', 'HTML, CSS, JavaScript, frontend and backend web technologies'),
('Python for Data Science', 'Python programming for data analysis, visualization, and machine learning'),
('DBMS', 'Database Management Systems, SQL, normalization, and database design'),
('Data Structure', 'Arrays, linked lists, trees, graphs, stacks, queues, and their implementations');

-- =====================================================
-- Insert Sample Study Materials (Optional)
-- =====================================================
-- Note: These are sample records. Actual files need to be uploaded through the application
INSERT INTO study_materials (title, description, file_name, file_path, category_id, uploaded_by, approval_status) VALUES
('Java Multithreading Guide', 'Complete guide to multithreading in Java', 'java-multithreading.pdf', 'D:/StudyMaterialUploads/java-multithreading.pdf', 1, 1, 'approved'),
('Sorting Algorithms', 'Detailed explanation of sorting algorithms', 'sorting-algorithms.pdf', 'D:/StudyMaterialUploads/sorting-algorithms.pdf', 2, 1, 'approved'),
('HTML & CSS Basics', 'Introduction to web development fundamentals', 'html-css-basics.pdf', 'D:/StudyMaterialUploads/html-css-basics.pdf', 3, 1, 'approved');

-- =====================================================
-- Verification Queries (Optional - for testing)
-- =====================================================
-- Check if tables were created
-- SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'study_material_db';

-- Check users
-- SELECT * FROM users;

-- Check categories
-- SELECT * FROM categories;

-- Check study materials
-- SELECT * FROM study_materials;

-- =====================================================
-- IMPORTANT NOTES:
-- =====================================================
-- 1. Default admin credentials:
--    Username: admin
--    Password: admin123
--    CHANGE THIS PASSWORD AFTER FIRST LOGIN!
--
-- 2. Sample user credentials:
--    Username: john, Password: john123
--    Username: jane, Password: jane123
--
-- 3. Make sure the upload directory exists:
--    D:/StudyMaterialUploads/
--
-- 4. approval_status values:
--    - 'pending': Waiting for admin approval
--    - 'approved': Visible to all users
--    - 'rejected': Hidden from users
--
-- 5. user_type values:
--    - 'admin': Can approve/reject materials
--    - 'user': Regular user, can upload materials
-- =====================================================

-- Script completed successfully!
SELECT 'Database setup completed successfully!' AS Status;
