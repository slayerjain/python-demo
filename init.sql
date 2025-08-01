-- Initialize database with proper settings
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- Create database if it doesn't exist
CREATE DATABASE IF NOT EXISTS myapp CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Use the database
USE myapp;

-- Reset foreign key checks
SET FOREIGN_KEY_CHECKS = 1;
