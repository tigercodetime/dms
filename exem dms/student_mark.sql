CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Gender TINYINT NULL
    INSERT INTO Student VALUES
(1, 'Nguyen Van A', 'a@gmail.com', 0),
(2, 'Tran Thi B', 'b@gmail.com', 1),
(3, 'Le Van C', 'c@gmail.com', NULL);
);

CREATE TABLE Subject (
    SubjectID INT PRIMARY KEY,
    sName VARCHAR(100) NOT NULL UNIQUE
    INSERT INTO Subject VALUES
(101, 'Database Systems'),
(102, 'Web Programming'),
(103, 'Data Structures'),
(104, 'Artificial Intelligence');
);

CREATE TABLE StudentSubject (
    StudentID INT,
    SubjectID INT,
    Mark DECIMAL(4,2),
    `Date` DATE,
    PRIMARY KEY (StudentID, SubjectID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (SubjectID) REFERENCES Subject(SubjectID)
    INSERT INTO StudentSubject (StudentID, SubjectID, Mark, `Date`) VALUES
(1, 101, 7.5, '2024-01-10'),
(1, 102, 4.0, '2024-01-12'),
(2, 101, 6.5, '2024-01-10'),
(2, 103, 8.0, '2024-01-15'),
(3, 101, 5.0, '2024-01-10');
);