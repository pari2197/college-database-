DROP DATABASE IF EXISTS college_db;
CREATE DATABASE college_db;
USE college_db;
CREATE TABLE Department (
    department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;
CREATE TABLE Student (
    student_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    department_id INT UNSIGNED NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    dob DATE NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    CONSTRAINT fk_student_department
        FOREIGN KEY (department_id) REFERENCES Department(department_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE TABLE Faculty (
    faculty_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    department_id INT UNSIGNED NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(15) UNIQUE,
    designation VARCHAR(60),
    CONSTRAINT fk_faculty_department
        FOREIGN KEY (department_id) REFERENCES Department(department_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE TABLE Course (
    course_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    department_id INT UNSIGNED NOT NULL,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    course_name VARCHAR(120) NOT NULL,
    credits TINYINT UNSIGNED NOT NULL,
    CONSTRAINT chk_course_credits CHECK (credits > 0),
    CONSTRAINT fk_course_department
        FOREIGN KEY (department_id) REFERENCES Department(department_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE TABLE Classroom (
    classroom_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    building VARCHAR(80) NOT NULL,
    room_no VARCHAR(20) NOT NULL,
    capacity SMALLINT UNSIGNED NOT NULL,
    CONSTRAINT uq_classroom_location UNIQUE (building, room_no),
    CONSTRAINT chk_classroom_capacity CHECK (capacity > 0)
) ENGINE=InnoDB;
CREATE TABLE Section (
    section_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    course_id INT UNSIGNED NOT NULL,
    faculty_id INT UNSIGNED NOT NULL,
    classroom_id INT UNSIGNED NOT NULL,
    term VARCHAR(20) NOT NULL,
    academic_year VARCHAR(9) NOT NULL,
    schedule VARCHAR(100),
    CONSTRAINT fk_section_course FOREIGN KEY (course_id)
        REFERENCES Course(course_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_section_faculty FOREIGN KEY (faculty_id)
        REFERENCES Faculty(faculty_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_section_classroom FOREIGN KEY (classroom_id)
        REFERENCES Classroom(classroom_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE TABLE Enrollment (
    enrollment_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    student_id INT UNSIGNED NOT NULL,
    course_id INT UNSIGNED NOT NULL,
    term VARCHAR(20) NOT NULL,
    academic_year VARCHAR(9) NOT NULL,
    grade VARCHAR(2) NULL,
    CONSTRAINT uq_student_course_term
        UNIQUE (student_id, course_id, term, academic_year),
    CONSTRAINT fk_enrollment_student FOREIGN KEY (student_id)
        REFERENCES Student(student_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_enrollment_course FOREIGN KEY (course_id)
        REFERENCES Course(course_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
INSERT INTO Department (department_id, department_name) VALUES
(1, 'Computer Science & Engineering'),
(2, 'Electronics & Communication'),
(3, 'Mechanical Engineering');

INSERT INTO Student
(student_id, department_id, full_name, dob, email, phone, address) VALUES
(1, 1, 'Aarav Sharma', '2005-03-14', 'aarav@example.edu', '9876500101', 'Rajpura'),
(2, 1, 'Pari Verma', '2005-07-21', 'pari@example.edu', '9876500102', 'Patiala'),
(3, 2, 'Rohan Kumar', '2004-11-02', 'rohan@example.edu', '9876500103', 'Chandigarh'),
(4, 1, 'Simran Kaur', '2005-09-18', 'simran@example.edu', '9876500104', 'Mohali');
INSERT INTO Faculty
(faculty_id, department_id, full_name, email, phone, designation) VALUES
(1, 1, 'Dr. Neha Mehta', 'neha.mehta@example.edu', '9876500201', 'Assistant Professor'),
(2, 2, 'Dr. Aman Gill', 'aman.gill@example.edu', '9876500202', 'Associate Professor');
INSERT INTO Course
(course_id, department_id, course_code, course_name, credits) VALUES
(1, 1, 'CSE201', 'Database Management Systems', 4),
(2, 1, 'CSE202', 'Object Oriented Programming', 3),
(3, 3, 'MEC201', 'Engineering Mechanics', 3),
(4, 2, 'ECE201', 'Basic Electrical Engineering', 4);
INSERT INTO Classroom (classroom_id, building, room_no, capacity) VALUES
(1, 'Block A', '101', 60),
(2, 'Block A', '102', 50),
(3, 'Block B', '201', 45);
INSERT INTO Section
(section_id, course_id, faculty_id, classroom_id, term, academic_year, schedule) VALUES
(1, 1, 1, 1, 'Odd', '2026-2027', 'Mon 10:00-11:00'),
(2, 2, 1, 2, 'Odd', '2026-2027', 'Tue 11:00-12:00'),
(3, 3, 2, 3, 'Odd', '2026-2027', 'Wed 09:00-10:00'),
(4, 4, 2, 1, 'Odd', '2026-2027', 'Thu 10:00-11:00');
INSERT INTO Enrollment
(enrollment_id, student_id, course_id, term, academic_year, grade) VALUES
(1, 1, 1, 'Odd', '2026-2027', 'A'),
(2, 1, 2, 'Odd', '2026-2027', 'B'),
(3, 2, 1, 'Odd', '2026-2027', 'A'),
(4, 2, 2, 'Odd', '2026-2027', 'A'),
(5, 3, 3, 'Odd', '2026-2027', 'B'),
(6, 4, 4, 'Odd', '2026-2027', 'A');
SHOW TABLES;
SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Faculty;
SELECT * FROM Course;
SELECT * FROM Classroom;
SELECT * FROM Section;
SELECT * FROM Enrollment;
SELECT e.enrollment_id, s.full_name AS student_name,
       c.course_code, c.course_name, e.term, e.academic_year, e.grade
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Course c ON e.course_id = c.course_id
ORDER BY e.enrollment_id;
SELECT sec.section_id, c.course_name, f.full_name AS faculty_name,
       cl.building, cl.room_no, sec.term, sec.academic_year, sec.schedule
FROM Section sec
JOIN Course c ON sec.course_id = c.course_id
JOIN Faculty f ON sec.faculty_id = f.faculty_id
JOIN Classroom cl ON sec.classroom_id = cl.classroom_id
ORDER BY sec.section_id;

-- ============================================================
-- PHASE 4
-- ============================================================
USE college_db;
CREATE TABLE Student_GPA_Report (
    report_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    student_id INT UNSIGNED NOT NULL,
    student_name VARCHAR(100) NOT NULL,
    graded_courses INT NOT NULL,
    gpa DECIMAL(4,2) NULL,
    result_status VARCHAR(30) NOT NULL,
    generated_on DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_gpareport_student FOREIGN KEY (student_id)
        REFERENCES Student(student_id) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;
CREATE TABLE Section_Utilization (
    util_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    section_id INT UNSIGNED NOT NULL,
    course_name VARCHAR(120) NOT NULL,
    building VARCHAR(80) NOT NULL,
    room_no VARCHAR(20) NOT NULL,
    capacity INT NOT NULL,
    enrolled_students INT NOT NULL,
    seats_left INT NOT NULL,
    utilization_status VARCHAR(30) NOT NULL,
    generated_on DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_util_section FOREIGN KEY (section_id)
        REFERENCES Section(section_id) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;
CREATE TABLE Grade_Audit (
    audit_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    enrollment_id INT UNSIGNED NOT NULL,
    student_id INT UNSIGNED NOT NULL,
    course_id INT UNSIGNED NOT NULL,
    old_grade VARCHAR(2) NULL,
    new_grade VARCHAR(2) NULL,
    changed_by VARCHAR(100) NOT NULL,
    changed_on DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
-- ============================================================
-- PHASE 4
-- BLOCK 5: FUNCTION 1 - GRADE TO POINT CONVERSION
-- ============================================================

DELIMITER $$
CREATE FUNCTION fn_grade_points(p_grade VARCHAR(2))
RETURNS DECIMAL(4,1)
DETERMINISTIC
BEGIN
    DECLARE v_points DECIMAL(4,1);

    IF p_grade IS NULL THEN
        RETURN NULL;
    END IF;

    CASE UPPER(TRIM(p_grade))
        WHEN 'A+' THEN SET v_points = 10.0;
        WHEN 'A'  THEN SET v_points = 9.0;
        WHEN 'B+' THEN SET v_points = 8.0;
        WHEN 'B'  THEN SET v_points = 7.0;
        WHEN 'C'  THEN SET v_points = 6.0;
        WHEN 'D'  THEN SET v_points = 5.0;
        WHEN 'F'  THEN SET v_points = 0.0;
        ELSE
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid grade. Allowed grades: A+, A, B+, B, C, D, F.';
    END CASE;

    RETURN v_points;
END$$
DELIMITER ;
-- ============================================================
-- PHASE 4
-- BLOCK 6: FUNCTION 2 - CREDIT-WEIGHTED STUDENT GPA
-- ============================================================

DELIMITER $$
CREATE FUNCTION fn_student_gpa(p_student_id INT UNSIGNED)
RETURNS DECIMAL(4,2)
READS SQL DATA
BEGIN
    DECLARE v_exists INT DEFAULT 0;
    DECLARE v_gpa DECIMAL(4,2);

    SELECT COUNT(*) INTO v_exists
    FROM Student
    WHERE student_id = p_student_id;

    IF v_exists = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Student does not exist.';
    END IF;

    SELECT ROUND(
        SUM(fn_grade_points(e.grade) * c.credits) / SUM(c.credits), 2
    )
    INTO v_gpa
    FROM Enrollment e
    JOIN Course c ON e.course_id = c.course_id
    WHERE e.student_id = p_student_id
      AND e.grade IS NOT NULL;

    RETURN v_gpa;
END$$
DELIMITER ;
-- Quick function checks
SELECT fn_grade_points('A+') AS a_plus,
       fn_grade_points('b') AS b_lowercase,
       fn_grade_points(NULL) AS no_grade;

SELECT student_id, full_name, fn_student_gpa(student_id) AS gpa
FROM Student
ORDER BY student_id;
-- ============================================================
-- PHASE 4
-- BLOCK 7: CURSOR PROCEDURE 1 - STUDENT GPA REPORT
-- ============================================================

DELIMITER $$
CREATE PROCEDURE sp_generate_student_gpa_report()
BEGIN
    DECLARE v_student_id INT UNSIGNED;
    DECLARE v_name VARCHAR(100);
    DECLARE v_gpa DECIMAL(4,2);
    DECLARE v_graded INT DEFAULT 0;
    DECLARE v_status VARCHAR(30);
    DECLARE v_count INT DEFAULT 0;
    DECLARE v_done TINYINT DEFAULT 0;
    DECLARE v_msg TEXT;

    DECLARE cur_students CURSOR FOR
        SELECT student_id, full_name
        FROM Student
        ORDER BY student_id;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_msg = MESSAGE_TEXT;
        ROLLBACK;
        SELECT CONCAT('ERROR: report not generated - ', v_msg) AS message;
    END;

    START TRANSACTION;
    DELETE FROM Student_GPA_Report;

    OPEN cur_students;

    read_loop: LOOP
        FETCH cur_students INTO v_student_id, v_name;

        IF v_done = 1 THEN
            LEAVE read_loop;
        END IF;

        SET v_gpa = fn_student_gpa(v_student_id);

        SELECT COUNT(*) INTO v_graded
        FROM Enrollment
        WHERE student_id = v_student_id
          AND grade IS NOT NULL;

        IF v_gpa IS NULL THEN
            SET v_status = 'NO GRADES YET';
        ELSEIF v_gpa >= 8 THEN
            SET v_status = 'EXCELLENT';
        ELSEIF v_gpa >= 6 THEN
            SET v_status = 'SATISFACTORY';
        ELSE
            SET v_status = 'NEEDS IMPROVEMENT';
        END IF;

        INSERT INTO Student_GPA_Report
        (student_id, student_name, graded_courses, gpa, result_status)
        VALUES (v_student_id, v_name, v_graded, v_gpa, v_status);

        SET v_count = v_count + 1;
    END LOOP read_loop;

    CLOSE cur_students;
    COMMIT;

    SELECT CONCAT(v_count, ' student record(s) processed.') AS message;
END$$
DELIMITER ;
-- ============================================================
-- PHASE 4
-- BLOCK 8: CURSOR PROCEDURE 2 - SECTION UTILIZATION REPORT
-- RUN THIS WHOLE BLOCK.
-- ============================================================

DELIMITER $$
CREATE PROCEDURE sp_generate_section_utilization()
BEGIN
    DECLARE v_section_id INT UNSIGNED;
    DECLARE v_course_id INT UNSIGNED;
    DECLARE v_course_name VARCHAR(120);
    DECLARE v_building VARCHAR(80);
    DECLARE v_room_no VARCHAR(20);
    DECLARE v_capacity INT;
    DECLARE v_term VARCHAR(20);
    DECLARE v_year VARCHAR(9);
    DECLARE v_enrolled INT DEFAULT 0;
    DECLARE v_seats_left INT;
    DECLARE v_status VARCHAR(30);
    DECLARE v_count INT DEFAULT 0;
    DECLARE v_done TINYINT DEFAULT 0;
    DECLARE v_msg TEXT;

    DECLARE cur_sections CURSOR FOR
        SELECT sec.section_id, sec.course_id, c.course_name,
               cl.building, cl.room_no, cl.capacity,
               sec.term, sec.academic_year
        FROM Section sec
        JOIN Course c ON sec.course_id = c.course_id
        JOIN Classroom cl ON sec.classroom_id = cl.classroom_id
        ORDER BY sec.section_id;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_msg = MESSAGE_TEXT;
        ROLLBACK;
        SELECT CONCAT('ERROR: report not generated - ', v_msg) AS message;
    END;

    START TRANSACTION;
    DELETE FROM Section_Utilization;

    OPEN cur_sections;

    read_loop: LOOP
        FETCH cur_sections INTO v_section_id, v_course_id, v_course_name,
            v_building, v_room_no, v_capacity, v_term, v_year;

        IF v_done = 1 THEN
            LEAVE read_loop;
        END IF;

        SELECT COUNT(*) INTO v_enrolled
        FROM Enrollment
        WHERE course_id = v_course_id
          AND term = v_term
          AND academic_year = v_year;

        SET v_seats_left = v_capacity - v_enrolled;

        IF v_enrolled > v_capacity THEN
            SET v_status = 'OVER CAPACITY';
        ELSEIF (v_enrolled * 100 / v_capacity) >= 90 THEN
            SET v_status = 'NEARLY FULL';
        ELSE
            SET v_status = 'SEATS AVAILABLE';
        END IF;

        INSERT INTO Section_Utilization
        (section_id, course_name, building, room_no, capacity,
         enrolled_students, seats_left, utilization_status)
        VALUES
        (v_section_id, v_course_name, v_building, v_room_no, v_capacity,
         v_enrolled, v_seats_left, v_status);

        SET v_count = v_count + 1;
    END LOOP read_loop;

    CLOSE cur_sections;
    COMMIT;

    SELECT CONCAT(v_count, ' section(s) analysed.') AS message;
END$$
DELIMITER ;
-- ============================================================
-- PHASE 4
-- BLOCK 9: STORED PROCEDURE 3 - VALIDATED STUDENT ENROLLMENT
-- ============================================================

DELIMITER $$
CREATE PROCEDURE sp_enroll_student(
    IN p_student_id INT UNSIGNED,
    IN p_course_id INT UNSIGNED,
    IN p_term VARCHAR(20),
    IN p_academic_year VARCHAR(9),
    OUT p_status VARCHAR(200)
)
BEGIN
    DECLARE v_count INT DEFAULT 0;
    DECLARE v_msg TEXT;

    DECLARE EXIT HANDLER FOR 1062
    BEGIN
        ROLLBACK;
        SET p_status = 'FAILED: Duplicate enrollment rejected by UNIQUE constraint.';
    END;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_msg = MESSAGE_TEXT;
        ROLLBACK;
        SET p_status = CONCAT('FAILED: ', v_msg);
    END;

    SELECT COUNT(*) INTO v_count
    FROM Student
    WHERE student_id = p_student_id;

    IF v_count = 0 THEN
        SET p_status = 'FAILED: Student ID does not exist.';
    ELSE
        SELECT COUNT(*) INTO v_count
        FROM Course
        WHERE course_id = p_course_id;

        IF v_count = 0 THEN
            SET p_status = 'FAILED: Course ID does not exist.';
        ELSE
            SELECT COUNT(*) INTO v_count
            FROM Enrollment
            WHERE student_id = p_student_id
              AND course_id = p_course_id
              AND term = p_term
              AND academic_year = p_academic_year;

            IF v_count > 0 THEN
                SET p_status = 'FAILED: Student is already enrolled in this course for the given term and year.';
            ELSE
                START TRANSACTION;
                INSERT INTO Enrollment
                    (student_id, course_id, term, academic_year, grade)
                VALUES
                    (p_student_id, p_course_id, p_term, p_academic_year, NULL);
                COMMIT;
                SET p_status = CONCAT('SUCCESS: Enrollment created with ID ', LAST_INSERT_ID());
            END IF;
        END IF;
    END IF;
END$$
DELIMITER ;
-- ============================================================
-- PHASE 4
-- BLOCK 10: STORED PROCEDURE 4 - GRADE ENTRY
-- ============================================================

DELIMITER $$
CREATE PROCEDURE sp_assign_grade(
    IN p_student_id INT UNSIGNED,
    IN p_course_id INT UNSIGNED,
    IN p_term VARCHAR(20),
    IN p_academic_year VARCHAR(9),
    IN p_grade VARCHAR(2),
    OUT p_message VARCHAR(200)
)
BEGIN
    DECLARE v_exists INT DEFAULT 0;
    DECLARE v_grade VARCHAR(2);
    DECLARE v_msg TEXT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_msg = MESSAGE_TEXT;
        ROLLBACK;
        SET p_message = CONCAT('FAILED: ', v_msg);
    END;

    SET v_grade = UPPER(TRIM(p_grade));

    IF v_grade IS NULL OR v_grade NOT IN ('A+','A','B+','B','C','D','F') THEN
        SET p_message = 'FAILED: Invalid grade. Allowed grades: A+, A, B+, B, C, D, F.';
    ELSE
        SELECT COUNT(*) INTO v_exists
        FROM Enrollment
        WHERE student_id = p_student_id
          AND course_id = p_course_id
          AND term = p_term
          AND academic_year = p_academic_year;

        IF v_exists = 0 THEN
            SET p_message = 'FAILED: No matching enrollment found.';
        ELSE
            START TRANSACTION;
            UPDATE Enrollment
            SET grade = v_grade
            WHERE student_id = p_student_id
              AND course_id = p_course_id
              AND term = p_term
              AND academic_year = p_academic_year;
            COMMIT;
            SET p_message = CONCAT('SUCCESS: Grade ', v_grade, ' assigned.');
        END IF;
    END IF;
END$$
DELIMITER ;
-- ============================================================
-- PHASE 4
-- BLOCK 11: TRIGGER 7 - VALIDATE NEW ENROLLMENT ROWS
-- ============================================================

DELIMITER $$
CREATE TRIGGER trg_enrollment_before_insert
BEFORE INSERT ON Enrollment
FOR EACH ROW
BEGIN
    SET NEW.term = TRIM(NEW.term);
    SET NEW.academic_year = TRIM(NEW.academic_year);

    IF NEW.term = '' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Term cannot be empty.';
    END IF;

    IF NEW.academic_year NOT REGEXP '^[0-9]{4}-[0-9]{4}$'
       OR CAST(SUBSTRING(NEW.academic_year, 6, 4) AS UNSIGNED)
          <> CAST(SUBSTRING(NEW.academic_year, 1, 4) AS UNSIGNED) + 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Academic year must be in YYYY-YYYY format with consecutive years.';
    END IF;

    IF NEW.grade IS NOT NULL THEN
        SET NEW.grade = UPPER(TRIM(NEW.grade));
        IF NEW.grade NOT IN ('A+','A','B+','B','C','D','F') THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid grade. Allowed grades: A+, A, B+, B, C, D, F.';
        END IF;
    END IF;
END$$
DELIMITER ;
-- ============================================================
-- PHASE 4
-- BLOCK 12: TRIGGER 8 - AUDIT GRADE CHANGES
-- ============================================================

DELIMITER $$
CREATE TRIGGER trg_enrollment_after_update
AFTER UPDATE ON Enrollment
FOR EACH ROW
BEGIN
    IF OLD.student_id <> NEW.student_id OR OLD.course_id <> NEW.course_id THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Student and course of an enrollment cannot be changed.';
    END IF;

    IF NEW.grade IS NOT NULL
       AND NEW.grade NOT IN ('A+','A','B+','B','C','D','F') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid grade. Allowed grades: A+, A, B+, B, C, D, F.';
    END IF;

    IF NOT (OLD.grade <=> NEW.grade) THEN
        INSERT INTO Grade_Audit
        (enrollment_id, student_id, course_id, old_grade, new_grade, changed_by)
        VALUES
        (NEW.enrollment_id, NEW.student_id, NEW.course_id,
         OLD.grade, NEW.grade, CURRENT_USER());
    END IF;
END$$
DELIMITER ;
-- ============================================================
-- PHASE 4
-- BLOCK 13: RUN CURSOR DEMONSTRATIONS (RUN AFTER BLOCKS 4-12)
-- ============================================================

CALL sp_generate_student_gpa_report();

SELECT student_id, student_name, graded_courses, gpa, result_status
FROM Student_GPA_Report
ORDER BY student_id;

CALL sp_generate_section_utilization();

SELECT section_id, course_name, building, room_no,
       enrolled_students AS enrolled, seats_left, utilization_status AS status
FROM Section_Utilization
ORDER BY section_id;
-- ============================================================
-- PHASE 4
-- BLOCK 14: RUN PROCEDURE DEMONSTRATIONS
-- ============================================================

SET @sid = (SELECT student_id FROM Student WHERE full_name = 'Simran Kaur');
SET @cid = (SELECT course_id FROM Course WHERE course_name = 'Database Management Systems');
CALL sp_enroll_student(@sid, @cid, 'Odd', '2026-2027', @status);
SELECT @status AS status;
CALL sp_enroll_student(@sid, @cid, 'Odd', '2026-2027', @status);
SELECT @status AS status;
CALL sp_enroll_student(999, @cid, 'Odd', '2026-2027', @status);
SELECT @status AS status;
CALL sp_assign_grade(@sid, @cid, 'Odd', '2026-2027', 'a', @msg);
SELECT @msg AS message;
CALL sp_assign_grade(@sid, @cid, 'Odd', '2026-2027', 'Z', @msg);
SELECT @msg AS message;
SET @rid = (SELECT student_id FROM Student WHERE full_name = 'Rohan Kumar');
CALL sp_assign_grade(@rid, @cid, 'Odd', '2026-2027', 'B', @msg);
-- ============================================================
-- PHASE 4
-- BLOCK 15: RUN TRIGGER DEMONSTRATIONS
-- Trigger 7: invalid rows are expected to show errors.
-- ============================================================
INSERT INTO Enrollment (student_id, course_id, term, academic_year, grade)
VALUES (@rid, @cid, ' Odd ', '2026-2027', 'b+');
SELECT enrollment_id, student_id, course_id,
       CONCAT('[', term, ']') AS cleaned_term, academic_year, grade
FROM Enrollment
WHERE student_id = @rid
ORDER BY enrollment_id;
-- Trigger 8: change Simran's DBMS grade; audit row is added automatically.
SET @eid = (
    SELECT enrollment_id FROM Enrollment
    WHERE student_id = @sid AND course_id = @cid
      AND term = 'Odd' AND academic_year = '2026-2027'
);
UPDATE Enrollment
SET grade = 'A+'
WHERE enrollment_id = @eid;
SELECT audit_id, enrollment_id, student_id, course_id,
       old_grade, new_grade, changed_by, changed_on
FROM Grade_Audit
ORDER BY audit_id;
-- ============================================================
-- BLOCK 16: FINAL PROJECT VERIFICATION (RUN LAST)
-- ============================================================

SHOW TABLES;
SELECT * FROM Student_GPA_Report ORDER BY student_id;
SELECT * FROM Section_Utilization ORDER BY section_id;
SELECT * FROM Grade_Audit ORDER BY audit_id;

SELECT s.full_name, c.course_name, e.term, e.academic_year, e.grade,
       fn_grade_points(e.grade) AS grade_points
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Course c ON e.course_id = c.course_id
ORDER BY e.enrollment_id;
SELECT student_id, full_name, fn_student_gpa(student_id) AS final_gpa
FROM Student
ORDER BY student_id;
-- END OF COMPLETE PHASE 3 + PHASE 4 PROJECT