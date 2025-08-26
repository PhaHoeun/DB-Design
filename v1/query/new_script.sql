
---create role table-----

CREATE TABLE `role` (
    `id` INT(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
    `name` VARCHAR(120) NOT NULL,
    `code` VARCHAR(120) NOT NULL
);

------user table-------
CREATE TABLE `user` (
    `id` INT(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
    `role_id` INT(11),
    `username` VARCHAR(120) UNIQUE,
    `password` VARCHAR(11),
    `is_active` TINYINT(1),
    `created_by` VARCHAR(120) DEFAULT NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT current_timestamp(),
    FOREIGN KEY (role_id) REFERENCES Role(id)
);

------category table---------
CREATE TABLE `category` (
    `id` INT(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
    `name` VARCHAR(120) NOT NULL UNIQUE,
    `desciption` TEXT DEFAULT NULL,
    `parent_id` INT(11) DEFAULT 0,
    `image` VARCHAR(255) DEFAULT NULL,
    `is_active` TINYINT(1) DEFAULT 1 ,
    `created_by` VARCHAR(120) DEFAULT NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT current_timestamp()
);

------teacher table---------
CREATE TABLE `teacher`(
    `id` INT (11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
    `first_name` VARCHAR (120) NOT NULL,
    `last_name` VARCHAR (120) NOT NULL,
    `gender` TINYINT (1) DEFAULT 1,
    `dob` DATETIME DEFAULT NULL,
    `tel` VARCHAR (18) NOT NULL UNIQUE,
    `image` VARCHAR(255) DEFAULT NULL,
    `email` VARCHAR(120) DEFAULT NULL UNIQUE,
    `current_address` TEXT DEFAULT NULL,
    `note` TEXT DEFAULT NULL,
    `is_active` TINYINT (1) DEFAULT 1,
    `created_by` VARCHAR (120) DEFAULT NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT current_timestamp()
);

------student table -------
CREATE TABLE `student` (
    `id` INT (11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
    `first_name` VARCHAR (120) NOT NULL,
    `last_name` VARCHAR (120) NOT NULL,
    `gender` TINYINT(1) DEFAULT 1, 
    `dob` DATETIME DEFAULT NULL,
    `tel` VARCHAR(18) NOT NULL UNIQUE,
    `image` VARCHAR(255) DEFAULT NULL,
    `email` VARCHAR(120) DEFAULT NULL UNIQUE,
    `current_address` TEXT DEFAULT NULL,
    `note` TEXT DEFAULT NULL,
    `is_active` TINYINT (1) DEFAULT 1,
    `created_by` VARCHAR (120) DEFAULT NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT current_timestamp()
);

-------course table----------
CREATE TABLE `course` (
    `id` INT(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
    `category_id` INT (11),
    `name` VARCHAR(120) NOT NULL UNIQUE,
    `description` TEXT DEFAULT NULL,
    `image` VARCHAR(255) DEFAULT NULL,
    `total_hour` DECIMAL (4,2) DEFAULT 0,
    `price` DECIMAL (4,2) DEFAULT 0,
    `is_active` TINYINT (1) DEFAULT 1,
    `created_by` VARCHAR (120) DEFAULT NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT current_timestamp(),
    FOREIGN KEY (category_id) REFERENCES category(id)
); ----course_Relate, course_Content, course_Content_student_Work,

-------class_room table-----------
CREATE TABLE `class_room` (
    `id` INT(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
    `teacher_id` INT(11),
    `course_id` INT(11),
    `course_generation` INT(5),
    `course_price` DECIMAL(6,2) DEFAULT 0,
    `class_discount` DECIMAL(6,2) DEFAULT 0,
    `class_discount_price` DECIMAL(6,2) DEFAULT 0,
    `class_price` DECIMAL(6,2) DEFAULT 0,
    `learning_type` VARCHAR(120) NOT NULL, 
    `class_status` VARCHAR(120) NOT NULL, 
    `class_shift` VARCHAR(120) NOT NULL, 
    `start_time` DATETIME DEFAULT NULL,
    `end_time` DATETIME DEFAULT NULL,
    `start_date` DATETIME DEFAULT NULL,
    `end_date` DATETIME DEFAULT NULL,
    `note` TEXT DEFAULT NULL,
    `is_active` TINYINT(1) DEFAULT 1,
    `created_by` VARCHAR(120) DEFAULT NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT current_timestamp(),
    FOREIGN KEY (teacher_id) REFERENCES teacher(id),
    FOREIGN KEY (course_id) REFERENCES course(id)
);

-------student register--------
CREATE TABLE `student_register` (
    `class_room_id` INT(11),
    `student_id` INT(11),
    `discount` DECIMAL(6,2) DEFAULT 0,
    `discount_price` DECIMAL(6,2) DEFAULT 0,
    `total_to_pay` DECIMAL(6,2) DEFAULT 0,
    `is_completed_paid` TINYINT(1) DEFAULT 0,
    `note` TEXT DEFAULT NULL,
    `register_at` VARCHAR(120) DEFAULT NULL,
    `created_by` VARCHAR(120) DEFAULT NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT current_timestamp(),
    PRIMARY KEY (class_room_id,student_id),
    FOREIGN KEY (class_room_id) REFERENCES class_room(id),
    FOREIGN KEY (student_id) REFERENCES student(id)
);

------student payment----------
CREATE TABLE `student_payment` (
    `id` INT(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
    `class_room_id` INT(11),
    `student_id` INT(11),
    `Payment` DECIMAL(6,2) DEFAULT 0,
    `payment_method` VARCHAR(120) NOT NULL,
    `payment_date` DATETIME NOT NULL,
    `note` TEXT DEFAULT NULL,
    `image_ref` VARCHAR(255) DEFAULT NULL,
    `created_by` VARCHAR(120) DEFAULT NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT current_timestamp(),
    FOREIGN KEY (class_room_id) REFERENCES class_room(id),
    FOREIGN KEY (student_id) REFERENCES student(id)
);

------udpate table
ALTER TABLE user 
ADD UNIQUE (username) NOT NULL;