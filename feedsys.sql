USE feedback_system;

INSERT INTO notifications
(user_id, title, message)
VALUES
(3, 'Feedback Submitted', 'Your feedback has been submitted successfully.');



USE feedback_system;

INSERT INTO attendance
(student_id, subject_name, total_classes, attended_classes, percentage)
VALUES
(1, 'Python', 40, 38, 95.00),
(1, 'DBMS', 40, 36, 90.00);

USE feedback_system;
INSERT INTO marks
(student_id, subject_name, marks_obtained, total_marks, exam_type)
VALUES
(1, 'Python', 85, 100, 'Semester'),
(1, 'DBMS', 90, 100, 'Semester');


USE feedback_system;
SELECT u.user_id, u.full_name, u.email, u.role, s.roll_no
FROM users u
JOIN students s ON u.user_id = s.user_id;

USE feedback_system;
INSERT INTO notifications
(user_id, title, message)
VALUES
(4, 'Feedback Submitted', 'Your feedback has been submitted successfully.');

USE feedback_system;
SELECT * FROM notifications;

USE feedback_system;
SELECT u.user_id, u.full_name, u.email, u.role,
       s.student_id, s.roll_no
FROM users u
JOIN students s ON u.user_id = s.user_id
WHERE u.email = 'amisha@college.com';

USE feedback_system;
SELECT * FROM feedback_participation;

USE feedback_system;

INSERT INTO feedback_cycles
(title, department_id, semester, academic_year, start_date, end_date, status, created_by)
VALUES
('Semester Feedback 2025', 1, 3, '2025-26', '2025-11-21', '2025-12-21', 'closed', 1);

USE feedback_system;

SELECT * FROM feedback_cycles;


USE feedback_system;

INSERT INTO feedback_cycles
(title, department_id, semester, academic_year, start_date, end_date, status, created_by)
VALUES
('Semester Feedback 2025', 1, 3, '2025-26', '2025-11-21', '2025-12-21', 'closed', 1);



CREATE TABLE IF NOT EXISTS issues (
    issue_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    department_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    priority VARCHAR(20) DEFAULT 'Medium',
    status VARCHAR(30) DEFAULT 'Submitted',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

