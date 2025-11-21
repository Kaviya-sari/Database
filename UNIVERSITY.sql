CREATE DATABASE DETAILS;
USE DETAILS;

CREATE TABLE University(UniversityID int PRIMARY KEY,University_name varchar(100) not null UNIQUE);
INSERT INTO University VALUES(1, 'Saveetha University');
INSERT INTO University VALUES(2, 'SRM University');
INSERT INTO University VALUES(3, 'Bharath University');

SELECT * FROM University;


CREATE TABLE College (CollegeID INT PRIMARY KEY,CollegeName VARCHAR(100)NOT NULL UNIQUE,UniversityID INT,FOREIGN KEY(UniversityID)REFERENCES University(UniversityID));

INSERT INTO College VALUES(100, 'Saveetha Engineering College', 1);
INSERT INTO College VALUES(101, 'Saveetha Dental College', 1);
INSERT INTO College VALUES(200, 'SRM Institute of Technology', 2);
INSERT INTO College VALUES(201, 'SRM Medical College', 2);
INSERT INTO College VALUES(300, 'Bharath Engineering College', 3);
INSERT INTO College VALUES(301, 'Bharath Arts and Science College', 3);

SELECT * FROM College;

CREATE TABLE Department(DeptID INT PRIMARY KEY,DeptName VARCHAR(100)not null unique,CollegeID INT,FOREIGN KEY(CollegeID) REFERENCES College(CollegeID));

INSERT INTO Department VALUES(11, 'CSE', 100);
INSERT INTO Department VALUES(12, 'ECE', 100);
INSERT INTO Department VALUES(13, 'Radiology', 101);
INSERT INTO Department VALUES(14, 'Orthodontics', 101);

-- SRM University Colleges
INSERT INTO Department VALUES(15, 'IT', 200);
INSERT INTO Department VALUES(16, 'MECH',200);
INSERT INTO Department VALUES(17, 'Dermatology',201);
INSERT INTO Department VALUES(18, 'Pharmacy',201);

-- Bharath University Colleges
INSERT INTO Department VALUES(19, 'CIVIL', 300);
INSERT INTO Department VALUES(20, 'EEE', 300);
INSERT INTO Department VALUES(21, 'Physics', 301);
INSERT INTO Department VALUES(22, 'Mathematics', 301);

select * from Department;

CREATE TABLE Degree (DegreeID INT PRIMARY KEY,DegreeName VARCHAR(100)NOT NULL UNIQUE,DurationYears INT);

INSERT INTO Degree VALUES(1000, 'B.E CSE', 4);
INSERT INTO Degree VALUES(1001, 'B.E ECE', 4);
INSERT INTO Degree VALUES(1002, 'BDS Radiology', 5);
INSERT INTO Degree VALUES(1003, 'BDS Orthodontics', 5);

-- SRM University
INSERT INTO Degree VALUES(1004, 'B.Tech IT',4);
INSERT INTO Degree VALUES(1005, 'B.E MECH', 4);
INSERT INTO Degree VALUES(1006, 'MBBS Dermatology', 5);
INSERT INTO Degree VALUES(1007, 'B.Pharm', 4);

-- Bharath University
INSERT INTO Degree VALUES(1008, 'B.E CIVIL', 4);
INSERT INTO Degree VALUES(1009, 'B.E EEE',4);
INSERT INTO Degree VALUES(1010, 'B.Sc Physics',3);
INSERT INTO Degree VALUES(1011, 'B.Sc Mathematics',3);

SELECT * FROM Degree;

CREATE TABLE Semester (SemesterID INT PRIMARY KEY,SemesterName VARCHAR(10)not null unique);
INSERT INTO Semester VALUES(1, 'SEM1');
INSERT INTO Semester VALUES(2, 'SEM2');
INSERT INTO Semester VALUES(3, 'SEM3');
INSERT INTO Semester VALUES(4, 'SEM4');
INSERT INTO Semester VALUES(5, 'SEM5');
INSERT INTO Semester VALUES(6, 'SEM6');
INSERT INTO Semester VALUES(7, 'SEM7');
INSERT INTO Semester VALUES(8, 'SEM8');
INSERT INTO Semester VALUES(9, 'SEM9');
INSERT INTO Semester VALUES(10,'SEM10');

select * from Semester;

CREATE TABLE Student (StudentID INT PRIMARY KEY,StudentName VARCHAR(100) NOT NULL unique,Gender VARCHAR(10),DOB DATE,DeptID INT NOT NULL,DegreeID INT NOT NULL,CollegeID INT NOT NULL,UniversityID INT NOT NULL,YearOfAdmission DATE,CurrentYear VARCHAR(20),FOREIGN KEY (DeptID) REFERENCES Department(DeptID),FOREIGN KEY (DegreeID) REFERENCES Degree(DegreeID),FOREIGN KEY (CollegeID) REFERENCES College(CollegeID),FOREIGN KEY (UniversityID) REFERENCES University(UniversityID));

-- Saveetha Engineering College - CSE
INSERT INTO Student VALUES(1, 'Kaviya', 'Female', '2003-05-12', 11, 1000, 100, 1, '2021-05-15', 'Final Year');
INSERT INTO Student VALUES(2, 'Arjun', 'Male', '2003-08-09', 11, 1000, 100, 1, '2021-05-15', 'Final Year');
INSERT INTO Student VALUES(3, 'Meena', 'Female', '2003-11-03', 11, 1000, 100, 1, '2021-06-05', 'Final Year');
INSERT INTO Student VALUES(4, 'Vignesh', 'Male', '2002-12-17', 11, 1000, 100, 1, '2021-06-05', 'Final Year');
INSERT INTO Student VALUES(5, 'Divya', 'Female', '2003-02-10', 11, 1000, 100, 1, '2021-07-02', 'Final Year');

-- Saveetha Engineering College - ECE
INSERT INTO Student VALUES(6, 'Sneha', 'Female', '2003-04-15', 12, 1001, 100, 1, '2021-07-10', 'Final Year');
INSERT INTO Student VALUES(7, 'Manoj', 'Male', '2003-01-19', 12, 1001, 100, 1, '2021-07-11', 'Final Year');
INSERT INTO Student VALUES(8, 'Aishwarya', 'Female', '2003-07-21', 12, 1001, 100, 1, '2021-07-22', 'Final Year');
INSERT INTO Student VALUES(9, 'Gokul', 'Male', '2002-11-05', 12, 1001, 100, 1, '2021-08-01', 'Final Year');
INSERT INTO Student VALUES(10, 'Ramya', 'Female', '2003-02-22', 12, 1001, 100, 1, '2021-08-03', 'Final Year');

-- Saveetha Dental College - Radiology
INSERT INTO Student VALUES(11, 'Deepika', 'Female', '2003-06-01', 13, 1002, 101, 1, '2021-05-20', 'Final Year');
INSERT INTO Student VALUES(12, 'Aravind', 'Male', '2003-02-19', 13, 1002, 101, 1, '2021-05-20', 'Final Year');
INSERT INTO Student VALUES(13, 'Janani', 'Female', '2003-03-25', 13, 1002, 101, 1, '2021-06-18', 'Final Year');
INSERT INTO Student VALUES(14, 'Rahul', 'Male', '2003-09-15', 13, 1002, 101, 1, '2021-07-09', 'Final Year');
INSERT INTO Student VALUES(15, 'Harini', 'Female', '2003-10-05', 13, 1002, 101, 1, '2021-07-09', 'Final Year');

-- Saveetha Dental College - Orthodontics
INSERT INTO Student VALUES(16, 'Shruthi', 'Female', '2003-05-25', 14, 1003, 101, 1, '2021-06-25', 'Final Year');
INSERT INTO Student VALUES(17, 'Mohan', 'Male', '2003-03-16', 14, 1003, 101, 1, '2021-06-25', 'Final Year');
INSERT INTO Student VALUES(18, 'Gayathri', 'Female', '2003-07-20', 14, 1003, 101, 1, '2021-07-15', 'Final Year');
INSERT INTO Student VALUES(19, 'Naveen', 'Male', '2003-09-14', 14, 1003, 101, 1, '2021-07-29', 'Final Year');
INSERT INTO Student VALUES(20, 'Bhuvana', 'Female', '2003-10-28', 14, 1003, 101, 1, '2021-08-04', 'Final Year');

-- SRM Engineering College - IT
INSERT INTO Student VALUES(21, 'Priya R', 'Female', '2003-03-15', 15, 1004, 200, 2, '2021-05-18', 'Final Year');
INSERT INTO Student VALUES(22, 'Vignesh K', 'Male', '2003-07-19', 15, 1004, 200, 2, '2021-05-10', 'Final Year');
INSERT INTO Student VALUES(23, 'Sandhiya M', 'Female', '2002-09-22', 15, 1004, 200, 2, '2021-06-07', 'Final Year');
INSERT INTO Student VALUES(24, 'Naveen R', 'Male', '2003-04-12', 15, 1004, 200, 2, '2021-07-02', 'Final Year');
INSERT INTO Student VALUES(25, 'Keerthana S', 'Female', '2002-11-08', 15, 1004, 200, 2, '2021-07-21', 'Final Year');

-- SRM Engineering College - Mechanical
INSERT INTO Student VALUES(26, 'Arjun P', 'Male', '2002-12-14', 16, 1005, 200, 2, '2021-06-03', 'Final Year');
INSERT INTO Student VALUES(27, 'Karthika V', 'Female', '2003-01-09', 16, 1005, 200, 2, '2021-06-13', 'Final Year');
INSERT INTO Student VALUES(28, 'Sathish R', 'Male', '2003-06-03', 16, 1005, 200, 2, '2021-07-09', 'Final Year');
INSERT INTO Student VALUES(29, 'Varsha D', 'Female', '2002-10-05', 16, 1005, 200, 2, '2021-07-28', 'Final Year');
INSERT INTO Student VALUES(30, 'Rahul M', 'Male', '2003-05-25', 16, 1005, 200, 2, '2021-08-02', 'Final Year');

-- SRM Medical College - Dermatology
INSERT INTO Student VALUES(31, 'Sneha P', 'Female', '2002-09-10', 17, 1006, 201, 2, '2021-05-29', 'Final Year');
INSERT INTO Student VALUES(32, 'Dinesh K', 'Male', '2001-12-22', 17, 1006, 201, 2, '2021-05-29', 'Final Year');
INSERT INTO Student VALUES(33, 'Lavanya S', 'Female', '2002-07-11', 17, 1006, 201, 2, '2021-06-16', 'Final Year');
INSERT INTO Student VALUES(34, 'Harish R', 'Male', '2001-08-25', 17, 1006, 201, 2, '2021-07-08', 'Final Year');
INSERT INTO Student VALUES(35, 'Anjali M', 'Female', '2002-02-03', 17, 1006, 201, 2, '2021-07-24', 'Final Year');

-- SRM Medical College - Pharmacy
INSERT INTO Student VALUES(36, 'Vivek T', 'Male', '2003-03-14', 18, 1007, 201, 2, '2021-06-12', 'Final Year');
INSERT INTO Student VALUES(37, 'Kavya L', 'Female', '2003-08-09', 18, 1007, 201, 2, '2021-06-12', 'Final Year');
INSERT INTO Student VALUES(38, 'Sanjay P', 'Male', '2002-10-20', 18, 1007, 201, 2, '2021-07-19', 'Final Year');
INSERT INTO Student VALUES(39, 'Meena R', 'Female', '2002-06-17', 18, 1007, 201, 2, '2021-07-30', 'Final Year');
INSERT INTO Student VALUES(40, 'Aakash V', 'Male', '2003-01-30', 18, 1007, 201, 2, '2021-08-05', 'Final Year');

-- Bharath Engineering College - Civil
INSERT INTO Student VALUES(41, 'Vikram', 'Male', '2003-02-18', 19, 1008, 300, 3, '2021-05-23', 'Final Year');
INSERT INTO Student VALUES(42, 'Aparna', 'Female', '2003-07-05', 19, 1008, 300, 3, '2021-05-26', 'Final Year');
INSERT INTO Student VALUES(43, 'Ramesh', 'Male', '2002-12-09', 19, 1008, 300, 3, '2021-06-12', 'Final Year');
INSERT INTO Student VALUES(44, 'Kavitha', 'Female', '2003-03-28', 19, 1008, 300, 3, '2021-07-02', 'Final Year');
INSERT INTO Student VALUES(45, 'Praveen', 'Male', '2002-10-17', 19, 1008, 300, 3, '2021-07-15', 'Final Year');

-- Bharath Engineering College - EEE
INSERT INTO Student VALUES(46, 'Rahul S', 'Male', '2002-10-12', 20, 1009, 300, 3, '2021-06-05', 'Final Year');
INSERT INTO Student VALUES(47, 'Divya D', 'Female', '2003-04-09', 20, 1009, 300, 3, '2021-06-15', 'Final Year');
INSERT INTO Student VALUES(48, 'Sanjay', 'Female', '2003-02-22', 20, 1009, 300, 3, '2021-07-03', 'Final Year');
INSERT INTO Student VALUES(49, 'Meena K', 'Female', '2003-08-10', 20, 1009, 300, 3, '2021-07-20', 'Final Year');
INSERT INTO Student VALUES(50, 'Aravind S', 'Male', '2003-01-14', 20, 1009, 300, 3, '2021-08-05', 'Final Year');

-- Bharath Arts & Science College - Physics
INSERT INTO Student VALUES(51, 'Arun', 'Male', '2002-09-25', 21, 1010, 301, 3, '2021-07-11', 'Final Year');
INSERT INTO Student VALUES(52, 'Chandra ', 'Female', '2003-01-17', 21, 1010, 301, 3, '2021-07-24', 'Final Year');
INSERT INTO Student VALUES(53, 'Vignesh D', 'Male', '2003-03-03', 21, 1010, 301, 3, '2021-06-08', 'Final Year');
INSERT INTO Student VALUES(54, 'Harini C', 'Female', '2003-05-12', 21, 1010, 301, 3, '2021-06-25', 'Final Year');
INSERT INTO Student VALUES(55, 'Karthik', 'Female', '2002-12-05', 21, 1010, 301, 3, '2021-07-30', 'Final Year');

-- Bharath Arts & Science College - Mathematics
INSERT INTO Student VALUES(56, 'Indhu', 'Female', '2003-03-08', 22, 1011, 301, 3, '2021-08-05', 'Final Year');
INSERT INTO Student VALUES(57, 'Sam', 'Male', '2002-11-11', 22, 1011, 301, 3, '2021-08-05', 'Final Year');
INSERT INTO Student VALUES(58, 'Priya', 'Female', '2003-04-21', 22, 1011, 301, 3, '2021-05-28', 'Final Year');
INSERT INTO Student VALUES(59, 'Naveen G', 'Male', '2003-06-10', 22, 1011, 301, 3, '2021-06-18', 'Final Year');
INSERT INTO Student VALUES(60, 'Aishwarya A', 'Female', '2003-07-22', 22, 1011, 301, 3, '2021-07-25', 'Final Year');

SELECT * FROM Student;

CREATE TABLE SemesterResult(ResultID INT PRIMARY KEY,StudentID INT NOT NULL,CollegeID INT NOT NULL,SemesterID INT NOT NULL,GPA DECIMAL(4,2),FOREIGN KEY (StudentID) REFERENCES Student(StudentID),FOREIGN KEY (CollegeID) REFERENCES College(CollegeID),FOREIGN KEY (SemesterID) REFERENCES Semester(SemesterID));

--Kaviya (StudentID = 1)
INSERT INTO SemesterResult VALUES(1, 1, 100, 1, 8.4);
INSERT INTO SemesterResult VALUES(2, 1, 100, 2, 8.6);
INSERT INTO SemesterResult VALUES(3, 1, 100, 3, 8.8);
INSERT INTO SemesterResult VALUES(4, 1, 100, 4, 9.0);
INSERT INTO SemesterResult VALUES(5, 1, 100, 5, 9.2);
INSERT INTO SemesterResult VALUES(6, 1, 100, 6, 9.3);
INSERT INTO SemesterResult VALUES(7, 1, 100, 7, 9.4);
INSERT INTO SemesterResult VALUES(8, 1, 100, 8, 9.5);

-- Arjun (StudentID = 2)
INSERT INTO SemesterResult VALUES(9, 2, 100, 1, 8.0);
INSERT INTO SemesterResult VALUES(10, 2, 100, 2, 8.2);
INSERT INTO SemesterResult VALUES(11, 2, 100, 3, 8.4);
INSERT INTO SemesterResult VALUES(12, 2, 100, 4, 8.7);
INSERT INTO SemesterResult VALUES(13, 2, 100, 5, 8.9);
INSERT INTO SemesterResult VALUES(14, 2, 100, 6, 9.0);
INSERT INTO SemesterResult VALUES(15, 2, 100, 7, 9.1);
INSERT INTO SemesterResult VALUES(16, 2, 100, 8, 9.2);

-- Meena (StudentID = 3)
INSERT INTO SemesterResult VALUES(17, 3, 100, 1, 8.3);
INSERT INTO SemesterResult VALUES(18, 3, 100, 2, 8.5);
INSERT INTO SemesterResult VALUES(19, 3, 100, 3, 8.7);
INSERT INTO SemesterResult VALUES(20, 3, 100, 4, 8.9);
INSERT INTO SemesterResult VALUES(21, 3, 100, 5, 9.0);
INSERT INTO SemesterResult VALUES(22, 3, 100, 6, 9.1);
INSERT INTO SemesterResult VALUES(23, 3, 100, 7, 9.3);
INSERT INTO SemesterResult VALUES(24, 3, 100, 8, 9.4);

-- Vignesh (StudentID = 4)
INSERT INTO SemesterResult VALUES(25, 4, 100, 1, 7.9);
INSERT INTO SemesterResult VALUES(26, 4, 100, 2, 8.1);
INSERT INTO SemesterResult VALUES(27, 4, 100, 3, 8.3);
INSERT INTO SemesterResult VALUES(28, 4, 100, 4, 8.6);
INSERT INTO SemesterResult VALUES(29, 4, 100, 5, 8.8);
INSERT INTO SemesterResult VALUES(30, 4, 100, 6, 9.0);
INSERT INTO SemesterResult VALUES(31, 4, 100, 7, 9.2);
INSERT INTO SemesterResult VALUES(32, 4, 100, 8, 9.3);

-- Divya (StudentID = 5)
INSERT INTO SemesterResult VALUES(33, 5, 100, 1, 8.5);
INSERT INTO SemesterResult VALUES(34, 5, 100, 2, 8.7);
INSERT INTO SemesterResult VALUES(35, 5, 100, 3, 8.9);
INSERT INTO SemesterResult VALUES(36, 5, 100, 4, 9.1);
INSERT INTO SemesterResult VALUES(37, 5, 100, 5, 9.2);
INSERT INTO SemesterResult VALUES(38, 5, 100, 6, 9.3);
INSERT INTO SemesterResult VALUES(39, 5, 100, 7, 9.4);
INSERT INTO SemesterResult VALUES(40, 5, 100, 8, 9.5);

-- Sneha (StudentID = 6)
INSERT INTO SemesterResult VALUES(41, 6, 100, 1, 8.1);
INSERT INTO SemesterResult VALUES(42, 6, 100, 2, 8.3);
INSERT INTO SemesterResult VALUES(43, 6, 100, 3, 8.5);
INSERT INTO SemesterResult VALUES(44, 6, 100, 4, 8.7);
INSERT INTO SemesterResult VALUES(45, 6, 100, 5, 8.9);
INSERT INTO SemesterResult VALUES(46, 6, 100, 6, 9.0);
INSERT INTO SemesterResult VALUES(47, 6, 100, 7, 9.2);
INSERT INTO SemesterResult VALUES(48, 6, 100, 8, 9.3);

-- Manoj (StudentID = 7)
INSERT INTO SemesterResult VALUES(49, 7, 100, 1, 7.8);
INSERT INTO SemesterResult VALUES(50, 7, 100, 2, 8.0);
INSERT INTO SemesterResult VALUES(51, 7, 100, 3, 8.2);
INSERT INTO SemesterResult VALUES(52, 7, 100, 4, 8.5);
INSERT INTO SemesterResult VALUES(53, 7, 100, 5, 8.7);
INSERT INTO SemesterResult VALUES(54, 7, 100, 6, 8.9);
INSERT INTO SemesterResult VALUES(55, 7, 100, 7, 9.1);
INSERT INTO SemesterResult VALUES(56, 7, 100, 8, 9.2);

-- Aishwarya (StudentID = 8)
INSERT INTO SemesterResult VALUES(57, 8, 100, 1, 8.4);
INSERT INTO SemesterResult VALUES(58, 8, 100, 2, 8.6);
INSERT INTO SemesterResult VALUES(59, 8, 100, 3, 8.8);
INSERT INTO SemesterResult VALUES(60, 8, 100, 4, 9.0);
INSERT INTO SemesterResult VALUES(61, 8, 100, 5, 9.1);
INSERT INTO SemesterResult VALUES(62, 8, 100, 6, 9.2);
INSERT INTO SemesterResult VALUES(63, 8, 100, 7, 9.3);
INSERT INTO SemesterResult VALUES(64, 8, 100, 8, 9.4);

-- Gokul (StudentID = 9)
INSERT INTO SemesterResult VALUES(65, 9, 100, 1, 7.9);
INSERT INTO SemesterResult VALUES(66, 9, 100, 2, 8.1);
INSERT INTO SemesterResult VALUES(67, 9, 100, 3, 8.3);
INSERT INTO SemesterResult VALUES(68, 9, 100, 4, 8.6);
INSERT INTO SemesterResult VALUES(69, 9, 100, 5, 8.8);
INSERT INTO SemesterResult VALUES(70, 9, 100, 6, 9.0);
INSERT INTO SemesterResult VALUES(71, 9, 100, 7, 9.2);
INSERT INTO SemesterResult VALUES(72, 9, 100, 8, 9.3);

-- Ramya (StudentID = 10)
INSERT INTO SemesterResult VALUES(73, 10, 100, 1, 8.2);
INSERT INTO SemesterResult VALUES(74, 10, 100, 2, 8.4);
INSERT INTO SemesterResult VALUES(75, 10, 100, 3, 8.6);
INSERT INTO SemesterResult VALUES(76, 10, 100, 4, 8.8);
INSERT INTO SemesterResult VALUES(77, 10, 100, 5, 9.0);
INSERT INTO SemesterResult VALUES(78, 10, 100, 6, 9.1);
INSERT INTO SemesterResult VALUES(79, 10, 100, 7, 9.3);
INSERT INTO SemesterResult VALUES(80, 10, 100, 8, 9.4);

-- Deepika (StudentID = 11)
INSERT INTO SemesterResult VALUES(81, 11, 101, 1, 8.3);
INSERT INTO SemesterResult VALUES(82, 11, 101, 2, 8.5);
INSERT INTO SemesterResult VALUES(83, 11, 101, 3, 8.7);
INSERT INTO SemesterResult VALUES(84, 11, 101, 4, 8.9);
INSERT INTO SemesterResult VALUES(85, 11, 101, 5, 9.0);
INSERT INTO SemesterResult VALUES(86, 11, 101, 6, 9.1);
INSERT INTO SemesterResult VALUES(87, 11, 101, 7, 9.3);
INSERT INTO SemesterResult VALUES(88, 11, 101, 8, 9.4);

-- Aravind (StudentID = 12)
INSERT INTO SemesterResult VALUES(89, 12, 101, 1, 8.0);
INSERT INTO SemesterResult VALUES(90, 12, 101, 2, 8.2);
INSERT INTO SemesterResult VALUES(91, 12, 101, 3, 8.4);
INSERT INTO SemesterResult VALUES(92, 12, 101, 4, 8.6);
INSERT INTO SemesterResult VALUES(93, 12, 101, 5, 8.8);
INSERT INTO SemesterResult VALUES(94, 12, 101, 6, 9.0);
INSERT INTO SemesterResult VALUES(95, 12, 101, 7, 9.1);
INSERT INTO SemesterResult VALUES(96, 12, 101, 8, 9.2);

-- Janani (StudentID = 13)
INSERT INTO SemesterResult VALUES(97, 13, 101, 1, 8.4);
INSERT INTO SemesterResult VALUES(98, 13, 101, 2, 8.6);
INSERT INTO SemesterResult VALUES(99, 13, 101, 3, 8.8);
INSERT INTO SemesterResult VALUES(100, 13, 101, 4, 9.0);
INSERT INTO SemesterResult VALUES(101, 13, 101, 5, 9.1);
INSERT INTO SemesterResult VALUES(102, 13, 101, 6, 9.2);
INSERT INTO SemesterResult VALUES(103, 13, 101, 7, 9.3);
INSERT INTO SemesterResult VALUES(104, 13, 101, 8, 9.4);

-- Rahul (StudentID = 14)
INSERT INTO SemesterResult VALUES(105, 14, 101, 1, 7.9);
INSERT INTO SemesterResult VALUES(106, 14, 101, 2, 8.1);
INSERT INTO SemesterResult VALUES(107, 14, 101, 3, 8.3);
INSERT INTO SemesterResult VALUES(108, 14, 101, 4, 8.5);
INSERT INTO SemesterResult VALUES(109, 14, 101, 5, 8.7);
INSERT INTO SemesterResult VALUES(110, 14, 101, 6, 8.9);
INSERT INTO SemesterResult VALUES(111, 14, 101, 7, 9.1);
INSERT INTO SemesterResult VALUES(112, 14, 101, 8, 9.2);

-- Harini (StudentID = 15)
INSERT INTO SemesterResult VALUES(113, 15, 101, 1, 8.2);
INSERT INTO SemesterResult VALUES(114, 15, 101, 2, 8.4);
INSERT INTO SemesterResult VALUES(115, 15, 101, 3, 8.6);
INSERT INTO SemesterResult VALUES(116, 15, 101, 4, 8.8);
INSERT INTO SemesterResult VALUES(117, 15, 101, 5, 9.0);
INSERT INTO SemesterResult VALUES(118, 15, 101, 6, 9.1);
INSERT INTO SemesterResult VALUES(119, 15, 101, 7, 9.3);
INSERT INTO SemesterResult VALUES(120, 15, 101, 8, 9.4);

-- Shruthi (StudentID = 16)
INSERT INTO SemesterResult VALUES(121, 16, 101, 1, 8.5);
INSERT INTO SemesterResult VALUES(122, 16, 101, 2, 8.7);
INSERT INTO SemesterResult VALUES(123, 16, 101, 3, 8.9);
INSERT INTO SemesterResult VALUES(124, 16, 101, 4, 9.0);
INSERT INTO SemesterResult VALUES(125, 16, 101, 5, 9.1);
INSERT INTO SemesterResult VALUES(126, 16, 101, 6, 9.2);
INSERT INTO SemesterResult VALUES(127, 16, 101, 7, 9.3);
INSERT INTO SemesterResult VALUES(128, 16, 101, 8, 9.4);

-- Mohan (StudentID = 17)
INSERT INTO SemesterResult VALUES(129, 17, 101, 1, 8.1);
INSERT INTO SemesterResult VALUES(130, 17, 101, 2, 8.3);
INSERT INTO SemesterResult VALUES(131, 17, 101, 3, 8.5);
INSERT INTO SemesterResult VALUES(132, 17, 101, 4, 8.7);
INSERT INTO SemesterResult VALUES(133, 17, 101, 5, 8.8);
INSERT INTO SemesterResult VALUES(134, 17, 101, 6, 9.0);
INSERT INTO SemesterResult VALUES(135, 17, 101, 7, 9.2);
INSERT INTO SemesterResult VALUES(136, 17, 101, 8, 9.3);

-- Gayathri (StudentID = 18)
INSERT INTO SemesterResult VALUES(137, 18, 101, 1, 8.4);
INSERT INTO SemesterResult VALUES(138, 18, 101, 2, 8.6);
INSERT INTO SemesterResult VALUES(139, 18, 101, 3, 8.8);
INSERT INTO SemesterResult VALUES(140, 18, 101, 4, 9.0);
INSERT INTO SemesterResult VALUES(141, 18, 101, 5, 9.1);
INSERT INTO SemesterResult VALUES(142, 18, 101, 6, 9.2);
INSERT INTO SemesterResult VALUES(143, 18, 101, 7, 9.3);
INSERT INTO SemesterResult VALUES(144, 18, 101, 8, 9.4);

-- Naveen (StudentID = 19)
INSERT INTO SemesterResult VALUES(145, 19, 101, 1, 8.0);
INSERT INTO SemesterResult VALUES(146, 19, 101, 2, 8.2);
INSERT INTO SemesterResult VALUES(147, 19, 101, 3, 8.4);
INSERT INTO SemesterResult VALUES(148, 19, 101, 4, 8.6);
INSERT INTO SemesterResult VALUES(149, 19, 101, 5, 8.8);
INSERT INTO SemesterResult VALUES(150, 19, 101, 6, 9.0);
INSERT INTO SemesterResult VALUES(151, 19, 101, 7, 9.1);
INSERT INTO SemesterResult VALUES(152, 19, 101, 8, 9.3);

-- Bhuvana (StudentID = 20)
INSERT INTO SemesterResult VALUES(153, 20, 101, 1, 8.6);
INSERT INTO SemesterResult VALUES(154, 20, 101, 2, 8.8);
INSERT INTO SemesterResult VALUES(155, 20, 101, 3, 9.0);
INSERT INTO SemesterResult VALUES(156, 20, 101, 4, 9.1);
INSERT INTO SemesterResult VALUES(157, 20, 101, 5, 9.2);
INSERT INTO SemesterResult VALUES(158, 20, 101, 6, 9.3);
INSERT INTO SemesterResult VALUES(159, 20, 101, 7, 9.4);
INSERT INTO SemesterResult VALUES(160, 20, 101, 8, 9.5);

-- Priya R (StudentID = 21)
INSERT INTO SemesterResult VALUES(161, 21, 200, 1, 8.7);
INSERT INTO SemesterResult VALUES(162, 21, 200, 2, 8.9);
INSERT INTO SemesterResult VALUES(163, 21, 200, 3, 9.0);
INSERT INTO SemesterResult VALUES(164, 21, 200, 4, 9.1);
INSERT INTO SemesterResult VALUES(165, 21, 200, 5, 9.2);
INSERT INTO SemesterResult VALUES(166, 21, 200, 6, 9.3);
INSERT INTO SemesterResult VALUES(167, 21, 200, 7, 9.4);
INSERT INTO SemesterResult VALUES(168, 21, 200, 8, 9.5);

-- Vignesh K (StudentID = 22)
INSERT INTO SemesterResult VALUES(169, 22, 200, 1, 8.4);
INSERT INTO SemesterResult VALUES(170, 22, 200, 2, 8.6);
INSERT INTO SemesterResult VALUES(171, 22, 200, 3, 8.8);
INSERT INTO SemesterResult VALUES(172, 22, 200, 4, 9.0);
INSERT INTO SemesterResult VALUES(173, 22, 200, 5, 9.1);
INSERT INTO SemesterResult VALUES(174, 22, 200, 6, 9.2);
INSERT INTO SemesterResult VALUES(175, 22, 200, 7, 9.3);
INSERT INTO SemesterResult VALUES(176, 22, 200, 8, 9.4);

-- Sandhiya M (StudentID = 23)
INSERT INTO SemesterResult VALUES(177, 23, 200, 1, 8.3);
INSERT INTO SemesterResult VALUES(178, 23, 200, 2, 8.5);
INSERT INTO SemesterResult VALUES(179, 23, 200, 3, 8.7);
INSERT INTO SemesterResult VALUES(180, 23, 200, 4, 8.9);
INSERT INTO SemesterResult VALUES(181, 23, 200, 5, 9.0);
INSERT INTO SemesterResult VALUES(182, 23, 200, 6, 9.2);
INSERT INTO SemesterResult VALUES(183, 23, 200, 7, 9.3);
INSERT INTO SemesterResult VALUES(184, 23, 200, 8, 9.4);

-- Naveen R (StudentID = 24)
INSERT INTO SemesterResult VALUES(185, 24, 200, 1, 8.2);
INSERT INTO SemesterResult VALUES(186, 24, 200, 2, 8.4);
INSERT INTO SemesterResult VALUES(187, 24, 200, 3, 8.6);
INSERT INTO SemesterResult VALUES(188, 24, 200, 4, 8.8);
INSERT INTO SemesterResult VALUES(189, 24, 200, 5, 9.0);
INSERT INTO SemesterResult VALUES(190, 24, 200, 6, 9.1);
INSERT INTO SemesterResult VALUES(191, 24, 200, 7, 9.2);
INSERT INTO SemesterResult VALUES(192, 24, 200, 8, 9.3);

-- Keerthana S (StudentID = 25)
INSERT INTO SemesterResult VALUES(193, 25, 200, 1, 8.8);
INSERT INTO SemesterResult VALUES(194, 25, 200, 2, 9.0);
INSERT INTO SemesterResult VALUES(195, 25, 200, 3, 9.1);
INSERT INTO SemesterResult VALUES(196, 25, 200, 4, 9.2);
INSERT INTO SemesterResult VALUES(197, 25, 200, 5, 9.3);
INSERT INTO SemesterResult VALUES(198, 25, 200, 6, 9.4);
INSERT INTO SemesterResult VALUES(199, 25, 200, 7, 9.5);
INSERT INTO SemesterResult VALUES(200, 25, 200, 8, 9.6);

-- Arjun P (StudentID = 26)
INSERT INTO SemesterResult VALUES(201, 26, 200, 1, 8.3);
INSERT INTO SemesterResult VALUES(202, 26, 200, 2, 8.5);
INSERT INTO SemesterResult VALUES(203, 26, 200, 3, 8.7);
INSERT INTO SemesterResult VALUES(204, 26, 200, 4, 8.9);
INSERT INTO SemesterResult VALUES(205, 26, 200, 5, 9.0);
INSERT INTO SemesterResult VALUES(206, 26, 200, 6, 9.1);
INSERT INTO SemesterResult VALUES(207, 26, 200, 7, 9.2);
INSERT INTO SemesterResult VALUES(208, 26, 200, 8, 9.3);

-- Karthika V (StudentID = 27)
INSERT INTO SemesterResult VALUES(209, 27, 200, 1, 8.4);
INSERT INTO SemesterResult VALUES(210, 27, 200, 2, 8.6);
INSERT INTO SemesterResult VALUES(211, 27, 200, 3, 8.8);
INSERT INTO SemesterResult VALUES(212, 27, 200, 4, 8.9);
INSERT INTO SemesterResult VALUES(213, 27, 200, 5, 9.0);
INSERT INTO SemesterResult VALUES(214, 27, 200, 6, 9.1);
INSERT INTO SemesterResult VALUES(215, 27, 200, 7, 9.3);
INSERT INTO SemesterResult VALUES(216, 27, 200, 8, 9.4);

-- Sathish R (StudentID = 28)
INSERT INTO SemesterResult VALUES(217, 28, 200, 1, 8.2);
INSERT INTO SemesterResult VALUES(218, 28, 200, 2, 8.4);
INSERT INTO SemesterResult VALUES(219, 28, 200, 3, 8.6);
INSERT INTO SemesterResult VALUES(220, 28, 200, 4, 8.8);
INSERT INTO SemesterResult VALUES(221, 28, 200, 5, 8.9);
INSERT INTO SemesterResult VALUES(222, 28, 200, 6, 9.0);
INSERT INTO SemesterResult VALUES(223, 28, 200, 7, 9.1);
INSERT INTO SemesterResult VALUES(224, 28, 200, 8, 9.2);

-- Varsha D (StudentID = 29)
INSERT INTO SemesterResult VALUES(225, 29, 200, 1, 8.5);
INSERT INTO SemesterResult VALUES(226, 29, 200, 2, 8.7);
INSERT INTO SemesterResult VALUES(227, 29, 200, 3, 8.8);
INSERT INTO SemesterResult VALUES(228, 29, 200, 4, 9.0);
INSERT INTO SemesterResult VALUES(229, 29, 200, 5, 9.2);
INSERT INTO SemesterResult VALUES(230, 29, 200, 6, 9.3);
INSERT INTO SemesterResult VALUES(231, 29, 200, 7, 9.4);
INSERT INTO SemesterResult VALUES(232, 29, 200, 8, 9.5);

-- Rahul M (StudentID = 30)
INSERT INTO SemesterResult VALUES(233, 30, 200, 1, 8.0);
INSERT INTO SemesterResult VALUES(234, 30, 200, 2, 8.3);
INSERT INTO SemesterResult VALUES(235, 30, 200, 3, 8.5);
INSERT INTO SemesterResult VALUES(236, 30, 200, 4, 8.7);
INSERT INTO SemesterResult VALUES(237, 30, 200, 5, 8.8);
INSERT INTO SemesterResult VALUES(238, 30, 200, 6, 9.0);
INSERT INTO SemesterResult VALUES(239, 30, 200, 7, 9.2);
INSERT INTO SemesterResult VALUES(240, 30, 200, 8, 9.3);

-- SRM Medical College - Dermatology (CollegeID = 201)
-- Student 31 - Sneha P
INSERT INTO SemesterResult VALUES(241, 31, 201, 1, 8.3);
INSERT INTO SemesterResult VALUES(242, 31, 201, 2, 8.5);
INSERT INTO SemesterResult VALUES(243, 31, 201, 3, 8.6);
INSERT INTO SemesterResult VALUES(244, 31, 201, 4, 8.8);
INSERT INTO SemesterResult VALUES(245, 31, 201, 5, 9.0);
INSERT INTO SemesterResult VALUES(246, 31, 201, 6, 9.1);
INSERT INTO SemesterResult VALUES(247, 31, 201, 7, 9.2);
INSERT INTO SemesterResult VALUES(248, 31, 201, 8, 9.4);

-- Student 32 - Dinesh K
INSERT INTO SemesterResult VALUES(249, 32, 201, 1, 8.0);
INSERT INTO SemesterResult VALUES(250, 32, 201, 2, 8.2);
INSERT INTO SemesterResult VALUES(251, 32, 201, 3, 8.3);
INSERT INTO SemesterResult VALUES(252, 32, 201, 4, 8.4);
INSERT INTO SemesterResult VALUES(253, 32, 201, 5, 8.6);
INSERT INTO SemesterResult VALUES(254, 32, 201, 6, 8.8);
INSERT INTO SemesterResult VALUES(255, 32, 201, 7, 8.9);
INSERT INTO SemesterResult VALUES(256, 32, 201, 8, 9.1);

-- Student 33 - Lavanya S
INSERT INTO SemesterResult VALUES(257, 33, 201, 1, 8.5);
INSERT INTO SemesterResult VALUES(258, 33, 201, 2, 8.7);
INSERT INTO SemesterResult VALUES(259, 33, 201, 3, 8.8);
INSERT INTO SemesterResult VALUES(260, 33, 201, 4, 9.0);
INSERT INTO SemesterResult VALUES(261, 33, 201, 5, 9.2);
INSERT INTO SemesterResult VALUES(262, 33, 201, 6, 9.3);
INSERT INTO SemesterResult VALUES(263, 33, 201, 7, 9.4);
INSERT INTO SemesterResult VALUES(264, 33, 201, 8, 9.5);

-- Student 34 - Harish R
INSERT INTO SemesterResult VALUES(265, 34, 201, 1, 7.9);
INSERT INTO SemesterResult VALUES(266, 34, 201, 2, 8.1);
INSERT INTO SemesterResult VALUES(267, 34, 201, 3, 8.3);
INSERT INTO SemesterResult VALUES(268, 34, 201, 4, 8.4);
INSERT INTO SemesterResult VALUES(269, 34, 201, 5, 8.6);
INSERT INTO SemesterResult VALUES(270, 34, 201, 6, 8.8);
INSERT INTO SemesterResult VALUES(271, 34, 201, 7, 9.0);
INSERT INTO SemesterResult VALUES(272, 34, 201, 8, 9.2);

-- Student 35 - Anjali M
INSERT INTO SemesterResult VALUES(273, 35, 201, 1, 8.2);
INSERT INTO SemesterResult VALUES(274, 35, 201, 2, 8.3);
INSERT INTO SemesterResult VALUES(275, 35, 201, 3, 8.5);
INSERT INTO SemesterResult VALUES(276, 35, 201, 4, 8.7);
INSERT INTO SemesterResult VALUES(277, 35, 201, 5, 8.8);
INSERT INTO SemesterResult VALUES(278, 35, 201, 6, 9.0);
INSERT INTO SemesterResult VALUES(279, 35, 201, 7, 9.1);
INSERT INTO SemesterResult VALUES(280, 35, 201, 8, 9.3);

-- Bharath Engineering College - Civil (CollegeID = 300)
-- Student 41 - Vikram
INSERT INTO SemesterResult VALUES(321, 41, 300, 1, 7.8);
INSERT INTO SemesterResult VALUES(322, 41, 300, 2, 8.0);
INSERT INTO SemesterResult VALUES(323, 41, 300, 3, 8.2);
INSERT INTO SemesterResult VALUES(324, 41, 300, 4, 8.3);
INSERT INTO SemesterResult VALUES(325, 41, 300, 5, 8.5);
INSERT INTO SemesterResult VALUES(326, 41, 300, 6, 8.7);
INSERT INTO SemesterResult VALUES(327, 41, 300, 7, 8.9);
INSERT INTO SemesterResult VALUES(328, 41, 300, 8, 9.0);

-- Student 42 - Aparna
INSERT INTO SemesterResult VALUES(329, 42, 300, 1, 8.1);
INSERT INTO SemesterResult VALUES(330, 42, 300, 2, 8.3);
INSERT INTO SemesterResult VALUES(331, 42, 300, 3, 8.4);
INSERT INTO SemesterResult VALUES(332, 42, 300, 4, 8.6);
INSERT INTO SemesterResult VALUES(333, 42, 300, 5, 8.8);
INSERT INTO SemesterResult VALUES(334, 42, 300, 6, 9.0);
INSERT INTO SemesterResult VALUES(335, 42, 300, 7, 9.2);
INSERT INTO SemesterResult VALUES(336, 42, 300, 8, 9.3);

-- Student 43 - Ramesh
INSERT INTO SemesterResult VALUES(337, 43, 300, 1, 7.5);
INSERT INTO SemesterResult VALUES(338, 43, 300, 2, 7.8);
INSERT INTO SemesterResult VALUES(339, 43, 300, 3, 8.0);
INSERT INTO SemesterResult VALUES(340, 43, 300, 4, 8.2);
INSERT INTO SemesterResult VALUES(341, 43, 300, 5, 8.4);
INSERT INTO SemesterResult VALUES(342, 43, 300, 6, 8.6);
INSERT INTO SemesterResult VALUES(343, 43, 300, 7, 8.8);
INSERT INTO SemesterResult VALUES(344, 43, 300, 8, 9.0);

-- Student 44 - Kavitha
INSERT INTO SemesterResult VALUES(345, 44, 300, 1, 8.0);
INSERT INTO SemesterResult VALUES(346, 44, 300, 2, 8.2);
INSERT INTO SemesterResult VALUES(347, 44, 300, 3, 8.4);
INSERT INTO SemesterResult VALUES(348, 44, 300, 4, 8.5);
INSERT INTO SemesterResult VALUES(349, 44, 300, 5, 8.7);
INSERT INTO SemesterResult VALUES(350, 44, 300, 6, 8.9);
INSERT INTO SemesterResult VALUES(351, 44, 300, 7, 9.0);
INSERT INTO SemesterResult VALUES(352, 44, 300, 8, 9.2);

-- Student 45 - Praveen
INSERT INTO SemesterResult VALUES(353, 45, 300, 1, 7.9);
INSERT INTO SemesterResult VALUES(354, 45, 300, 2, 8.1);
INSERT INTO SemesterResult VALUES(355, 45, 300, 3, 8.3);
INSERT INTO SemesterResult VALUES(356, 45, 300, 4, 8.4);
INSERT INTO SemesterResult VALUES(357, 45, 300, 5, 8.6);
INSERT INTO SemesterResult VALUES(358, 45, 300, 6, 8.8);
INSERT INTO SemesterResult VALUES(359, 45, 300, 7, 9.0);
INSERT INTO SemesterResult VALUES(360, 45, 300, 8, 9.1);

-- Bharath Engineering College - EEE (CollegeID = 300)
-- Student 46 - Rahul
INSERT INTO SemesterResult VALUES(361, 46, 300, 1, 7.7);
INSERT INTO SemesterResult VALUES(362, 46, 300, 2, 7.9);
INSERT INTO SemesterResult VALUES(363, 46, 300, 3, 8.1);
INSERT INTO SemesterResult VALUES(364, 46, 300, 4, 8.3);
INSERT INTO SemesterResult VALUES(365, 46, 300, 5, 8.5);
INSERT INTO SemesterResult VALUES(366, 46, 300, 6, 8.7);
INSERT INTO SemesterResult VALUES(367, 46, 300, 7, 8.9);
INSERT INTO SemesterResult VALUES(368, 46, 300, 8, 9.0);

-- Student 47 - Divya
INSERT INTO SemesterResult VALUES(369, 47, 300, 1, 8.0);
INSERT INTO SemesterResult VALUES(370, 47, 300, 2, 8.2);
INSERT INTO SemesterResult VALUES(371, 47, 300, 3, 8.4);
INSERT INTO SemesterResult VALUES(372, 47, 300, 4, 8.6);
INSERT INTO SemesterResult VALUES(373, 47, 300, 5, 8.8);
INSERT INTO SemesterResult VALUES(374, 47, 300, 6, 9.0);
INSERT INTO SemesterResult VALUES(375, 47, 300, 7, 9.2);
INSERT INTO SemesterResult VALUES(376, 47, 300, 8, 9.3);

-- Student 48 - Sanjay
INSERT INTO SemesterResult VALUES(377, 48, 300, 1, 7.8);
INSERT INTO SemesterResult VALUES(378, 48, 300, 2, 8.0);
INSERT INTO SemesterResult VALUES(379, 48, 300, 3, 8.1);
INSERT INTO SemesterResult VALUES(380, 48, 300, 4, 8.3);
INSERT INTO SemesterResult VALUES(381, 48, 300, 5, 8.4);
INSERT INTO SemesterResult VALUES(382, 48, 300, 6, 8.6);
INSERT INTO SemesterResult VALUES(383, 48, 300, 7, 8.8);
INSERT INTO SemesterResult VALUES(384, 48, 300, 8, 9.0);

-- Student 49 - Meena
INSERT INTO SemesterResult VALUES(385, 49, 300, 1, 8.1);
INSERT INTO SemesterResult VALUES(386, 49, 300, 2, 8.3);
INSERT INTO SemesterResult VALUES(387, 49, 300, 3, 8.4);
INSERT INTO SemesterResult VALUES(388, 49, 300, 4, 8.6);
INSERT INTO SemesterResult VALUES(389, 49, 300, 5, 8.7);
INSERT INTO SemesterResult VALUES(390, 49, 300, 6, 8.9);
INSERT INTO SemesterResult VALUES(391, 49, 300, 7, 9.1);
INSERT INTO SemesterResult VALUES(392, 49, 300, 8, 9.2);

-- Student 50 - Aravind
INSERT INTO SemesterResult VALUES(393, 50, 300, 1, 7.9);
INSERT INTO SemesterResult VALUES(394, 50, 300, 2, 8.0);
INSERT INTO SemesterResult VALUES(395, 50, 300, 3, 8.2);
INSERT INTO SemesterResult VALUES(396, 50, 300, 4, 8.4);
INSERT INTO SemesterResult VALUES(397, 50, 300, 5, 8.6);
INSERT INTO SemesterResult VALUES(398, 50, 300, 6, 8.8);
INSERT INTO SemesterResult VALUES(399, 50, 300, 7, 8.9);
INSERT INTO SemesterResult VALUES(400, 50, 300, 8, 9.1);

-- Bharath Arts & Science College - Physics (CollegeID = 301)
-- Student 51 - Arun
INSERT INTO SemesterResult VALUES(401, 51, 301, 1, 7.8);
INSERT INTO SemesterResult VALUES(402, 51, 301, 2, 8.0);
INSERT INTO SemesterResult VALUES(403, 51, 301, 3, 8.2);
INSERT INTO SemesterResult VALUES(404, 51, 301, 4, 8.3);
INSERT INTO SemesterResult VALUES(405, 51, 301, 5, 8.5);
INSERT INTO SemesterResult VALUES(406, 51, 301, 6, 8.7);
INSERT INTO SemesterResult VALUES(407, 51, 301, 7, 8.9);
INSERT INTO SemesterResult VALUES(408, 51, 301, 8, 9.0);

-- Student 52 - Sneha
INSERT INTO SemesterResult VALUES(409, 52, 301, 1, 8.2);
INSERT INTO SemesterResult VALUES(410, 52, 301, 2, 8.3);
INSERT INTO SemesterResult VALUES(411, 52, 301, 3, 8.5);
INSERT INTO SemesterResult VALUES(412, 52, 301, 4, 8.7);
INSERT INTO SemesterResult VALUES(413, 52, 301, 5, 8.8);
INSERT INTO SemesterResult VALUES(414, 52, 301, 6, 9.0);
INSERT INTO SemesterResult VALUES(415, 52, 301, 7, 9.1);
INSERT INTO SemesterResult VALUES(416, 52, 301, 8, 9.2);

-- Student 53 - Vignesh
INSERT INTO SemesterResult VALUES(417, 53, 301, 1, 7.9);
INSERT INTO SemesterResult VALUES(418, 53, 301, 2, 8.0);
INSERT INTO SemesterResult VALUES(419, 53, 301, 3, 8.1);
INSERT INTO SemesterResult VALUES(420, 53, 301, 4, 8.3);
INSERT INTO SemesterResult VALUES(421, 53, 301, 5, 8.4);
INSERT INTO SemesterResult VALUES(422, 53, 301, 6, 8.6);
INSERT INTO SemesterResult VALUES(423, 53, 301, 7, 8.8);
INSERT INTO SemesterResult VALUES(424, 53, 301, 8, 8.9);

-- Student 54 - Harini
INSERT INTO SemesterResult VALUES(425, 54, 301, 1, 8.0);
INSERT INTO SemesterResult VALUES(426, 54, 301, 2, 8.2);
INSERT INTO SemesterResult VALUES(427, 54, 301, 3, 8.3);
INSERT INTO SemesterResult VALUES(428, 54, 301, 4, 8.5);
INSERT INTO SemesterResult VALUES(429, 54, 301, 5, 8.6);
INSERT INTO SemesterResult VALUES(430, 54, 301, 6, 8.8);
INSERT INTO SemesterResult VALUES(431, 54, 301, 7, 9.0);
INSERT INTO SemesterResult VALUES(432, 54, 301, 8, 9.1);

-- Student 55 - Karthik
INSERT INTO SemesterResult VALUES(433, 55, 301, 1, 7.7);
INSERT INTO SemesterResult VALUES(434, 55, 301, 2, 7.9);
INSERT INTO SemesterResult VALUES(435, 55, 301, 3, 8.0);
INSERT INTO SemesterResult VALUES(436, 55, 301, 4, 8.2);
INSERT INTO SemesterResult VALUES(437, 55, 301, 5, 8.3);
INSERT INTO SemesterResult VALUES(438, 55, 301, 6, 8.5);
INSERT INTO SemesterResult VALUES(439, 55, 301, 7, 8.7);
INSERT INTO SemesterResult VALUES(440, 55, 301, 8, 8.8);

-- Bharath Arts & Science College - Mathematics (CollegeID = 301)
-- Student 56 - Kavitha
INSERT INTO SemesterResult VALUES(441, 56, 301, 1, 8.0);
INSERT INTO SemesterResult VALUES(442, 56, 301, 2, 8.2);
INSERT INTO SemesterResult VALUES(443, 56, 301, 3, 8.4);
INSERT INTO SemesterResult VALUES(444, 56, 301, 4, 8.6);
INSERT INTO SemesterResult VALUES(445, 56, 301, 5, 8.7);
INSERT INTO SemesterResult VALUES(446, 56, 301, 6, 8.9);
INSERT INTO SemesterResult VALUES(447, 56, 301, 7, 9.0);
INSERT INTO SemesterResult VALUES(448, 56, 301, 8, 9.2);

-- Student 57 - Suresh
INSERT INTO SemesterResult VALUES(449, 57, 301, 1, 7.8);
INSERT INTO SemesterResult VALUES(450, 57, 301, 2, 8.0);
INSERT INTO SemesterResult VALUES(451, 57, 301, 3, 8.2);
INSERT INTO SemesterResult VALUES(452, 57, 301, 4, 8.3);
INSERT INTO SemesterResult VALUES(453, 57, 301, 5, 8.5);
INSERT INTO SemesterResult VALUES(454, 57, 301, 6, 8.6);
INSERT INTO SemesterResult VALUES(455, 57, 301, 7, 8.8);
INSERT INTO SemesterResult VALUES(456, 57, 301, 8, 9.0);

-- Student 58 - Priya
INSERT INTO SemesterResult VALUES(457, 58, 301, 1, 8.1);
INSERT INTO SemesterResult VALUES(458, 58, 301, 2, 8.3);
INSERT INTO SemesterResult VALUES(459, 58, 301, 3, 8.4);
INSERT INTO SemesterResult VALUES(460, 58, 301, 4, 8.6);
INSERT INTO SemesterResult VALUES(461, 58, 301, 5, 8.7);
INSERT INTO SemesterResult VALUES(462, 58, 301, 6, 8.9);
INSERT INTO SemesterResult VALUES(463, 58, 301, 7, 9.1);
INSERT INTO SemesterResult VALUES(464, 58, 301, 8, 9.3);

-- Student 59 - Naveen
INSERT INTO SemesterResult VALUES(465, 59, 301, 1, 7.9);
INSERT INTO SemesterResult VALUES(466, 59, 301, 2, 8.1);
INSERT INTO SemesterResult VALUES(467, 59, 301, 3, 8.3);
INSERT INTO SemesterResult VALUES(468, 59, 301, 4, 8.4);
INSERT INTO SemesterResult VALUES(469, 59, 301, 5, 8.6);
INSERT INTO SemesterResult VALUES(470, 59, 301, 6, 8.8);
INSERT INTO SemesterResult VALUES(471, 59, 301, 7, 9.0);
INSERT INTO SemesterResult VALUES(472, 59, 301, 8, 9.1);

-- Student 60 - Aishwarya
INSERT INTO SemesterResult VALUES(473, 60, 301, 1, 8.2);
INSERT INTO SemesterResult VALUES(474, 60, 301, 2, 8.4);
INSERT INTO SemesterResult VALUES(475, 60, 301, 3, 8.6);
INSERT INTO SemesterResult VALUES(476, 60, 301, 4, 8.7);
INSERT INTO SemesterResult VALUES(477, 60, 301, 5, 8.8);
INSERT INTO SemesterResult VALUES(478, 60, 301, 6, 9.0);
INSERT INTO SemesterResult VALUES(479, 60, 301, 7, 9.1);
INSERT INTO SemesterResult VALUES(480, 60, 301, 8, 9.1);

UPDATE SemesterResult
SET GPA = 6.2
WHERE ResultID = 480;

SELECT ResultID, GPA, Grade FROM SemesterResult WHERE ResultID = 480;

select * from SemesterResult;
select * from University;
select * from College;
select * from Degree;
select * from Department;
select * from Semester;


UPDATE SemesterResult SET Grade =  CASE  WHEN GPA >= 9.0 THEN 'O'WHEN GPA >= 8.0 THEN 'A+' WHEN GPA >= 7.0 THEN 'A'WHEN GPA >= 6.0 THEN 'B+' WHEN GPA >= 5.0 THEN 'B' ELSE 'RA'  END;



GO
CREATE TRIGGER trg_UpdateGrade
ON SemesterResult
AFTER INSERT, UPDATE
AS
BEGIN
    UPDATE sr
    SET sr.Grade =
        CASE 
            WHEN sr.GPA >= 9.0 THEN '0'
            WHEN sr.GPA >= 8.0 THEN 'A+'
            WHEN sr.GPA >= 7.0 THEN 'A'
            WHEN sr.GPA >= 6.0 THEN 'B+'
            WHEN sr.GPA >= 5.0 THEN 'B'
            ELSE 'F'
        END
    FROM SemesterResult sr
    INNER JOIN inserted i ON sr.ResultID = i.ResultID;
END;
GO


GO
CREATE VIEW studentdetails AS 
SELECT s.StudentID,s.StudentName,s.Gender,s.DOB,s.YearOfAdmission,s.CurrentYear,u.University_name,c.CollegeName,dgr.DegreeName,dept.DeptName,dgr.DurationYears,sem.SemesterName,sr.GPA,sr.Grade FROM Student s JOIN University u ON s.UniversityID = u.UniversityID JOIN College c ON s.CollegeID = c.CollegeID JOIN Department dept ON s.DeptID = dept.DeptID JOIN Degree dgr ON s.DegreeID = dgr.DegreeID JOIN SemesterResult sr ON s.StudentID = sr.StudentID JOIN Semester sem ON sr.SemesterID = sem.SemesterID;

select * from studentdetails;



update SemesterResult set Gpa=8.0 where StudentID=1 AND SemesterID=1;

















































