CREATE DATABASE jobportal;
USE jobportal;
CREATE TABLE Candidates (
    candidate_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(40),
    email VARCHAR(30),
    phone VARCHAR(10) unique,
    qualification VARCHAR(100),
    experience_years INT,
    preferred_role VARCHAR(50),
    location VARCHAR(100),
    skill_set VARCHAR(200),
    registration_date DATE
);
CREATE TABLE Clients (
    client_id INT PRIMARY KEY AUTO_INCREMENT,
    company_name VARCHAR(100),
    industry VARCHAR(30),
    contact_person VARCHAR(100),
    contact_email VARCHAR(30),
    phone VARCHAR(10) unique not null,
    location VARCHAR(100)
);
CREATE TABLE Job_Openings (
    job_id INT PRIMARY KEY AUTO_INCREMENT,
    client_id INT,
    job_title VARCHAR(40),
    job_level VARCHAR(50),
    required_experience INT,
    salary_range VARCHAR(50),
    location VARCHAR(100),
    posting_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (client_id) REFERENCES Clients(client_id)
);
CREATE TABLE Applications (
    application_id INT PRIMARY KEY AUTO_INCREMENT,
    candidate_id INT,
    job_id INT,
    application_date DATE,
    application_status VARCHAR(50),
    FOREIGN KEY (candidate_id) REFERENCES Candidates(candidate_id),
    FOREIGN KEY (job_id) REFERENCES Job_Openings(job_id)
);
CREATE TABLE Interviews (
    interview_id INT PRIMARY KEY AUTO_INCREMENT,
    application_id INT,
    interview_round VARCHAR(50),
    interview_date DATE,
    interviewer_name VARCHAR(100),
    feedback VARCHAR(200),
    result VARCHAR(50),
    FOREIGN KEY (application_id) REFERENCES Applications(application_id)
);
CREATE TABLE Placements (
    placement_id INT PRIMARY KEY AUTO_INCREMENT,
    candidate_id INT,
    job_id INT,
    joining_date DATE,
    offered_salary VARCHAR(50),
    placement_status VARCHAR(50),
    FOREIGN KEY (candidate_id) REFERENCES Candidates(candidate_id),
    FOREIGN KEY (job_id) REFERENCES Job_Openings(job_id)
);
INSERT INTO Candidates 
(name, email, phone, qualification, experience_years, preferred_role, location, skill_set, registration_date)
VALUES
-- Candidate1
('Aman Gupta','aman@gmail.com','9876543212','B.Tech',2,'Software Developer','Noida','Python, SQL','2024-03-05'),
-- Candidate 2
('Neha Verma','neha@gmail.com','9876543213','MBA',4,'HR Executive','Delhi','Recruitment, Training','2024-03-07'),
-- Candidate 3
('Rohit Kumar','rohit@gmail.com','9876543214','BCA',1,'Web Developer','Lucknow','HTML, CSS, JavaScript','2024-03-10'),
-- Candidate 4
('Sneha Patel','sneha@gmail.com','9876543215','M.Tech',6,'Data Analyst','Pune','Python, Power BI','2024-03-11'),
-- Candidate 5
('Arjun Singh','arjun@gmail.com','9876543216','B.Tech',3,'Software Tester','Hyderabad','Testing, Selenium','2024-03-12');

INSERT INTO Clients
(company_name, industry, contact_person, contact_email, phone, location)
VALUES
-- Client 1
('NextGen Solutions','IT','Karan Malhotra','karan@nextgen.com','9876544444','Delhi'),
-- Client 2
('Bright HR Services','HR Consulting','Simran Kaur','simran@brighthr.com','9876545555','Chandigarh'),
-- Client 3
('FinTech India','Finance','Vikas Agarwal','vikas@fintech.com','9876546666','Pune'),
-- Client 4
('DigitalWave','Digital Marketing','Ankit Jain','ankit@digitalwave.com','9876547777','Gurgaon');

INSERT INTO Job_Openings
(job_id, client_id, job_title, job_level, required_experience, salary_range, location, posting_date, status)
VALUES
-- Job Opening 1
(1,1,'Software Engineer','Entry',2,'4-6 LPA','Bangalore','2024-03-01','Open'),
-- Job Opening 2
(2,2,'HR Manager','Senior',5,'10-15 LPA','Mumbai','2024-03-02','Open'),
-- Job Opening 3
(3,1,'Backend Developer','Middle',3,'6-8 LPA','Bangalore','2024-03-15','Open'),
-- Job Opening 4
(4,3,'Financial Analyst','Senior',6,'12-16 LPA','Pune','2024-03-16','Open'),
-- Job Opening 5
(5,4,'Digital Marketing Executive','Entry',1,'3-5 LPA','Gurgaon','2024-03-17','Open');

INSERT INTO Applications
(candidate_id, job_id, application_date, application_status)
VALUES
-- Candidate 1 applied for Job 1
(1,1,'2024-03-20','Applied'),
-- Candidate 2 applied for Job 2
(2,2,'2024-03-21','Shortlisted'),
-- Candidate 3 applied for Job 3
(3,3,'2024-03-22','Interview'),
-- Candidate 4 applied for Job 4
(4,4,'2024-03-23','Applied'),
-- Candidate 5 applied for Job 5
(5,5,'2024-03-24','Shortlisted');

INSERT INTO Interviews
(application_id, interview_round, interview_date, interviewer_name, feedback, result)
VALUES
-- Interview 1
(1,'Technical Round','2024-03-25','Rajesh Khanna','Good technical knowledge','Pass'),
-- Interview 2
(2,'HR Round','2024-03-26','Anita Sharma','Strong communication','Pass'),
-- Interview 3
(3,'Technical Round','2024-03-27','Suresh Iyer','Needs improvement','Fail'),
-- Interview 4
(4,'Initial Round','2024-03-28','Kavita Singh','Average performance','Pending');

INSERT INTO Placements
(candidate_id, job_id, joining_date, offered_salary, placement_status)
VALUES
-- Candidate 1 got placed
(1,1,'2024-04-01','5 LPA','Joined'),
-- Candidate 2 got placed
(2,2,'2024-04-05','12 LPA','Joined'),
-- Candidate 3 got placed
(3,3,'2024-04-10','7 LPA','Selected'),
-- Candidate 4 got placed
(4,4,'2024-04-12','14 LPA','Selected'),
-- Candidate 5 got placed
(5,5,'2024-04-15','4 LPA','Joined');

SELECT * FROM candidates;
SELECT job_title,location,salary_range FROM Job_Openings;
SELECT * FROM applications;

-- This query join candidates,application,job_opening tables,
-- It show which candidate applied for which job and what is their status
SELECT c.name,j.job_title,a.application_status FROM applications a
JOIN candidates c
ON a.candidate_id=c.candidate_id
JOIN job_openings j
ON a.job_id=j.job_id;

-- This query show interview details of candidates(name,interview_round,interview_date,result).
SELECT c.name,i.interview_round,i.interview_date,i.result FROM interviews i 
JOIN applications a 
ON i.application_id=a.application_id
JOIN candidates c 
ON a.candidate_id=c.candidate_id;
