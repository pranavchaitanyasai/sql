use nc;
CREATE TABLE students
(
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    course VARCHAR(50),
    marks INT
);
CREATE TABLE student_log
(
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    action_type VARCHAR(20),
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DELIMITER //

CREATE TRIGGER student_insert
AFTER INSERT
ON students
FOR EACH ROW
BEGIN
    INSERT INTO student_log(student_id, action_type)
    VALUES(NEW.student_id,'INSERT');
END //

DELIMITER ;
INSERT INTO students
VALUES(1,'Sai','CSE',85);
SELECT * FROM student_log;
DELIMITER //

CREATE TRIGGER student_update
AFTER UPDATE
ON students
FOR EACH ROW
BEGIN
    INSERT INTO student_log(student_id, action_type)
    VALUES(NEW.student_id,'UPDATE');
END //

DELIMITER ;
UPDATE students
SET marks=90
WHERE student_id=1;
SELECT * FROM student_log;
DELIMITER //

CREATE TRIGGER student_delete
AFTER DELETE
ON students
FOR EACH ROW
BEGIN
    INSERT INTO student_log(student_id, action_type)
    VALUES(OLD.student_id,'DELETE');
END //

DELIMITER ;
DELETE FROM students
WHERE student_id=1;
SELECT * FROM student_log;
DELIMITER //

CREATE TRIGGER check_marks
BEFORE INSERT
ON students
FOR EACH ROW
BEGIN
    IF NEW.marks < 0 THEN
        SET NEW.marks = 0;
    END IF;
END //

DELIMITER ;
INSERT INTO students
VALUES(2,'Ravi','ECE',-50);
SELECT * FROM students;