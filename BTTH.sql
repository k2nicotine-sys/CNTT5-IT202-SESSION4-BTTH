-- Tạo DB
CREATE DATABASE IF NOT EXISTS Elearning;
USE Elearning;

-- Student
CREATE TABLE IF NOT EXISTS Student (
    StudentID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    DateOfBirth DATE NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE
);

-- Instructor
CREATE TABLE IF NOT EXISTS Instructor (
    InstructorID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE
);

-- Course
CREATE TABLE IF NOT EXISTS Course (
    CourseID INT AUTO_INCREMENT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    Description VARCHAR(255),
    NumberOfSessions INT NOT NULL CHECK (NumberOfSessions > 0),
    InstructorID INT NOT NULL,
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);

-- Enrollment
CREATE TABLE IF NOT EXISTS Enrollment (
    EnrollmentID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate DATE NOT NULL,
    UNIQUE (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

-- Result
CREATE TABLE IF NOT EXISTS Result (
    ResultID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    MidtermScore DECIMAL(4,2) CHECK (MidtermScore BETWEEN 0 AND 10),
    FinalScore DECIMAL(4,2) CHECK (FinalScore BETWEEN 0 AND 10),
    UNIQUE (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);
-- Thêm
INSERT INTO Student (FullName, DateOfBirth, Email)
VALUES
('Nguyen Van An', '2003-01-15', 'an@gmail.com'),
('Tran Thi Binh', '2003-05-20', 'binh@gmail.com'),
('Le Hoang Cuong', '2002-09-10', 'cuong@gmail.com'),
('Pham Ngoc Dung', '2004-12-01', 'dung@gmail.com'),
('Vu Minh Em', '2003-07-25', 'em@gmail.com');

INSERT INTO Instructor (FullName, Email)
VALUES
('Nguyen Quoc Huy', 'huy@edu.com'),
('Tran Minh Khoa', 'khoa@edu.com'),
('Le Thanh Ha', 'ha@edu.com'),
('Pham Duc Long', 'long@edu.com'),
('Vo Thu Trang', 'trang@edu.com');

INSERT INTO Course (CourseName, Description, NumberOfSessions, InstructorID)
VALUES
('Co so du lieu', 'Hoc ve SQL va thiet ke co so du lieu', 30, 1),
('Lap trinh Python', 'Lap trinh Python tu co ban den nang cao', 25, 2),
('Thiet ke Web', 'Hoc HTML CSS JavaScript', 20, 3),
('Mang may tinh', 'Kien thuc co ban ve mang may tinh', 18, 4),
('Tri tue nhan tao', 'Nhap mon AI va ung dung', 22, 5);


INSERT INTO Enrollment (StudentID, CourseID, EnrollmentDate)
VALUES
(1, 1, '2026-04-01'),
(1, 2, '2026-04-02'),
(2, 1, '2026-04-03'),
(2, 3, '2026-04-04'),
(3, 2, '2026-04-05'),
(3, 4, '2026-04-06'),
(4, 5, '2026-04-07'),
(5, 1, '2026-04-08'),
(5, 3, '2026-04-09');


INSERT INTO Result (StudentID, CourseID, MidtermScore, FinalScore)
VALUES
(1, 1, 8.0, 8.5),
(1, 2, 7.5, 8.0),
(2, 1, 6.5, 7.0),
(2, 3, 9.0, 9.2),
(3, 2, 7.0, 7.8),
(3, 4, 8.3, 8.7),
(4, 5, 9.1, 9.5),
(5, 1, 6.8, 7.4),
(5, 3, 8.0, 8.6);
-- Cập nhật
UPDATE Student
SET Email = 'anyo@gmail.com'
WHERE StudentID = 1;

UPDATE Course
SET Description = 'Hoc SQL, truy van du lieu CSDL'
WHERE CourseID = 1;

UPDATE Result
SET FinalScore = 9.0
WHERE StudentID = 1 AND CourseID = 2;
-- xóa
DELETE FROM Enrollment
WHERE StudentID = 5 AND CourseID = 3;


DELETE FROM Result
WHERE StudentID = 5 AND CourseID = 3;

-- Truy vấn
SELECT * FROM Student;

SELECT * FROM Instructor;

SELECT * FROM Course;

SELECT 
    EnrollmentID,
    StudentID,
    CourseID,
    EnrollmentDate
FROM Enrollment;

SELECT
    ResultID,
    StudentID,
    CourseID,
    MidtermScore,
    FinalScore
FROM Result;