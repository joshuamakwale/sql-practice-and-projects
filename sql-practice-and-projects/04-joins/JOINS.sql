show databases;

use greenfield_db;
show tables;

describe course;
describe lecturer;
describe department;

describe enrolment;

SELECT 
    s.firstname AS first_name,
    s.lastname AS last_name,
    e.mark AS course_marks
FROM
    enrolment e
        RIGHT JOIN
    student s ON e.studentid = s.studentid;

SELECT 
    e.enrolmentid AS enrolID,
    s.firstname AS st_fname,
    s.lastname AS st_lname,
    e.semester,
    e.academicyear AS ac_year,
    c.coursename
FROM
    enrolment e
        INNER JOIN
    student s ON e.studentid = s.studentid
        INNER JOIN
    course c ON e.courseid = c.courseid
ORDER BY enrolid ASC;


select * from enrolment;

SELECT 
    l.firstname AS first_name,
    l.lastname AS last_name,
    d.departmentname AS department
FROM
    lecturer l
        INNER JOIN
    department d ON l.departmentid = d.departmentid;