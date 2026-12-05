
-- Personal Profile Management System
-- Database: StudentProfilesDB

CREATE DATABASE IF NOT EXISTS StudentProfilesDB;

USE StudentProfilesDB;

CREATE TABLE IF NOT EXISTS Profile (
    studentID VARCHAR(20) PRIMARY KEY,
    name VARCHAR(100),
    programme VARCHAR(100),
    email VARCHAR(100),
    hobbies VARCHAR(255),
    introduction VARCHAR(500)
);
