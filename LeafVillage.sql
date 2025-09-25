--
-- File generated with SQLiteStudio v3.4.5 on Wed Dec 18 18:06:34 2024
--
-- Text encoding used: System
--
PRAGMA foreign_keys = off;
BEGIN TRANSACTION;

-- Table: Attendance
DROP TABLE IF EXISTS Attendance;

CREATE TABLE IF NOT EXISTS Attendance (
    AttendanceID      INTEGER PRIMARY KEY,
    ScheduleID        INTEGER NOT NULL,
    Attendance_Date   DATE    NOT NULL,
    Attendance_Status STRING,
    CheckInTime       TIME,
    FOREIGN KEY (
        ScheduleID
    )
    REFERENCES Schedule (ScheduleID) ON DELETE CASCADE
);

INSERT INTO Attendance (AttendanceID, ScheduleID, Attendance_Date, Attendance_Status, CheckInTime) VALUES (1, 1, '2024-01-01', 'Present', '09:00');
INSERT INTO Attendance (AttendanceID, ScheduleID, Attendance_Date, Attendance_Status, CheckInTime) VALUES (2, 2, '2024-01-02', 'Present', '10:00');
INSERT INTO Attendance (AttendanceID, ScheduleID, Attendance_Date, Attendance_Status, CheckInTime) VALUES (3, 3, '2024-01-03', 'Absent', '11:00');
INSERT INTO Attendance (AttendanceID, ScheduleID, Attendance_Date, Attendance_Status, CheckInTime) VALUES (4, 4, '2024-01-04', 'Present', '12:00');
INSERT INTO Attendance (AttendanceID, ScheduleID, Attendance_Date, Attendance_Status, CheckInTime) VALUES (5, 5, '2024-01-05', 'Late', '13:00');
INSERT INTO Attendance (AttendanceID, ScheduleID, Attendance_Date, Attendance_Status, CheckInTime) VALUES (6, 6, '2024-01-06', 'Present', '14:00');
INSERT INTO Attendance (AttendanceID, ScheduleID, Attendance_Date, Attendance_Status, CheckInTime) VALUES (7, 7, '2024-01-07', 'Present', '15:00');
INSERT INTO Attendance (AttendanceID, ScheduleID, Attendance_Date, Attendance_Status, CheckInTime) VALUES (8, 8, '2024-01-08', 'Absent', '16:00');
INSERT INTO Attendance (AttendanceID, ScheduleID, Attendance_Date, Attendance_Status, CheckInTime) VALUES (9, 9, '2024-01-09', 'Present', '17:00');

-- Table: Campus
DROP TABLE IF EXISTS Campus;

CREATE TABLE IF NOT EXISTS Campus (
    CampusID        INTEGER PRIMARY KEY,
    Campus_Name     STRING  NOT NULL,
    Campus_Location STRING
);

INSERT INTO Campus (CampusID, Campus_Name, Campus_Location) VALUES (1, 'Main Campus', 'City Center');
INSERT INTO Campus (CampusID, Campus_Name, Campus_Location) VALUES (2, 'East Campus', 'East Side');
INSERT INTO Campus (CampusID, Campus_Name, Campus_Location) VALUES (3, 'West Campus', 'West Side');
INSERT INTO Campus (CampusID, Campus_Name, Campus_Location) VALUES (4, 'North Campus', 'Northern Area');
INSERT INTO Campus (CampusID, Campus_Name, Campus_Location) VALUES (5, 'South Campus', 'Southern Area');
INSERT INTO Campus (CampusID, Campus_Name, Campus_Location) VALUES (6, 'North America Campus', '123 Liberty Street, New York, USA');
INSERT INTO Campus (CampusID, Campus_Name, Campus_Location) VALUES (7, 'Europe Campus', '45 Regent Street, London, UK');
INSERT INTO Campus (CampusID, Campus_Name, Campus_Location) VALUES (8, 'Asia Campus', '789 Nanjing Road, Shanghai, China');
INSERT INTO Campus (CampusID, Campus_Name, Campus_Location) VALUES (9, 'Africa Campus', '101 Nelson Mandela Boulevard, Cape Town, South Africa');
INSERT INTO Campus (CampusID, Campus_Name, Campus_Location) VALUES (10, 'Australia Campus', '22 Sydney Harbour, Sydney, Australia');

-- Table: Certificate
DROP TABLE IF EXISTS Certificate;

CREATE TABLE IF NOT EXISTS Certificate (
    CertificateID         INTEGER PRIMARY KEY,
    CourseID              INTEGER NOT NULL,
    CampusID              INTEGER NOT NULL,
    StudentID             INTEGER NOT NULL,
    Certificate_IssueDate DATE    NOT NULL,
    Grade_Achieved        STRING,
    FOREIGN KEY (
        CourseID
    )
    REFERENCES Course (CourseID),
    FOREIGN KEY (
        CampusID
    )
    REFERENCES Campus (CampusID),
    FOREIGN KEY (
        StudentID
    )
    REFERENCES Students (StudentID) 
);

INSERT INTO Certificate (CertificateID, CourseID, CampusID, StudentID, Certificate_IssueDate, Grade_Achieved) VALUES (1, 1, 1, 1, '2028-01-01', 'A');
INSERT INTO Certificate (CertificateID, CourseID, CampusID, StudentID, Certificate_IssueDate, Grade_Achieved) VALUES (2, 2, 2, 2, '2028-01-02', 'B');
INSERT INTO Certificate (CertificateID, CourseID, CampusID, StudentID, Certificate_IssueDate, Grade_Achieved) VALUES (3, 3, 3, 3, '2028-01-03', 'C');
INSERT INTO Certificate (CertificateID, CourseID, CampusID, StudentID, Certificate_IssueDate, Grade_Achieved) VALUES (4, 4, 4, 4, '2028-01-04', 'A');
INSERT INTO Certificate (CertificateID, CourseID, CampusID, StudentID, Certificate_IssueDate, Grade_Achieved) VALUES (5, 5, 5, 5, '2028-01-05', 'B');
INSERT INTO Certificate (CertificateID, CourseID, CampusID, StudentID, Certificate_IssueDate, Grade_Achieved) VALUES (6, 6, 6, 6, '2028-01-06', 'A');
INSERT INTO Certificate (CertificateID, CourseID, CampusID, StudentID, Certificate_IssueDate, Grade_Achieved) VALUES (7, 7, 7, 7, '2028-01-07', 'B');
INSERT INTO Certificate (CertificateID, CourseID, CampusID, StudentID, Certificate_IssueDate, Grade_Achieved) VALUES (8, 8, 8, 8, '2028-01-08', 'A');
INSERT INTO Certificate (CertificateID, CourseID, CampusID, StudentID, Certificate_IssueDate, Grade_Achieved) VALUES (9, 9, 9, 9, '2028-01-09', 'C');
INSERT INTO Certificate (CertificateID, CourseID, CampusID, StudentID, Certificate_IssueDate, Grade_Achieved) VALUES (10, 10, 10, 10, '2028-01-10', 'B');

-- Table: Compliance
DROP TABLE IF EXISTS Compliance;

CREATE TABLE IF NOT EXISTS Compliance (
    ComplianceID           INTEGER PRIMARY KEY,
    DepartmentID           INTEGER NOT NULL,
    Compliance_Name        STRING  NOT NULL,
    Compliance_Description STRING,
    FOREIGN KEY (
        DepartmentID
    )
    REFERENCES Departments (DepartmentID) ON DELETE CASCADE
);

INSERT INTO Compliance (ComplianceID, DepartmentID, Compliance_Name, Compliance_Description) VALUES (1, 1, 'Data Protection Compliance', 'Ensure that all data handled by the Computer Science department complies with data protection laws');
INSERT INTO Compliance (ComplianceID, DepartmentID, Compliance_Name, Compliance_Description) VALUES (2, 2, 'Accreditation Compliance', 'Ensure that all mathematics courses meet national accreditation standards');
INSERT INTO Compliance (ComplianceID, DepartmentID, Compliance_Name, Compliance_Description) VALUES (3, 3, 'Laboratory Safety Compliance', 'Ensure the Physics department follows proper safety regulations in all lab activities');
INSERT INTO Compliance (ComplianceID, DepartmentID, Compliance_Name, Compliance_Description) VALUES (4, 4, 'Biosafety Compliance', 'Ensure that the Biology department meets all biosafety standards for research');
INSERT INTO Compliance (ComplianceID, DepartmentID, Compliance_Name, Compliance_Description) VALUES (5, 5, 'Engineering Standards Compliance', 'Ensure that all engineering projects comply with industry standards');
INSERT INTO Compliance (ComplianceID, DepartmentID, Compliance_Name, Compliance_Description) VALUES (6, 6, 'Financial Audit Compliance', 'Ensure that the Business Administration department adheres to financial audit procedures');
INSERT INTO Compliance (ComplianceID, DepartmentID, Compliance_Name, Compliance_Description) VALUES (7, 7, 'Psychological Research Ethics', 'Ensure that all psychological research in the department follows ethical guidelines');
INSERT INTO Compliance (ComplianceID, DepartmentID, Compliance_Name, Compliance_Description) VALUES (8, 8, 'Sociology Research Ethics', 'Ensure that all research conducted in the Sociology department meets ethical standards');
INSERT INTO Compliance (ComplianceID, DepartmentID, Compliance_Name, Compliance_Description) VALUES (9, 9, 'Academic Integrity Compliance', 'Ensure that all Literature courses follow academic integrity rules');
INSERT INTO Compliance (ComplianceID, DepartmentID, Compliance_Name, Compliance_Description) VALUES (10, 10, 'Legal Practice Compliance', 'Ensure that all legal practices in the Law department meet regulatory standards');

-- Table: Contacts
DROP TABLE IF EXISTS Contacts;

CREATE TABLE IF NOT EXISTS Contacts (
    ContactID           INTEGER PRIMARY KEY,
    StudentID           INTEGER NOT NULL,
    Contact_Name        STRING  NOT NULL,
    Contact_Type        STRING  NOT NULL,
    Contact_Email       STRING  UNIQUE
                                NOT NULL,
    Contact_DateOfBirth DATE,
    Contact_Gender      STRING,
    Contact_PhoneNumber INTEGER,
    Contact_Address     STRING,
    FOREIGN KEY (
        StudentID
    )
    REFERENCES Students (StudentID) ON DELETE CASCADE
);

INSERT INTO Contacts (ContactID, StudentID, Contact_Name, Contact_Type, Contact_Email, Contact_DateOfBirth, Contact_Gender, Contact_PhoneNumber, Contact_Address) VALUES (1, 1, 'John Taylor', 'Father', 'john.taylor@example.com', '1970-01-01', 'Male', 1234567891, '123 Parent Rd');
INSERT INTO Contacts (ContactID, StudentID, Contact_Name, Contact_Type, Contact_Email, Contact_DateOfBirth, Contact_Gender, Contact_PhoneNumber, Contact_Address) VALUES (2, 1, 'Mary Taylor', 'Mother', 'mary.taylor@example.com', '1975-02-02', 'Female', 1234567891, '123 Parent Rd');
INSERT INTO Contacts (ContactID, StudentID, Contact_Name, Contact_Type, Contact_Email, Contact_DateOfBirth, Contact_Gender, Contact_PhoneNumber, Contact_Address) VALUES (3, 2, 'James Martin', 'Father', 'james.martin@example.com', '1971-03-03', 'Male', 2233445566, '456 Parent Rd');
INSERT INTO Contacts (ContactID, StudentID, Contact_Name, Contact_Type, Contact_Email, Contact_DateOfBirth, Contact_Gender, Contact_PhoneNumber, Contact_Address) VALUES (4, 2, 'Emma Martin', 'Mother', 'emma.martin@example.com', '1976-04-04', 'Female', 2233445567, '456 Parent Rd');
INSERT INTO Contacts (ContactID, StudentID, Contact_Name, Contact_Type, Contact_Email, Contact_DateOfBirth, Contact_Gender, Contact_PhoneNumber, Contact_Address) VALUES (5, 3, 'Daniel Lee', 'Father', 'daniel.lee@example.com', '1972-05-05', 'Male', 3344556677, '789 Parent Rd');
INSERT INTO Contacts (ContactID, StudentID, Contact_Name, Contact_Type, Contact_Email, Contact_DateOfBirth, Contact_Gender, Contact_PhoneNumber, Contact_Address) VALUES (6, 3, 'Sarah Lee', 'Mother', 'sarah.lee@example.com', '1977-06-06', 'Female', 3344556678, '789 Parent Rd');
INSERT INTO Contacts (ContactID, StudentID, Contact_Name, Contact_Type, Contact_Email, Contact_DateOfBirth, Contact_Gender, Contact_PhoneNumber, Contact_Address) VALUES (7, 4, 'Robert Brown', 'Father', 'robert.brown@example.com', '1973-07-07', 'Male', 4455667788, '101 Parent Rd');
INSERT INTO Contacts (ContactID, StudentID, Contact_Name, Contact_Type, Contact_Email, Contact_DateOfBirth, Contact_Gender, Contact_PhoneNumber, Contact_Address) VALUES (8, 4, 'Linda Brown', 'Mother', 'linda.brown@example.com', '1978-08-08', 'Female', 4455667789, '101 Parent Rd');
INSERT INTO Contacts (ContactID, StudentID, Contact_Name, Contact_Type, Contact_Email, Contact_DateOfBirth, Contact_Gender, Contact_PhoneNumber, Contact_Address) VALUES (9, 5, 'William Wilson', 'Father', 'william.wilson@example.com', '1974-09-09', 'Male', 5566778899, '202 Parent Rd');
INSERT INTO Contacts (ContactID, StudentID, Contact_Name, Contact_Type, Contact_Email, Contact_DateOfBirth, Contact_Gender, Contact_PhoneNumber, Contact_Address) VALUES (10, 5, 'Patricia Wilson', 'Mother', 'patricia.wilson@example.com', '1979-10-10', 'Female', 5566778900, '202 Parent Rd');

-- Table: Course
DROP TABLE IF EXISTS Course;

CREATE TABLE IF NOT EXISTS Course (
    CourseID           INTEGER PRIMARY KEY,
    Course_Name        STRING  NOT NULL,
    Course_Description STRING,
    Course_StartDate   DATE    NOT NULL,
    Course_EndDate     DATE    NOT NULL,
    Course_Cost        INTEGER NOT NULL,
    Course_Credits     INTEGER NOT NULL
);

INSERT INTO Course (CourseID, Course_Name, Course_Description, Course_StartDate, Course_EndDate, Course_Cost, Course_Credits) VALUES (1, 'Introduction to Programming', 'A basic programming course using Python', '2024-01-01', '2024-06-01', 500, 3);
INSERT INTO Course (CourseID, Course_Name, Course_Description, Course_StartDate, Course_EndDate, Course_Cost, Course_Credits) VALUES (2, 'Data Structures and Algorithms', 'An advanced course on data structures and algorithms', '2024-02-01', '2024-07-01', 600, 4);
INSERT INTO Course (CourseID, Course_Name, Course_Description, Course_StartDate, Course_EndDate, Course_Cost, Course_Credits) VALUES (3, 'Database Management Systems', 'A course on relational database systems', '2024-03-01', '2024-08-01', 700, 3);
INSERT INTO Course (CourseID, Course_Name, Course_Description, Course_StartDate, Course_EndDate, Course_Cost, Course_Credits) VALUES (4, 'Web Development', 'A course on front-end and back-end web development', '2024-04-01', '2024-09-01', 650, 3);
INSERT INTO Course (CourseID, Course_Name, Course_Description, Course_StartDate, Course_EndDate, Course_Cost, Course_Credits) VALUES (5, 'Machine Learning', 'An introduction to machine learning techniques and algorithms', '2024-05-01', '2024-10-01', 750, 4);
INSERT INTO Course (CourseID, Course_Name, Course_Description, Course_StartDate, Course_EndDate, Course_Cost, Course_Credits) VALUES (6, 'Artificial Intelligence', 'A course on AI concepts and applications', '2024-06-01', '2024-11-01', 800, 4);
INSERT INTO Course (CourseID, Course_Name, Course_Description, Course_StartDate, Course_EndDate, Course_Cost, Course_Credits) VALUES (7, 'Operating Systems', 'A comprehensive course on computer operating systems', '2024-07-01', '2024-12-01', 550, 3);
INSERT INTO Course (CourseID, Course_Name, Course_Description, Course_StartDate, Course_EndDate, Course_Cost, Course_Credits) VALUES (8, 'Cybersecurity', 'A course on network security and cybersecurity protocols', '2024-08-01', '2024-12-01', 700, 4);
INSERT INTO Course (CourseID, Course_Name, Course_Description, Course_StartDate, Course_EndDate, Course_Cost, Course_Credits) VALUES (9, 'Cloud Computing', 'An introduction to cloud infrastructure and services', '2024-09-01', '2025-02-01', 720, 3);
INSERT INTO Course (CourseID, Course_Name, Course_Description, Course_StartDate, Course_EndDate, Course_Cost, Course_Credits) VALUES (10, 'Software Engineering', 'A course on software development methodologies and practices', '2024-10-01', '2025-03-01', 650, 3);

-- Table: Departments
DROP TABLE IF EXISTS Departments;

CREATE TABLE IF NOT EXISTS Departments (
    DepartmentID    INTEGER PRIMARY KEY,
    Department_Name STRING  NOT NULL,
    CampusID        INTEGER NOT NULL,
    FOREIGN KEY (
        CampusID
    )
    REFERENCES Campus (CampusID) 
);

INSERT INTO Departments (DepartmentID, Department_Name, CampusID) VALUES (1, 'Computer Science', 1);
INSERT INTO Departments (DepartmentID, Department_Name, CampusID) VALUES (2, 'Mathematics', 1);
INSERT INTO Departments (DepartmentID, Department_Name, CampusID) VALUES (3, 'Physics', 2);
INSERT INTO Departments (DepartmentID, Department_Name, CampusID) VALUES (4, 'Biology', 2);
INSERT INTO Departments (DepartmentID, Department_Name, CampusID) VALUES (5, 'Engineering', 3);
INSERT INTO Departments (DepartmentID, Department_Name, CampusID) VALUES (6, 'Business Administration', 3);
INSERT INTO Departments (DepartmentID, Department_Name, CampusID) VALUES (7, 'Psychology', 4);
INSERT INTO Departments (DepartmentID, Department_Name, CampusID) VALUES (8, 'Sociology', 4);
INSERT INTO Departments (DepartmentID, Department_Name, CampusID) VALUES (9, 'Literature', 5);
INSERT INTO Departments (DepartmentID, Department_Name, CampusID) VALUES (10, 'Law', 5);

-- Table: DepartmentsCourses
DROP TABLE IF EXISTS DepartmentsCourses;

CREATE TABLE IF NOT EXISTS DepartmentsCourses (
    DepartmentCourseID INTEGER PRIMARY KEY,
    DepartmentID       INTEGER NOT NULL,
    CourseID           INTEGER NOT NULL,
    FOREIGN KEY (
        DepartmentID
    )
    REFERENCES Departments (DepartmentID) ON DELETE CASCADE,
    FOREIGN KEY (
        CourseID
    )
    REFERENCES Course (CourseID) ON DELETE CASCADE
);

INSERT INTO DepartmentsCourses (DepartmentCourseID, DepartmentID, CourseID) VALUES (1, 1, 1);
INSERT INTO DepartmentsCourses (DepartmentCourseID, DepartmentID, CourseID) VALUES (2, 1, 2);
INSERT INTO DepartmentsCourses (DepartmentCourseID, DepartmentID, CourseID) VALUES (3, 2, 3);
INSERT INTO DepartmentsCourses (DepartmentCourseID, DepartmentID, CourseID) VALUES (4, 3, 4);
INSERT INTO DepartmentsCourses (DepartmentCourseID, DepartmentID, CourseID) VALUES (5, 4, 5);
INSERT INTO DepartmentsCourses (DepartmentCourseID, DepartmentID, CourseID) VALUES (6, 5, 6);
INSERT INTO DepartmentsCourses (DepartmentCourseID, DepartmentID, CourseID) VALUES (7, 6, 7);
INSERT INTO DepartmentsCourses (DepartmentCourseID, DepartmentID, CourseID) VALUES (8, 7, 8);
INSERT INTO DepartmentsCourses (DepartmentCourseID, DepartmentID, CourseID) VALUES (9, 8, 9);
INSERT INTO DepartmentsCourses (DepartmentCourseID, DepartmentID, CourseID) VALUES (10, 9, 10);

-- Table: Enrolment
DROP TABLE IF EXISTS Enrolment;

CREATE TABLE IF NOT EXISTS Enrolment (
    EnrolmentID    INTEGER PRIMARY KEY,
    StudentID      INTEGER NOT NULL,
    CourseID       INTEGER NOT NULL,
    EnrolmentDate  DATE    NOT NULL,
    CompletionDate DATE,
    FOREIGN KEY (
        StudentID
    )
    REFERENCES Students (StudentID) ON DELETE CASCADE,
    FOREIGN KEY (
        CourseID
    )
    REFERENCES Course (CourseID) ON DELETE CASCADE
);

INSERT INTO Enrolment (EnrolmentID, StudentID, CourseID, EnrolmentDate, CompletionDate) VALUES (1, 1, 1, '2024-01-01', '2028-01-01');
INSERT INTO Enrolment (EnrolmentID, StudentID, CourseID, EnrolmentDate, CompletionDate) VALUES (2, 2, 2, '2024-01-01', '2028-01-01');
INSERT INTO Enrolment (EnrolmentID, StudentID, CourseID, EnrolmentDate, CompletionDate) VALUES (3, 3, 3, '2024-01-01', '2028-01-01');
INSERT INTO Enrolment (EnrolmentID, StudentID, CourseID, EnrolmentDate, CompletionDate) VALUES (4, 4, 4, '2024-01-01', '2028-01-01');
INSERT INTO Enrolment (EnrolmentID, StudentID, CourseID, EnrolmentDate, CompletionDate) VALUES (5, 5, 5, '2024-01-01', '2028-01-01');
INSERT INTO Enrolment (EnrolmentID, StudentID, CourseID, EnrolmentDate, CompletionDate) VALUES (6, 6, 6, '2024-01-01', '2028-01-01');
INSERT INTO Enrolment (EnrolmentID, StudentID, CourseID, EnrolmentDate, CompletionDate) VALUES (7, 7, 7, '2024-01-01', '2028-01-01');
INSERT INTO Enrolment (EnrolmentID, StudentID, CourseID, EnrolmentDate, CompletionDate) VALUES (8, 8, 8, '2024-01-01', '2028-01-01');
INSERT INTO Enrolment (EnrolmentID, StudentID, CourseID, EnrolmentDate, CompletionDate) VALUES (9, 9, 9, '2024-01-01', '2028-01-01');
INSERT INTO Enrolment (EnrolmentID, StudentID, CourseID, EnrolmentDate, CompletionDate) VALUES (10, 10, 10, '2024-01-01', '2028-01-01');

-- Table: Finance
DROP TABLE IF EXISTS Finance;

CREATE TABLE IF NOT EXISTS Finance (
    FinanceID           INTEGER PRIMARY KEY,
    DepartmentID        INTEGER NOT NULL,
    Finance_Description STRING  NOT NULL,
    Finance_Year        DATE    NOT NULL,
    FOREIGN KEY (
        DepartmentID
    )
    REFERENCES Departments (DepartmentID) ON DELETE CASCADE
);

INSERT INTO Finance (FinanceID, DepartmentID, Finance_Description, Finance_Year) VALUES (1, 1, 'Annual budget for Computer Science department', '2024-01-01');
INSERT INTO Finance (FinanceID, DepartmentID, Finance_Description, Finance_Year) VALUES (2, 2, 'Annual budget for Mathematics department', '2024-01-01');
INSERT INTO Finance (FinanceID, DepartmentID, Finance_Description, Finance_Year) VALUES (3, 3, 'Annual budget for Physics department', '2024-01-01');
INSERT INTO Finance (FinanceID, DepartmentID, Finance_Description, Finance_Year) VALUES (4, 4, 'Annual budget for Biology department', '2024-01-01');
INSERT INTO Finance (FinanceID, DepartmentID, Finance_Description, Finance_Year) VALUES (5, 5, 'Annual budget for Engineering department', '2024-01-01');
INSERT INTO Finance (FinanceID, DepartmentID, Finance_Description, Finance_Year) VALUES (6, 6, 'Annual budget for Business Administration department', '2024-01-01');
INSERT INTO Finance (FinanceID, DepartmentID, Finance_Description, Finance_Year) VALUES (7, 7, 'Annual budget for Psychology department', '2024-01-01');
INSERT INTO Finance (FinanceID, DepartmentID, Finance_Description, Finance_Year) VALUES (8, 8, 'Annual budget for Sociology department', '2024-01-01');
INSERT INTO Finance (FinanceID, DepartmentID, Finance_Description, Finance_Year) VALUES (9, 9, 'Annual budget for Literature department', '2024-01-01');
INSERT INTO Finance (FinanceID, DepartmentID, Finance_Description, Finance_Year) VALUES (10, 10, 'Annual budget for Law department', '2024-01-01');

-- Table: MedicalInformation
DROP TABLE IF EXISTS MedicalInformation;

CREATE TABLE IF NOT EXISTS MedicalInformation (
    MedicalInformationID      INTEGER PRIMARY KEY,
    StudentID                 INTEGER NOT NULL,
    MedicalInformation_Status STRING,
    Condition_Name            STRING  NOT NULL,
    Condition_Description     STRING,
    FOREIGN KEY (
        StudentID
    )
    REFERENCES Students (StudentID) ON DELETE CASCADE
);

INSERT INTO MedicalInformation (MedicalInformationID, StudentID, MedicalInformation_Status, Condition_Name, Condition_Description) VALUES (1, 1, 'Active', 'Asthma', 'Mild asthma, requires inhaler use during physical activity');
INSERT INTO MedicalInformation (MedicalInformationID, StudentID, MedicalInformation_Status, Condition_Name, Condition_Description) VALUES (2, 2, 'Inactive', 'None', 'No known medical conditions');
INSERT INTO MedicalInformation (MedicalInformationID, StudentID, MedicalInformation_Status, Condition_Name, Condition_Description) VALUES (3, 3, 'Active', 'Diabetes', 'Requires insulin injection daily');
INSERT INTO MedicalInformation (MedicalInformationID, StudentID, MedicalInformation_Status, Condition_Name, Condition_Description) VALUES (4, 4, 'Inactive', 'None', 'No known medical conditions');
INSERT INTO MedicalInformation (MedicalInformationID, StudentID, MedicalInformation_Status, Condition_Name, Condition_Description) VALUES (5, 5, 'Active', 'Allergy', 'Allergic to nuts, carry epinephrine injector');
INSERT INTO MedicalInformation (MedicalInformationID, StudentID, MedicalInformation_Status, Condition_Name, Condition_Description) VALUES (6, 6, 'Inactive', 'None', 'No known medical conditions');
INSERT INTO MedicalInformation (MedicalInformationID, StudentID, MedicalInformation_Status, Condition_Name, Condition_Description) VALUES (7, 7, 'Active', 'Migraines', 'Occasional migraines, take pain relievers when necessary');
INSERT INTO MedicalInformation (MedicalInformationID, StudentID, MedicalInformation_Status, Condition_Name, Condition_Description) VALUES (8, 8, 'Inactive', 'None', 'No known medical conditions');
INSERT INTO MedicalInformation (MedicalInformationID, StudentID, MedicalInformation_Status, Condition_Name, Condition_Description) VALUES (9, 9, 'Active', 'Hypertension', 'Monitor blood pressure regularly, prescribed medication');
INSERT INTO MedicalInformation (MedicalInformationID, StudentID, MedicalInformation_Status, Condition_Name, Condition_Description) VALUES (10, 10, 'Inactive', 'None', 'No known medical conditions');

-- Table: Schedule
DROP TABLE IF EXISTS Schedule;

CREATE TABLE IF NOT EXISTS Schedule (
    ScheduleID         INTEGER PRIMARY KEY,
    StaffID            INTEGER NOT NULL,
    StudentID          INTEGER NOT NULL,
    CourseID           INTEGER NOT NULL,
    CampusID           INTEGER NOT NULL,
    Schedule_Date      DATE    NOT NULL,
    Schedule_DayOfWeek STRING  NOT NULL,
    Schedule_StartTime TIME    NOT NULL,
    Schedule_EndTime   TIME    NOT NULL,
    FOREIGN KEY (
        StaffID
    )
    REFERENCES Staff (StaffID) ON DELETE CASCADE,
    FOREIGN KEY (
        StudentID
    )
    REFERENCES Students (StudentID) ON DELETE CASCADE,
    FOREIGN KEY (
        CourseID
    )
    REFERENCES Course (CourseID) ON DELETE CASCADE,
    FOREIGN KEY (
        CampusID
    )
    REFERENCES Campus (CampusID) ON DELETE CASCADE
);

INSERT INTO Schedule (ScheduleID, StaffID, StudentID, CourseID, CampusID, Schedule_Date, Schedule_DayOfWeek, Schedule_StartTime, Schedule_EndTime) VALUES (1, 1, 1, 1, 1, '2024-01-01', 'Monday', '09:00', '12:00');
INSERT INTO Schedule (ScheduleID, StaffID, StudentID, CourseID, CampusID, Schedule_Date, Schedule_DayOfWeek, Schedule_StartTime, Schedule_EndTime) VALUES (2, 2, 2, 2, 2, '2024-01-02', 'Tuesday', '10:00', '13:00');
INSERT INTO Schedule (ScheduleID, StaffID, StudentID, CourseID, CampusID, Schedule_Date, Schedule_DayOfWeek, Schedule_StartTime, Schedule_EndTime) VALUES (3, 3, 3, 3, 3, '2024-01-03', 'Wednesday', '11:00', '14:00');
INSERT INTO Schedule (ScheduleID, StaffID, StudentID, CourseID, CampusID, Schedule_Date, Schedule_DayOfWeek, Schedule_StartTime, Schedule_EndTime) VALUES (4, 4, 4, 4, 4, '2024-01-04', 'Thursday', '12:00', '15:00');
INSERT INTO Schedule (ScheduleID, StaffID, StudentID, CourseID, CampusID, Schedule_Date, Schedule_DayOfWeek, Schedule_StartTime, Schedule_EndTime) VALUES (5, 5, 5, 5, 5, '2024-01-05', 'Friday', '13:00', '16:00');
INSERT INTO Schedule (ScheduleID, StaffID, StudentID, CourseID, CampusID, Schedule_Date, Schedule_DayOfWeek, Schedule_StartTime, Schedule_EndTime) VALUES (6, 6, 6, 6, 6, '2024-01-06', 'Saturday', '14:00', '17:00');
INSERT INTO Schedule (ScheduleID, StaffID, StudentID, CourseID, CampusID, Schedule_Date, Schedule_DayOfWeek, Schedule_StartTime, Schedule_EndTime) VALUES (7, 7, 7, 7, 7, '2024-01-07', 'Sunday', '15:00', '18:00');
INSERT INTO Schedule (ScheduleID, StaffID, StudentID, CourseID, CampusID, Schedule_Date, Schedule_DayOfWeek, Schedule_StartTime, Schedule_EndTime) VALUES (8, 8, 8, 8, 8, '2024-01-08', 'Monday', '16:00', '19:00');
INSERT INTO Schedule (ScheduleID, StaffID, StudentID, CourseID, CampusID, Schedule_Date, Schedule_DayOfWeek, Schedule_StartTime, Schedule_EndTime) VALUES (9, 9, 9, 9, 9, '2024-01-09', 'Tuesday', '17:00', '20:00');
INSERT INTO Schedule (ScheduleID, StaffID, StudentID, CourseID, CampusID, Schedule_Date, Schedule_DayOfWeek, Schedule_StartTime, Schedule_EndTime) VALUES (10, 10, 10, 10, 10, '2024-01-10', 'Wednesday', '18:00', '21:00');

-- Table: Scholarship
DROP TABLE IF EXISTS Scholarship;

CREATE TABLE IF NOT EXISTS Scholarship (
    ScholarshipID       INTEGER PRIMARY KEY,
    FeesID              INTEGER NOT NULL,
    Scholarship_Amount  INTEGER NOT NULL,
    Scholarship_Sponsor STRING  NOT NULL,
    Scholarship_Reason  STRING,
    FOREIGN KEY (
        FeesID
    )
    REFERENCES StudentFees (FeesID) ON DELETE CASCADE
);

INSERT INTO Scholarship (ScholarshipID, FeesID, Scholarship_Amount, Scholarship_Sponsor, Scholarship_Reason) VALUES (1, 1, 500, 'Government', 'Merit-based scholarship');
INSERT INTO Scholarship (ScholarshipID, FeesID, Scholarship_Amount, Scholarship_Sponsor, Scholarship_Reason) VALUES (2, 2, 600, 'Private', 'Need-based scholarship');
INSERT INTO Scholarship (ScholarshipID, FeesID, Scholarship_Amount, Scholarship_Sponsor, Scholarship_Reason) VALUES (3, 3, 700, 'University', 'Academic excellence scholarship');
INSERT INTO Scholarship (ScholarshipID, FeesID, Scholarship_Amount, Scholarship_Sponsor, Scholarship_Reason) VALUES (4, 4, 800, 'Private', 'Need-based scholarship');
INSERT INTO Scholarship (ScholarshipID, FeesID, Scholarship_Amount, Scholarship_Sponsor, Scholarship_Reason) VALUES (5, 5, 900, 'Government', 'Merit-based scholarship');
INSERT INTO Scholarship (ScholarshipID, FeesID, Scholarship_Amount, Scholarship_Sponsor, Scholarship_Reason) VALUES (6, 6, 1000, 'University', 'Academic excellence scholarship');
INSERT INTO Scholarship (ScholarshipID, FeesID, Scholarship_Amount, Scholarship_Sponsor, Scholarship_Reason) VALUES (7, 7, 1100, 'Private', 'Need-based scholarship');
INSERT INTO Scholarship (ScholarshipID, FeesID, Scholarship_Amount, Scholarship_Sponsor, Scholarship_Reason) VALUES (8, 8, 1200, 'Government', 'Merit-based scholarship');
INSERT INTO Scholarship (ScholarshipID, FeesID, Scholarship_Amount, Scholarship_Sponsor, Scholarship_Reason) VALUES (9, 9, 1300, 'Private', 'Need-based scholarship');
INSERT INTO Scholarship (ScholarshipID, FeesID, Scholarship_Amount, Scholarship_Sponsor, Scholarship_Reason) VALUES (10, 10, 1400, 'University', 'Academic excellence scholarship');

-- Table: Staff
DROP TABLE IF EXISTS Staff;

CREATE TABLE IF NOT EXISTS Staff (
    StaffID               INTEGER PRIMARY KEY,
    GlobalPersonnelID     INTEGER UNIQUE
                                  NOT NULL,
    Staff_Name            STRING  NOT NULL,
    CourseID              INTEGER NOT NULL,
    Staff_Email           STRING  UNIQUE
                                  NOT NULL,
    Staff_DateOfBirth     DATE,
    Staff_Gender          STRING,
    Staff_PhoneNumber     INTEGER,
    Staff_Address         STRING,
    Staff_BackgroundCheck STRING  NOT NULL,
    Staff_AnnualSalary    INTEGER,
    FOREIGN KEY (
        CourseID
    )
    REFERENCES Course (CourseID) ON DELETE CASCADE
);

INSERT INTO Staff (StaffID, GlobalPersonnelID, Staff_Name, CourseID, Staff_Email, Staff_DateOfBirth, Staff_Gender, Staff_PhoneNumber, Staff_Address, Staff_BackgroundCheck, Staff_AnnualSalary) VALUES (1, 1, 'John Doe', 1, 'johndoe@example.com', '1980-01-01', 'Male', 12345678901, '123 Main St', 'Cleared', 60000);
INSERT INTO Staff (StaffID, GlobalPersonnelID, Staff_Name, CourseID, Staff_Email, Staff_DateOfBirth, Staff_Gender, Staff_PhoneNumber, Staff_Address, Staff_BackgroundCheck, Staff_AnnualSalary) VALUES (2, 2, 'Jane Smith', 2, 'janesmith@example.com', '1985-02-02', 'Female', 12345678911, '456 Oak St', 'Cleared', 65000);
INSERT INTO Staff (StaffID, GlobalPersonnelID, Staff_Name, CourseID, Staff_Email, Staff_DateOfBirth, Staff_Gender, Staff_PhoneNumber, Staff_Address, Staff_BackgroundCheck, Staff_AnnualSalary) VALUES (3, 3, 'Alice Johnson', 3, 'alicej@example.com', '1990-03-03', 'Female', 12345678921, '789 Pine St', 'Cleared', 70000);
INSERT INTO Staff (StaffID, GlobalPersonnelID, Staff_Name, CourseID, Staff_Email, Staff_DateOfBirth, Staff_Gender, Staff_PhoneNumber, Staff_Address, Staff_BackgroundCheck, Staff_AnnualSalary) VALUES (4, 4, 'Bob Brown', 4, 'bobbrown@example.com', '1983-04-04', 'Male', 12345678931, '101 Maple St', 'Cleared', 62000);
INSERT INTO Staff (StaffID, GlobalPersonnelID, Staff_Name, CourseID, Staff_Email, Staff_DateOfBirth, Staff_Gender, Staff_PhoneNumber, Staff_Address, Staff_BackgroundCheck, Staff_AnnualSalary) VALUES (5, 5, 'Charlie Davis', 5, 'charlied@example.com', '1988-05-05', 'Male', 12345678941, '202 Birch St', 'Cleared', 68000);
INSERT INTO Staff (StaffID, GlobalPersonnelID, Staff_Name, CourseID, Staff_Email, Staff_DateOfBirth, Staff_Gender, Staff_PhoneNumber, Staff_Address, Staff_BackgroundCheck, Staff_AnnualSalary) VALUES (6, 6, 'David Wilson', 6, 'davidw@example.com', '1981-06-06', 'Male', 12345678951, '303 Cedar St', 'Cleared', 72000);
INSERT INTO Staff (StaffID, GlobalPersonnelID, Staff_Name, CourseID, Staff_Email, Staff_DateOfBirth, Staff_Gender, Staff_PhoneNumber, Staff_Address, Staff_BackgroundCheck, Staff_AnnualSalary) VALUES (7, 7, 'Emma White', 7, 'emmaw@example.com', '1992-07-07', 'Female', 12345678961, '404 Elm St', 'Cleared', 59000);
INSERT INTO Staff (StaffID, GlobalPersonnelID, Staff_Name, CourseID, Staff_Email, Staff_DateOfBirth, Staff_Gender, Staff_PhoneNumber, Staff_Address, Staff_BackgroundCheck, Staff_AnnualSalary) VALUES (8, 8, 'Frank Green', 8, 'frankg@example.com', '1987-08-08', 'Male', 12345678971, '505 Walnut St', 'Cleared', 63000);
INSERT INTO Staff (StaffID, GlobalPersonnelID, Staff_Name, CourseID, Staff_Email, Staff_DateOfBirth, Staff_Gender, Staff_PhoneNumber, Staff_Address, Staff_BackgroundCheck, Staff_AnnualSalary) VALUES (9, 9, 'Grace Harris', 9, 'graceh@example.com', '1993-09-09', 'Female', 12345678981, '606 Fir St', 'Cleared', 71000);
INSERT INTO Staff (StaffID, GlobalPersonnelID, Staff_Name, CourseID, Staff_Email, Staff_DateOfBirth, Staff_Gender, Staff_PhoneNumber, Staff_Address, Staff_BackgroundCheck, Staff_AnnualSalary) VALUES (10, 10, 'Henry Clark', 10, 'henryc@example.com', '1986-10-10', 'Male', 12345678991, '707 Redwood St', 'Cleared', 75000);

-- Table: StudentFees
DROP TABLE IF EXISTS StudentFees;

CREATE TABLE IF NOT EXISTS StudentFees (
    FeesID         INTEGER PRIMARY KEY,
    StudentID      INTEGER NOT NULL,
    CourseID       INTEGER NOT NULL,
    StartDate      DATE    NOT NULL,
    YearlyInterest INTEGER,
    FeeAmount      INTEGER NOT NULL,
    Status         STRING  NOT NULL,
    FOREIGN KEY (
        StudentID
    )
    REFERENCES Students (StudentID) ON DELETE CASCADE,
    FOREIGN KEY (
        CourseID
    )
    REFERENCES Course (CourseID) 
);

INSERT INTO StudentFees (FeesID, StudentID, CourseID, StartDate, YearlyInterest, FeeAmount, Status) VALUES (1, 1, 1, '2024-01-01', 5, 1000, 'Paid');
INSERT INTO StudentFees (FeesID, StudentID, CourseID, StartDate, YearlyInterest, FeeAmount, Status) VALUES (2, 2, 2, '2024-01-01', 5, 1200, 'Paid');
INSERT INTO StudentFees (FeesID, StudentID, CourseID, StartDate, YearlyInterest, FeeAmount, Status) VALUES (3, 3, 3, '2024-01-01', 5, 1300, 'Unpaid');
INSERT INTO StudentFees (FeesID, StudentID, CourseID, StartDate, YearlyInterest, FeeAmount, Status) VALUES (4, 4, 4, '2024-01-01', 5, 1100, 'Paid');
INSERT INTO StudentFees (FeesID, StudentID, CourseID, StartDate, YearlyInterest, FeeAmount, Status) VALUES (5, 5, 5, '2024-01-01', 5, 1400, 'Unpaid');
INSERT INTO StudentFees (FeesID, StudentID, CourseID, StartDate, YearlyInterest, FeeAmount, Status) VALUES (6, 6, 6, '2024-01-01', 5, 1500, 'Paid');
INSERT INTO StudentFees (FeesID, StudentID, CourseID, StartDate, YearlyInterest, FeeAmount, Status) VALUES (7, 7, 7, '2024-01-01', 5, 1600, 'Paid');
INSERT INTO StudentFees (FeesID, StudentID, CourseID, StartDate, YearlyInterest, FeeAmount, Status) VALUES (8, 8, 8, '2024-01-01', 5, 1700, 'Unpaid');
INSERT INTO StudentFees (FeesID, StudentID, CourseID, StartDate, YearlyInterest, FeeAmount, Status) VALUES (9, 9, 9, '2024-01-01', 5, 1800, 'Paid');
INSERT INTO StudentFees (FeesID, StudentID, CourseID, StartDate, YearlyInterest, FeeAmount, Status) VALUES (10, 10, 10, '2024-01-01', 5, 1900, 'Unpaid');

-- Table: Students
DROP TABLE IF EXISTS Students;

CREATE TABLE IF NOT EXISTS Students (
    StudentID           INTEGER PRIMARY KEY,
    Student_Name        STRING  NOT NULL,
    Student_Email       STRING  UNIQUE
                                NOT NULL,
    CourseID            INTEGER NOT NULL,
    Student_DateOfBirth DATE,
    Student_Gender      STRING,
    Student_PhoneNumber INTEGER,
    Student_Address     STRING,
    Student_StartDate   DATE    NOT NULL,
    Student_EndDate     DATE,
    FOREIGN KEY (
        CourseID
    )
    REFERENCES Course (CourseID) ON DELETE CASCADE
);

INSERT INTO Students (StudentID, Student_Name, Student_Email, CourseID, Student_DateOfBirth, Student_Gender, Student_PhoneNumber, Student_Address, Student_StartDate, Student_EndDate) VALUES (1, 'Michael Taylor', 'michael@example.com', 1, '2000-01-01', 'Male', 9876543210, '123 Student Rd', '2024-01-01', '2028-01-01');
INSERT INTO Students (StudentID, Student_Name, Student_Email, CourseID, Student_DateOfBirth, Student_Gender, Student_PhoneNumber, Student_Address, Student_StartDate, Student_EndDate) VALUES (2, 'Sophia Martin', 'sophia@example.com', 2, '1999-02-02', 'Female', 9876543211, '456 Student Rd', '2024-01-01', '2028-01-01');
INSERT INTO Students (StudentID, Student_Name, Student_Email, CourseID, Student_DateOfBirth, Student_Gender, Student_PhoneNumber, Student_Address, Student_StartDate, Student_EndDate) VALUES (3, 'James Lee', 'jameslee@example.com', 3, '2001-03-03', 'Male', 9876543212, '789 Student Rd', '2024-01-01', '2028-01-01');
INSERT INTO Students (StudentID, Student_Name, Student_Email, CourseID, Student_DateOfBirth, Student_Gender, Student_PhoneNumber, Student_Address, Student_StartDate, Student_EndDate) VALUES (4, 'Olivia Brown', 'oliviab@example.com', 4, '2000-04-04', 'Female', 9876543213, '101 Student Rd', '2024-01-01', '2028-01-01');
INSERT INTO Students (StudentID, Student_Name, Student_Email, CourseID, Student_DateOfBirth, Student_Gender, Student_PhoneNumber, Student_Address, Student_StartDate, Student_EndDate) VALUES (5, 'Liam Wilson', 'liamw@example.com', 5, '1998-05-05', 'Male', 9876543214, '202 Student Rd', '2024-01-01', '2028-01-01');
INSERT INTO Students (StudentID, Student_Name, Student_Email, CourseID, Student_DateOfBirth, Student_Gender, Student_PhoneNumber, Student_Address, Student_StartDate, Student_EndDate) VALUES (6, 'Isabella Moore', 'isabella@example.com', 6, '1997-06-06', 'Female', 9876543215, '303 Student Rd', '2024-01-01', '2028-01-01');
INSERT INTO Students (StudentID, Student_Name, Student_Email, CourseID, Student_DateOfBirth, Student_Gender, Student_PhoneNumber, Student_Address, Student_StartDate, Student_EndDate) VALUES (7, 'Ethan Scott', 'ethanscott@example.com', 7, '1999-07-07', 'Male', 9876543216, '404 Student Rd', '2024-01-01', '2028-01-01');
INSERT INTO Students (StudentID, Student_Name, Student_Email, CourseID, Student_DateOfBirth, Student_Gender, Student_PhoneNumber, Student_Address, Student_StartDate, Student_EndDate) VALUES (8, 'Ava Adams', 'avaadams@example.com', 8, '2000-08-08', 'Female', 9876543217, '505 Student Rd', '2024-01-01', '2028-01-01');
INSERT INTO Students (StudentID, Student_Name, Student_Email, CourseID, Student_DateOfBirth, Student_Gender, Student_PhoneNumber, Student_Address, Student_StartDate, Student_EndDate) VALUES (9, 'Lucas Harris', 'lucash@example.com', 9, '2001-09-09', 'Male', 9876543218, '606 Student Rd', '2024-01-01', '2028-01-01');
INSERT INTO Students (StudentID, Student_Name, Student_Email, CourseID, Student_DateOfBirth, Student_Gender, Student_PhoneNumber, Student_Address, Student_StartDate, Student_EndDate) VALUES (10, 'Mia Clark', 'miac@example.com', 10, '1998-10-10', 'Female', 9876543219, '707 Student Rd', '2024-01-01', '2028-01-01');

-- Table: UserRoles
DROP TABLE IF EXISTS UserRoles;

CREATE TABLE IF NOT EXISTS UserRoles (
    RoleID               INTEGER PRIMARY KEY,
    GlobalPersonnelID    INTEGER UNIQUE,
    Contact_Email        STRING  UNIQUE,
    Student_Email        STRING  UNIQUE,
    Role_Name            STRING  NOT NULL,
    Use_Type             STRING  NOT NULL,
    Role_PermissionLevel INTEGER NOT NULL,
    CONSTRAINT fk_GlobalPersonnelID FOREIGN KEY (
        GlobalPersonnelID
    )
    REFERENCES Staff (StaffID),
    CONSTRAINT fk_Contact_Email FOREIGN KEY (
        Contact_Email
    )
    REFERENCES Contacts (Contact_Email),
    CONSTRAINT fk_Student_Email FOREIGN KEY (
        Student_Email
    )
    REFERENCES Students (Student_Email) 
);

INSERT INTO UserRoles (RoleID, GlobalPersonnelID, Contact_Email, Student_Email, Role_Name, Use_Type, Role_PermissionLevel) VALUES (1, 1, NULL, NULL, 'Teacher', 'Staff', 3);
INSERT INTO UserRoles (RoleID, GlobalPersonnelID, Contact_Email, Student_Email, Role_Name, Use_Type, Role_PermissionLevel) VALUES (2, NULL, NULL, 'sophia@example.com', 'Student', 'Student', 1);
INSERT INTO UserRoles (RoleID, GlobalPersonnelID, Contact_Email, Student_Email, Role_Name, Use_Type, Role_PermissionLevel) VALUES (3, NULL, 'robert.brown@example.com', NULL, 'Guardian', 'Contact', 2);
INSERT INTO UserRoles (RoleID, GlobalPersonnelID, Contact_Email, Student_Email, Role_Name, Use_Type, Role_PermissionLevel) VALUES (4, NULL, 'emma.martin@example.com', NULL, 'Parent', 'Contact', 2);
INSERT INTO UserRoles (RoleID, GlobalPersonnelID, Contact_Email, Student_Email, Role_Name, Use_Type, Role_PermissionLevel) VALUES (5, 2, NULL, NULL, 'Support', 'Staff', 2);
INSERT INTO UserRoles (RoleID, GlobalPersonnelID, Contact_Email, Student_Email, Role_Name, Use_Type, Role_PermissionLevel) VALUES (6, 3, NULL, NULL, 'HR', 'Staff', 3);
INSERT INTO UserRoles (RoleID, GlobalPersonnelID, Contact_Email, Student_Email, Role_Name, Use_Type, Role_PermissionLevel) VALUES (7, 4, NULL, NULL, 'Admin', 'Admin', 4);
INSERT INTO UserRoles (RoleID, GlobalPersonnelID, Contact_Email, Student_Email, Role_Name, Use_Type, Role_PermissionLevel) VALUES (8, 5, NULL, NULL, 'Librarian', 'Staff', 2);
INSERT INTO UserRoles (RoleID, GlobalPersonnelID, Contact_Email, Student_Email, Role_Name, Use_Type, Role_PermissionLevel) VALUES (9, 6, NULL, NULL, 'IT Support', 'Staff', 2);
INSERT INTO UserRoles (RoleID, GlobalPersonnelID, Contact_Email, Student_Email, Role_Name, Use_Type, Role_PermissionLevel) VALUES (10, NULL, 'linda.brown@example.com', NULL, 'Alumni', 'External', 1);

-- Table: Users
DROP TABLE IF EXISTS Users;

CREATE TABLE IF NOT EXISTS Users (
    UserID            INTEGER PRIMARY KEY,
    User_Name         STRING  UNIQUE
                              NOT NULL,
    User_PasswordHash STRING  NOT NULL,
    RoleID            INTEGER NOT NULL,
    FOREIGN KEY (
        RoleID
    )
    REFERENCES UserRoles (RoleID) ON DELETE CASCADE
);

INSERT INTO Users (UserID, User_Name, User_PasswordHash, RoleID) VALUES (1, 'john.doe', 'hashedpassword123', 1);
INSERT INTO Users (UserID, User_Name, User_PasswordHash, RoleID) VALUES (2, 'alice.smith', 'hashedpassword123', 2);
INSERT INTO Users (UserID, User_Name, User_PasswordHash, RoleID) VALUES (3, 'jane.doe', 'hashedpassword123', 3);
INSERT INTO Users (UserID, User_Name, User_PasswordHash, RoleID) VALUES (4, 'michael.johnson', 'hashedpassword123', 4);
INSERT INTO Users (UserID, User_Name, User_PasswordHash, RoleID) VALUES (5, 'susan.martinez', 'hashedpassword123', 5);
INSERT INTO Users (UserID, User_Name, User_PasswordHash, RoleID) VALUES (6, 'james.rodrigez', 'hashed_password_123', 1);
INSERT INTO Users (UserID, User_Name, User_PasswordHash, RoleID) VALUES (7, 'melinda.jones', 'hashed_password_123', 2);
INSERT INTO Users (UserID, User_Name, User_PasswordHash, RoleID) VALUES (8, 'sam.smith', 'hashed_password_123', 3);
INSERT INTO Users (UserID, User_Name, User_PasswordHash, RoleID) VALUES (9, 'ronaldo.nazario', 'hashed_password_123', 4);
INSERT INTO Users (UserID, User_Name, User_PasswordHash, RoleID) VALUES (10, 'benzema.messi', 'hashed_password_123', 5);

-- View: Attendance_View
DROP VIEW IF EXISTS Attendance_View;
CREATE VIEW IF NOT EXISTS Attendance_View AS
    SELECT Students.StudentID,
           Students.Student_Name,
           Schedule.Schedule_Date,
           Attendance.Attendance_Status,
           Attendance.CheckInTime,
           Attendance.CheckOutTime,
           Staff.Staff_Name AS Teacher_Name,
           Course.Course_Name
      FROM Attendance
           INNER JOIN
           Schedule ON Attendance.ScheduleID = Schedule.ScheduleID
           INNER JOIN
           Students ON Schedule.StudentID = Students.StudentID
           INNER JOIN
           Staff ON Schedule.StaffID = Staff.StaffID
           INNER JOIN
           Course ON Schedule.CourseID = Course.CourseID;


-- View: Parent_View
DROP VIEW IF EXISTS Parent_View;
CREATE VIEW IF NOT EXISTS Parent_View AS
    SELECT Contacts.ContactID,
           Contacts.Contact_Name,
           Contacts.Contact_Type,
           Contacts.Contact_Email,
           Contacts.Contact_PhoneNumber,
           Contacts.Contact_DateOfBirth,
           Contacts.Contact_Gender,
           Contacts.Contact_Address,
           Students.Student_Name AS Associated_Student
      FROM Contacts
           INNER JOIN
           Students ON Contacts.StudentID = Students.StudentID;


-- View: Scholarship_View
DROP VIEW IF EXISTS Scholarship_View;
CREATE VIEW IF NOT EXISTS Scholarship_View AS
    SELECT Students.StudentID,
           Students.Student_Name,
           StudentFees.FeeAmount,
           Scholarship.Scholarship_Amount,
           Scholarship.Scholarship_Sponsor,
           Scholarship.Scholarship_Reason
      FROM Scholarship
           INNER JOIN
           StudentFees ON Scholarship.FeesID = StudentFees.FeesID
           INNER JOIN
           Students ON StudentFees.StudentID = Students.StudentID;


-- View: Student_View
DROP VIEW IF EXISTS Student_View;
CREATE VIEW IF NOT EXISTS Student_View AS
    SELECT Students.StudentID,
           Students.Student_Name,
           Students.Student_Email,
           Students.Student_PhoneNumber,
           Students.Student_Gender,
           Students.Student_DateOfBirth,
           Students.Student_Address,
           Course.Course_Name,
           Students.Student_StartDate,
           Students.Student_EndDate
      FROM Students
           INNER JOIN
           Course ON Students.CourseID = Course.CourseID;


-- View: Student_ViewMedical
DROP VIEW IF EXISTS Student_ViewMedical;
CREATE VIEW IF NOT EXISTS Student_ViewMedical AS
    SELECT Students.StudentID,
           Students.Student_Name,
           MedicalInformation.Condition_Name,
           MedicalInformation.Condition_Description,
           MedicalInformation.MedicalInformation_Status
      FROM Students
           INNER JOIN
           MedicalInformation ON Students.StudentID = MedicalInformation.StudentID;


-- View: StudentFees_View
DROP VIEW IF EXISTS StudentFees_View;
CREATE VIEW IF NOT EXISTS StudentFees_View AS
    SELECT Students.StudentID,
           Students.Student_Name,
           Course.Course_Name,
           StudentFees.FeeAmount,
           StudentFees.Status,
           StudentFees.StartDate,
           StudentFees.YearlyInterest
      FROM StudentFees
           INNER JOIN
           Students ON StudentFees.StudentID = Students.StudentID
           INNER JOIN
           Course ON StudentFees.CourseID = Course.CourseID;


-- View: Teacher_ExpandedView
DROP VIEW IF EXISTS Teacher_ExpandedView;
CREATE VIEW IF NOT EXISTS Teacher_ExpandedView AS
    SELECT Staff.StaffID,
           Staff.Staff_Name,
           Staff.Staff_Email,
           Staff.Staff_PhoneNumber,
           Staff.Staff_Address,
           Staff.Staff_AnnualSalary,
           Course.CourseID,
           Course.Course_Name,
           Course.Course_StartDate,
           Course.Course_EndDate,
           Campus.Campus_Name,
           Schedule.Schedule_Date,
           Schedule.Schedule_DayOfWeek,
           Schedule.Schedule_StartTime,
           Schedule.Schedule_EndTime,
           COUNT(Attendance.AttendanceID) AS Total_Attendance_Records
      FROM Staff
           INNER JOIN
           Course ON Staff.CourseID = Course.CourseID
           INNER JOIN
           Schedule ON Staff.StaffID = Schedule.StaffID
           INNER JOIN
           Campus ON Schedule.CampusID = Campus.CampusID
           LEFT JOIN
           Attendance ON Schedule.ScheduleID = Attendance.ScheduleID
     GROUP BY Staff.StaffID,
              Course.CourseID,
              Schedule.ScheduleID,
              Campus.CampusID;


-- View: Teacher_View
DROP VIEW IF EXISTS Teacher_View;
CREATE VIEW IF NOT EXISTS Teacher_View AS
    SELECT Staff.StaffID,
           Staff.GlobalPersonnelID,
           Staff.Staff_DateOfBirth,
           Staff.Staff_Gender,
           Staff.Staff_Name,
           Staff.Staff_Email,
           Staff.Staff_PhoneNumber,
           Staff.Staff_Address,
           Course.Course_Name,
           Staff.Staff_AnnualSalary
      FROM Staff
           INNER JOIN
           Course ON Staff.CourseID = Course.CourseID;


COMMIT TRANSACTION;
PRAGMA foreign_keys = on;
