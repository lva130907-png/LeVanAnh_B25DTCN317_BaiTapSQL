CREATE DATABASE StudentManagement;
USE StudentManagement;

-- Bai Tap 1: 
CREATE TABLE Class (
    ClassID VARCHAR(20) PRIMARY KEY,
    ClassName NVARCHAR(100) NOT NULL,
    AcademicYear INT
);

CREATE TABLE Student (
    StudentID VARCHAR(20) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    BirthDate DATE,
    ClassID VARCHAR(20),
    CONSTRAINT FK_Student_Class FOREIGN KEY (ClassID) REFERENCES Class(ClassID)
);

-- Bai tap 2: 
CREATE TABLE Subject (
    SubjectID VARCHAR(20) PRIMARY KEY,
    SubjectName NVARCHAR(100) NOT NULL UNIQUE,
    Credits INT CHECK (Credits > 0)
);

-- Bai tap 3: 
CREATE TABLE Enrollment (
    StudentID VARCHAR(20),
    SubjectID VARCHAR(20),
    EnrollmentDate DATE DEFAULT (CURRENT_DATE),
    PRIMARY KEY (StudentID, SubjectID),
    CONSTRAINT FK_Enroll_Student FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    CONSTRAINT FK_Enroll_Subject FOREIGN KEY (SubjectID) REFERENCES Subject(SubjectID)
);