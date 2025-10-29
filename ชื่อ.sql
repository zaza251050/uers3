CREATE TABLE `students_green_house` (
    `id` INT AUTO_INCREMENT PRIMARY KEY COMMENT 'Primary Key (Auto-Increment)',
    `id_student` INT NOT NULL COMMENT 'เลขประจำตัว',
    `nickname` VARCHAR(100) NULL COMMENT 'ชื่อเล่น (เป็น text)',
    `title` VARCHAR(10) NOT NULL COMMENT 'คำนำหน้า (prefix)',
    `first_name` VARCHAR(100) NOT NULL COMMENT 'ชื่อ',
    `last_name` VARCHAR(100) NOT NULL COMMENT 'นามสกุล',
    `class` VARCHAR(10) NOT NULL COMMENT 'ชั้นเรียน เช่น 6/3',
    `rank` VARCHAR(20) NOT NULL DEFAULT 'user' COMMENT 'ระดับสิทธิ์ (ตั้งเป็น user)',
    UNIQUE KEY `uk_student_id` (`id_student`),
    INDEX `idx_class` (`class`),
    INDEX `idx_name` (`last_name`, `first_name`)
) COMMENT 'รายชื่อนักเรียนคณะสีเขียว กีฬาภายใน ปีการศึกษา 2568 (ปรับปรุง)';