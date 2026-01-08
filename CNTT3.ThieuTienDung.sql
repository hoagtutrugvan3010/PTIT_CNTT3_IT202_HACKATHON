create database hackathonctdll;
use hackathonctdll;
-- Phan I --
-- 1
create table patients(
	patient_id varchar(10) primary key,
    full_name VARCHAR(100) not null,
    dob	date not null,
    gender enum('male','female','other'),
    phone varchar(15) not null unique,
    address varchar(200) not null
);
create table doctors(
	doctor_id VARCHAR(10) primary key,
    full_name varchar(100) not null,
    specialization varchar(50) not null,
    years_of_experience int check(years_of_experience>=0),
    consultation_fee decimal(10,2) not null check(consultation_fee >=0)

);
create table appointments(
	appointment_id int  primary key,
    patient_id varchar(10),
    doctor_id VARCHAR(10),
    appointment_date timestamp not null,
    statuss enum ('scheduled','completed','cancelled'),
    foreign key (patient_id) references patients(patient_id),
    foreign key (doctor_id) references doctors(doctor_id)
);

create table payment(
	payment_id int primary key,
    appointment_id int,
    payment_method varchar(50) not null,
    payment_date timestamp default current_timestamp,
    amount decimal(10,2) not null check(amount >=0)
);
-- 2
insert into patients(patient_id,full_name,dob,gender,phone,address)
values
	('P001','Nguyen van A','1995-03-15','male','0912345678','Hanoi, Vietnam'),
    ('P002','Tran Thi Binh','1998-07-22','female','0923456789','Ho Chi Minh, Vietnam'),
    ('P003','Le Minh Chau','2000-12-05','other','0934567890','Da Nang, Vietnam'),
    ('P004','Le Minh Chau','1987-09-10','male','0945678901','Can Tho, Vietnam'),
    ('P005','NVu Thi Hoa','1992-01-28','female','0956789012','Hai Phong, Vietnam');
insert into doctors(doctor_id,full_name,specialization,years_of_experience,consultation_fee)
values
	('D001','Nguyen Van Minh','Nội',10,'500.00'),
    ('D002','Tran Thi Lan','Ngoại',15,'700.00'),
    ('D003','Le Hoang Nam','Nhi',8,'400.00'),
    ('D004','Pham Quang Huy','Tim mạch',20,'900.00'),
    ('D005','Vu Thi Mai','Da liễu',5,'350.00'),
    ('D006','Nguyen Thanh Tung','Thần kinh',12,'800.00'),
    ('D007','Do Minh Khoa','Chấn thương',7,'450.00'),
    ('D008','Bui Ngoc Anh','Sản khoa',18,'850.00');
insert into appointments(appointment_id,patient_id,doctor_id,appointment_date,statuss)
values
	(1,'P001','D001','2025-03-01 08:00:00','completed'),
    (2,'P002','D002','2025-03-01 09:30:00','completed'),
    (3,'P003','D003','2025-03-02 10:00:00','scheduled'),
    (4,'P004','D004','2025-03-02 14:00:00','completed'),
    (5,'P005','D005','2025-03-03 15:30:00','cancelled');
insert into payment(payment_id,appointment_id,payment_method,payment_date,amount)
values
	(1,1,'Cash','2025-03-01 08:45:00','500.00'),
    (2,2,'Credit Card','2025-03-01 10:00:00','700.00'),
    (3,4,'Bank Transfer','2025-03-02 15:00:00','900.00'),
    (4,7,'Credit Card','2025-03-04 11:00:00','700.00'),
    (5,9,'Cash','2025-03-05 14:00:00','850.00');
-- 3
select * from patients;
update patients
set phone = "0999888777"
where patient_id = 'P003';
select * from patients;
-- 4
select * from doctors;
update doctors
set years_of_experience = years_of_experience + 1, consultation_fee = consultation_fee * 1.2
where doctor_id = 'D001';
select * from doctors;
-- 5
set sql_safe_updates = 0;
select * from appointments;
delete from appointments
where statuss = 'cancelled' and appointment_date < '2025-03-01';
select * from appointments;
set sql_safe_updates = 1;
-- Phan II --
-- 6 
select * from doctors;
select doctor_id,full_name,specialization from doctors
where years_of_experience > 5;
-- 7
select * from patients;
select patient_id,full_name,phone from patients
where full_name like '%nguyen%'; 
-- 8
select * from appointments;
select appointment_id,appointment_date,statuss from appointments
order by appointment_date asc;
-- 9
select * from payment;
select * from payment 
where payment_method = 'Cash' 
limit 3;
-- 10 
select * from doctors;
select doctor_id, full_name from doctors  
limit 3
offset 1;
-- Phan III --
-- 11
select 
    a.appointment_id, 
    p.full_name as patient_name, 
    d.full_name as doctor_name, 
    a.statuss as status
from appointments a
join patients p on a.patient_id = p.patient_id
join doctors d on a.doctor_id = d.doctor_id
where a.statuss = 'completed';
-- 13
select 
    payment_method, 
    sum(amount) as total_revenue
from payments
group by payment_method;
    

