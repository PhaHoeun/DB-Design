--- Teacher ---
INSERT INTO `teacher` (`id`, `first_name`, `last_name`, `gender`, `dob`, `tel`, `image`, `email`, `current_address`, `note`, `is_active`, `created_by`, `created_at`) VALUES
(1, 'John', 'Doe', 1, '1980-01-01 08:00:00', '1234567890', NULL, 'john.doe@example.com', '123 Main St, City', 'Math specialist', 1, 'admin', '2025-08-26 09:00:00'),
(2, 'Jane', 'Smith', 2, '1985-05-15 09:30:00', '0987654321', NULL, 'jane.smith@example.com', '456 Elm St, City', 'Physics expert', 1, 'admin', '2025-08-26 09:05:00'),
(3, 'Alice', 'Brown', 2, '1990-03-22 10:15:00', '1122334455', NULL, 'alice.brown@example.com', '789 Oak St, City', 'Chemistry teacher', 1, 'admin', '2025-08-26 09:10:00'),
(4, 'Bob', 'Johnson', 1, '1975-12-10 11:00:00', '2233445566', NULL, 'bob.johnson@example.com', '321 Pine St, City', 'Biology instructor', 1, 'admin', '2025-08-26 09:15:00'),
(5, 'Emily', 'Davis', 2, '1988-07-07 12:45:00', '3344556677', NULL, 'emily.davis@example.com', '654 Maple St, City', 'English teacher', 1, 'admin', '2025-08-26 09:20:00');

--- Student ---
INSERT INTO `student` (`id`, `first_name`, `last_name`, `gender`, `dob`, `tel`, `image`, `email`, `current_address`, `note`, `is_active`, `created_by`, `created_at`) VALUES
(1, 'Michael', 'Lee', 1, '2002-04-10 08:30:00', NULL, 'michael.lee@example.com', '101 River Rd, City', 'Top math student', 1, 'admin', '2025-08-26 09:30:00'),
(2, 'Sara', 'Kim', 2, '2001-11-22 09:00:00', NULL, 'sara.kim@example.com', '202 Lake St, City', 'Science club president', 1, 'admin', '2025-08-26 09:32:00'),
(3, 'David', 'Nguyen', 1, '2003-02-15 10:15:00', NULL, 'david.nguyen@example.com', '303 Forest Ave, City', 'Chess champion', 1, 'admin', '2025-08-26 09:34:00'),
(4, 'Linda', 'Tran', 2, '2002-07-05 11:45:00', NULL, 'linda.tran@example.com', '404 Hill Rd, City', 'Debate team member', 1, 'admin', '2025-08-26 09:36:00'),
(5, 'James', 'Wong', 1, '2001-09-18 12:20:00', NULL, 'james.wong@example.com', '505 Park Blvd, City', 'Football team captain', 1, 'admin', '2025-08-26 09:38:00');

--- Category ---
INSERT INTO `category` (`id`, `name`, `desciption`, `parent_id`, `image`, `is_active`, `created_by`, `created_at`) VALUES
(1, 'Science', 'All science related courses', 0, NULL, 1, 'admin', '2025-08-26 09:00:00'),
(2, 'Mathematics', 'Mathematics and statistics', 0, NULL, 1, 'admin', '2025-08-26 09:05:00'),
(3, 'Physics', 'Physics courses', 1, NULL, 1, 'admin', '2025-08-26 09:10:00'),
(4, 'Chemistry', 'Chemistry courses', 1, NULL, 1, 'admin', '2025-08-26 09:15:00'),
(5, 'English', 'English language and literature', 0, NULL, 1, 'admin', '2025-08-26 09:20:00');

--- Course ---
INSERT INTO `course` (`id`, `category_id`, `name`, `description`, `image`, `total_our`, `price`, `is_active`, `created_by`, `created_at`) VALUES
(1, 1, 'General Science', 'Introduction to science concepts', NULL, 40.00, 120.00, 1, 'admin', '2025-08-26 10:00:00'),
(2, 2, 'Algebra I', 'Basic algebra and equations', NULL, 30.00, 100.00, 1, 'admin', '2025-08-26 10:05:00'),
(3, 3, 'Physics Fundamentals', 'Mechanics, motion, and energy', NULL, 35.00, 150.00, 1, 'admin', '2025-08-26 10:10:00'),
(4, 4, 'Organic Chemistry', 'Organic compounds and reactions', NULL, 32.00, 140.00, 1, 'admin', '2025-08-26 10:15:00'),
(5, 5, 'English Literature', 'Classic and modern literature', NULL, 28.00, 110.00, 1, 'admin', '2025-08-26 10:20:00');

--- Role ---
INSERT INTO `role` (`id`, `name`, `code`) VALUES
(1, 'Admin', 'ADMIN'),
(2, 'Teacher', 'TEACHER'),
(3, 'Student', 'STUDENT'),
(4, 'Staff', 'STAFF'),
(5, 'Guest', 'GUEST');

--- User ---
INSERT INTO `user` (`id`, `role_id`, `username`, `password`, `is_active`, `created_by`, `created_at`) VALUES
(1, 1, 'admin', 'Hello@123', 1, 'Admin', '2025-08-26 10:30:00'),
(2, 2, 'jdoe', 'Hello@123', 1, 'Admin', '2025-08-26 10:32:00'),
(3, 3, 'mlee', 'Hello@123', 1, 'Admin', '2025-08-26 10:34:00'),
(4, 4, 'staff1', 'Hello@123', 1, 'Admin', '2025-08-26 10:36:00'),
(5, 5, 'guest1', 'Hello@123', 1, 'Admin', '2025-08-26 10:38:00');

--- Class Room ---
INSERT INTO `class_room` (
    `id`, `teacher_id`, `course_id`, `course_generation`, `course_price`, `class_discount`, `class_discount_price`, `class_price`, 
    `learning_type`, `class_status`, `class_shift`, `start_time`, `end_time`, `start_date`, `end_date`, `note`, `is_active`, `created_by`, `created_at`
) VALUES
(1, 1, 1, 1, 120.00, 10.00, 12.00, 108.00, 'Offline', 'upcoming', 'Morning', '2025-09-01 08:00:00', '2025-09-01 10:00:00', '2025-09-01', '2025-12-01', 'First science class', 1, 'admin', '2025-08-26 11:00:00'),
(2, 2, 2, 1, 100.00, 5.00, 5.00, 95.00, 'Online', 'active', 'Evening', '2025-09-02 18:00:00', '2025-09-02 20:00:00', '2025-09-02', '2025-12-02', 'Algebra class', 1, 'admin', '2025-08-26 11:05:00'),
(3, 3, 3, 2, 150.00, 15.00, 22.50, 127.50, 'Offline', 'completed', 'Afternoon', '2025-09-03 13:00:00', '2025-09-03 15:00:00', '2025-09-03', '2025-12-03', 'Physics class', 1, 'admin', '2025-08-26 11:10:00'),
(4, 4, 4, 1, 140.00, 10.00, 14.00, 126.00, 'Online', 'upcoming', 'Morning', '2025-09-04 08:00:00', '2025-09-04 10:00:00', '2025-09-04', '2025-12-04', 'Chemistry class', 1, 'admin', '2025-08-26 11:15:00'),
(5, 5, 5, 1, 110.00, 5.00, 5.50, 104.50, 'Offline', 'active', 'Evening', '2025-09-05 18:00:00', '2025-09-05 20:00:00', '2025-09-05', '2025-12-05', 'English class', 1, 'admin', '2025-08-26 11:20:00');