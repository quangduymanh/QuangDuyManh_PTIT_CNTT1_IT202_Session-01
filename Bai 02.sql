DROP DATABASE k24_cntt1;
CREATE DATABASE k24_cntt1;
USE k24_cntt1;
CREATE TABLE student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100)
);

CREATE TABLE subject (
    subject_id INT AUTO_INCREMENT PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    credit_hours INT
);

CREATE TABLE learning_goal (
    goal_id INT AUTO_INCREMENT PRIMARY KEY,
    goal_content VARCHAR(255) NOT NULL,
    subject_id INT NOT NULL,
    FOREIGN KEY (subject_id) REFERENCES subject(subject_id)
);

CREATE TABLE enrollment (
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    semester INT,
    PRIMARY KEY (student_id, subject_id),
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (subject_id) REFERENCES subject(subject_id)
);
