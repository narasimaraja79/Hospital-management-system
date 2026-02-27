create database hospital1;
use hospital1;
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(50),
    gender VARCHAR(10),
    age INT,
    phone VARCHAR(15),
    address VARCHAR(100)
);
CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(50),
    specialization VARCHAR(50),
    phone VARCHAR(15),
    experience INT
);
CREATE TABLE Departments (	
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);
CREATE TABLE Admissions (
    admission_id INT PRIMARY KEY,
    patient_id INT,
    admission_date DATE,
    discharge_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);
CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_type VARCHAR(30),
    room_charge DECIMAL(10,2),
    availability VARCHAR(10)
);
CREATE TABLE Nurses (
    nurse_id INT PRIMARY KEY,
    nurse_name VARCHAR(50),
    phone VARCHAR(15),
    shift VARCHAR(20)
);
CREATE TABLE Prescriptions (
    prescription_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    prescription_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id));
CREATE TABLE Medicines (
    medicine_id INT PRIMARY KEY,
    medicine_name VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);
CREATE TABLE Prescription_Details (
    prescription_id INT,
    medicine_id INT,
    quantity INT,
    FOREIGN KEY (prescription_id) REFERENCES Prescriptions(prescription_id),
    FOREIGN KEY (medicine_id) REFERENCES Medicines(medicine_id)
);
CREATE TABLE Bills (
    bill_id INT PRIMARY KEY,
    patient_id INT,
    total_amount DECIMAL(10,2),
    bill_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    bill_id INT,
    payment_method VARCHAR(20),
    payment_date DATE,
    FOREIGN KEY (bill_id) REFERENCES Bills(bill_id)
);
CREATE TABLE Lab_Tests (
    test_id INT PRIMARY KEY,
    test_name VARCHAR(50),
    test_cost DECIMAL(10,2)
);
CREATE TABLE Test_Reports (
    report_id INT PRIMARY KEY,
    patient_id INT,
    test_id INT,
    result VARCHAR(100),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (test_id) REFERENCES Lab_Tests(test_id)
);
CREATE TABLE Staff (
    staff_id INT PRIMARY KEY,
    staff_name VARCHAR(50),
    role VARCHAR(30),
    phone VARCHAR(15)
);


INSERT INTO Patients VALUES
(1,'Ramesh','Male',45,'9876543210','Chennai'),
(2,'Sita','Female',30,'9876543211','Madurai'),
(3,'Arun','Male',25,'9876543212','Coimbatore'),
(4,'Divya','Female',40,'9876543213','Trichy');


INSERT INTO Doctors VALUES
(101,'Dr Kumar','Cardiology','9000011111',12),
(102,'Dr Meena','Neurology','9000022222',8),
(103,'Dr Ravi','Orthopedic','9000033333',10),
(104,'Dr John','Dermatology','9000044444',6),
(105,'Dr Anu','Pediatrics','9000055555',7);



INSERT INTO Departments VALUES
(1,'Cardiology','Block A'),
(2,'Neurology','Block B'),
(3,'Orthopedic','Block C'),
(4,'Pediatrics','Block D');


INSERT INTO Appointments VALUES
(1001,1,101,'2026-02-20','Confirmed'),
(1002,2,102,'2026-02-21','Pending'),
(1003,3,103,'2026-02-22','Completed'),
(1004,4,104,'2026-02-23','Confirmed'),
(1005,1,105,'2026-02-24','Pending'),
(1006,2,101,'2026-02-25','Completed');

INSERT INTO Admissions VALUES
(201,1,'2026-02-18','2026-02-22'),
(202,2,'2026-02-19','2026-02-23'),
(203,3,'2026-02-20','2026-02-24'),
(204,4,'2026-02-21','2026-02-25'),
(205,1,'2026-02-26','2026-02-28');


INSERT INTO Rooms VALUES
(1,'General',1500,'Yes'),
(2,'ICU',5000,'No'),
(3,'Private',3000,'Yes'),
(4,'Semi-Private',2200,'Yes');


INSERT INTO Nurses VALUES
(301,'Anitha','9888000011','Day'),
(302,'Priya','9888000022','Night'),
(303,'Lakshmi','9888000033','Day'),
(304,'Revathi','9888000044','Night');


INSERT INTO Prescriptions VALUES
(401,1,101,'2026-02-20'),
(402,2,102,'2026-02-21'),
(403,3,103,'2026-02-22'),
(404,4,104,'2026-02-23'),
(405,1,105,'2026-02-24');



INSERT INTO Medicines VALUES
(501,'Paracetamol',20,200),
(502,'Amoxicillin',50,150),
(503,'Vitamin C',10,300),
(504,'Ibuprofen',25,180),
(505,'Cough Syrup',60,90);

INSERT INTO Prescription_Details VALUES
(401,501,10),
(402,502,5),
(403,503,15),
(404,504,8),
(405,505,2),
(401,503,5);

INSERT INTO Bills VALUES
(601,1,7500,'2026-02-22'),
(602,2,6200,'2026-02-23'),
(603,3,4800,'2026-02-24'),
(604,4,8200,'2026-02-25'),
(605,1,3000,'2026-02-28');


INSERT INTO Payments VALUES
(701,601,'Cash','2026-02-22'),
(702,602,'Card','2026-02-23'),
(703,603,'UPI','2026-02-24'),
(704,604,'Cash','2026-02-25'),
(705,605,'UPI','2026-02-28');


INSERT INTO Lab_Tests VALUES
(801,'Blood Test',500),
(802,'X-Ray',1200),
(803,'MRI Scan',5000),
(804,'Urine Test',300);


INSERT INTO Test_Reports VALUES
(901,1,801,'Normal'),
(902,2,802,'Minor fracture'),
(903,3,803,'No abnormality'),
(904,4,804,'Normal');

INSERT INTO Staff VALUES
(1001,'Suresh','Receptionist','9000099991'),
(1002,'Mani','Accountant','9000099992'),
(1003,'Kavya','Cleaner','9000099993'),
(1004,'Ravi','Security','9000099994');

select*from patients;
select doctor_name from doctors;
select*from departments;
select*from rooms;
select nurse_name from nurses where shift="night";
select  medicine_name,stock from medicines; 
select*from lab_tests;
select *from staff;  	

select patient_name,age from patients where age>40;
select doctor_name,experience from doctors where experience>8;	
select * from Appointments where appointment_date="2026-02-22";
select medicine_name,stock from medicines where stock<100;
select bill_id,total_amount from bills where total_amount>7000;
select*from lab_tests where test_cost>1000;


select patient_name,age from patients  order by age asc;
select * from doctors order by experience desc;
select patient_id,total_amount from bills  order by total_amount desc limit 3;
select test_name,test_cost from lab_tests order by test_cost asc limit 1;



select  count(patient_id ) from patients ;
select avg(experience ) from doctors;
select sum(stock) from medicines;
select max(total_amount) from bills;
select min(test_cost) from lab_tests;
select count(appointment_id) from appointments;



select specialization,count(*) specialization from doctors
group by specialization;
select (patient_name,patient_id), sum(totaL_amount) from bills
as total_al group by patient_name,patient_id;
select (doctor_id), count(appointment_date) from appointments
group by doctor_id;	
select prescription_id, count(medicine_id) from prescription_details
group by prescription_id;
select dept_name, count(dept_id) from departments
group  by dept_name;
select a.patient_name,
 patients as a ;
 
 

















 
 