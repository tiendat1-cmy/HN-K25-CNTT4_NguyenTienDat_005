create database thi_hackathon;
use thi_hackathon;

create table Department(
	dept_id varchar(5) primary key not null,
    dept_name varchar(100) not null unique,
    location varchar(100) not null,
    manager_name varchar(50) not null
);

create table Employee (
	emp_id varchar(5) primary key not null,
    emp_name varchar(50) not null ,
    dob date not null,
    email varchar(100) not null unique,
    phone varchar(15) not null unique,
    dept_id varchar(5),
    foreign key (dept_id) references Department(dept_id)
);

create table Project (
	project_id varchar(5) primary key not null,
    project_name varchar(20) not null unique,
    start_date date not null,
    end_date date not null,
    budget decimal(10,2) not null
);

create table Assignment (
	assignment_id int primary key not null auto_increment,
    emp_id varchar(5),
    foreign key (emp_id) references Employee(emp_id),
    project_id varchar(5),
    foreign key (project_id) references Project(project_id),
    role varchar(20) not null,
    hours_worked int not null 
);


insert into Department (dept_id,dept_name,location ,manager_name) values
('D01','IT','Floor 5','Nguyen Van An'),
('D02','HR','Floor 2','Tran Thi Binh'),
('D03','Sales','Floor 1','Le Van Cuong'),
('D04','Marketing','Floor 3','Pham Thi Duong'),
('D05','Finance','Floor 4','Hoang Van Tu');

insert into Employee (emp_id ,emp_name ,dob ,email ,phone ,dept_id ) values
('E001','Nguyen Van Tuan','1990-01-01','tuan@mail.com','0901234567','D01'),
('E002','Tran Thi Lan','1995-05-05','lan@mail.com','0902345678','D02'),
('E003','Le Minh Khoi','1992-10-10','khoi@mail.com','0903456789','D01'),
('E004','Pham Hoang Nam','1998-12-12','nam@mail.com','0904567890','D03'),
('E005','Vu Minh Ha','1996-07-07','ha@mail.com','0905678901','D01');

insert into Project (project_id ,project_name ,start_date ,end_date ,budget ) values
('P001','Website Redesign','2025-01-01','2025-06-01',50000.00),
('P002','Mobile App Dev','2025-02-01','2025-08-01',80000.00),
('P003','HR System','2025-03-01','2025-09-01',30000.00),
('P004','Marketing Campaign','2025-04-01','2025-05-01',10000.00),
('P005','AI Research','2025-05-01','2025-12-31',100000.00);


insert into Assignment (assignment_id,emp_id ,project_id ,role ,hours_worked) values
(1,'E001','P001','Developer',150),
(2,'E003','P001','Tester',100),
(3,'E001','P002','Tech Lead',200),
(4,'E005','P005','Data Scientist',180),
(5,'E004','P004','Content Creator',50);

--  3 cập nhật thông tin phòng ban
update Department
set location = 'Floor 10'
where dept_id = 'D01';

-- 4 thay đổi ngân sách 
update Project 
set budget = budget * 1.1,
	end_date = date_add(end_date, interval 1 month)
where project_id = 'P005';

-- 5 xóa bản ghi trong bảng Assignment
delete from Assignment
where hours_worked = 0 or role = 'Intern';

-- 6 liệt kê danh sách sinh viên mã 'd01'
 select emp_id,emp_name,email
 from Employee
 where dept_id = 'D01';


-- 7 lấy thông tin dự án có chứa từ  'system' 
select project_name, start_date, budget
from Project
where project_name like '%System%';

-- 8 hiển thị danh sách các dự án theo budget giảm dần 
select  project_id, project_name, budget
from Project 
order by budget desc;

-- 9 lấy thông tin 3 nhân viên lớn tuổi nhất theo dob 
select * from Employee 
order by dob asc
limit 3;

-- 10 hiển thị thông tin tất cả sản phẩm bỏ qua 1 bản ghi và lấy 3 bản ghi tiếp 
select project_id, project_name
from Project
limit 3 offset 1;

-- 11 hiển thị danh sách đơn hàng 
select a.assignment_id, e.emp_name, p.project_name, a.role
from Assignment a
join Employee e on a.emp_id = e.emp_id
join Project p on a.project_id = p.project_id
where a.hours_worked > 100;

-- 12 liệt kê tất cả các phòng ban cho hệ thống 
select  d.dept_id, d.dept_name , e.emp_name
from Department d
left join Employee e on d.dept_id = e.dept_id;


-- 13 tính tổng số giờ làm việc cho từng dự án 
select p.project_name, sum(a.hours_worked) as Total_Hours
from Project p
join Assignment a on p.project_id = a.project_id
group by p.project_name;

-- 14 thống kê số lượng nhân viên của mỗi phòng ban 
select d.dept_name, count(e.emp_id) as Employee_Count
from Department d
join Employee e on d.dept_id = e.dept_id
group by d.dept_name
having count(e.emp_id) >= 2;

-- 15 lấy thông tin nhân viên đã tham gia dự án hơn 5000
select distinct e.emp_name, e.email
from Employee e
join Assignment a on e.emp_id = a.emp_id
join  Project p on a.project_id = p.project_id
where p.budget > 50000;

-- 16 hiển thị những nhân viên phòng ban 'IT' và tham gia dự án 
select e.emp_name, a.role
from Employee e
join Department d on e.dept_id = d.dept_id
join Assignment a on e.emp_id = a.emp_id
join Project p on a.project_id = p.project_id
where d.dept_name = 'IT'
and p.project_name = 'Website Redesign';


-- 17 hiển thị thông tin tổng hợp 
select e.emp_id, e.emp_name, d.dept_name, p.project_name, a.hours_worked
from Employee e
join Department d on e.dept_id = d.dept_id
join Assignment a on e.emp_id = a.emp_id
join Project p on a.project_id = p.project_id;























































