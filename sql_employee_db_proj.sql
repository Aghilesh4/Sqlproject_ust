create database projectsql;
use projectsql;

CREATE TABLE employee (
    empid INT PRIMARY KEY,
    empname VARCHAR(100),
    department VARCHAR(50),
    contactno BIGINT,
    emailid VARCHAR(100),
    empheadid INT
);

desc employee;

insert into employee values(101,'Isha','E-101',1234567890,'isha@gmail.com',105);
insert into employee values(102,'Priya','E-104',1234567890,'priya@yahoo.com',103);
insert into employee values(103,'Neha','E-101',1234567890,'neha@gmail.com',101);
insert into employee values(104,'Rahul','E-102',1234567890,'rahul@yahoo.com',105);
insert into employee values(105,'Abhishek','E-101',1234567890,'abhishek@gmail.com',102);

select * from employee;

CREATE TABLE empdept (
    deptid VARCHAR(50) PRIMARY KEY,
    deptname VARCHAR(100),
    dept_off VARCHAR(100),
    depthead INT REFERENCES employee (empid)
); 


desc empdept;

insert into empdept values('E-101','HR','Monday',105);
insert into empdept values('E-102','Development','Tuesday',101);
insert into empdept values('E-103','House keeping','Saturday',103);
insert into empdept values('E-104','Sales','Sunday',104);
insert into empdept values('E-105','Purchase','Tuesday',104);

select * from empdept;

CREATE TABLE empsalary (
    empid INT,
    FOREIGN KEY (empid)
        REFERENCES employee (empid),
    salary BIGINT,
    ispermanent VARCHAR(3)
);

desc empsalary;

insert into empsalary values(101,2000,'Yes');
insert into empsalary values(102,10000,'Yes');
insert into empsalary values(103,5000,'No');
insert into empsalary values(104,1900,'Yes');
insert into empsalary values(105,2300,'Yes');

select * from empsalary;


SELECT 
    empname
FROM
    employee
WHERE
    empid IN (SELECT 
            empheadid
        FROM
            employee
        WHERE
            empid IN (SELECT 
                    empid
                FROM
                    empsalary
                WHERE
                    ispermanent = 'Yes'));

SELECT 
    empname, emailid
FROM
    employee
WHERE
    empid IN (SELECT 
            depthead
        FROM
            empdept
        WHERE
            depthead IN (SELECT 
                    empid
                FROM
                    empsalary
                WHERE
                    ispermanent = 'No'));

SELECT 
    *
FROM
    employee
WHERE
    department IN (SELECT 
            deptid
        FROM
            empdept
        WHERE
            dept_off = 'Monday');
