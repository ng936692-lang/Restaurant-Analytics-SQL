CREATE DATABASE IF NOT EXISTS RESTAURANT_ANALYTICS;

USE RESTAURANT_ANALYTICS;

SELECT DATABASE();

CREATE TABLE CUSTOMERS (
    CUSTOMER_ID INT PRIMARY KEY AUTO_INCREMENT,
    CUSTOMER_NAME VARCHAR(50) NOT NULL,
    PHONE_NUMBER VARCHAR(15) UNIQUE,
    EMAIL VARCHAR(100) UNIQUE,
    ADDRESS VARCHAR(100),
    CITY VARCHAR(50),
    REGISTRATION_DATE DATE
);

CREATE TABLE RESTAURANTS (
    RESTAURANT_ID INT PRIMARY KEY AUTO_INCREMENT,
    RESTAURANT_NAME VARCHAR(100) NOT NULL,
    CITY VARCHAR(50),
    ADDRESS VARCHAR(150),
    PHONE_NUMBER VARCHAR(15)
);

CREATE TABLE CATEGORIES (
    CATEGORY_ID INT PRIMARY KEY AUTO_INCREMENT,
    CATEGORY_NAME VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE FOOD_ITEMS (
    FOOD_ID INT PRIMARY KEY AUTO_INCREMENT,
    FOOD_NAME VARCHAR(100) UNIQUE NOT NULL,
    CATEGORY_ID INT,
    PRICE DECIMAL(10,2) NOT NULL,
    IS_AVAILABLE BOOLEAN DEFAULT TRUE,

    FOREIGN KEY (CATEGORY_ID)
    REFERENCES CATEGORIES(CATEGORY_ID),

    CHECK (PRICE > 0)
);

CREATE TABLE EMPLOYEES (
    EMPLOYEE_ID INT PRIMARY KEY AUTO_INCREMENT,
    EMPLOYEE_NAME VARCHAR(50) NOT NULL,
    JOB_ROLE VARCHAR(30),
    SALARY DECIMAL(10,2),
    RESTAURANT_ID INT,

    FOREIGN KEY (RESTAURANT_ID)
    REFERENCES RESTAURANTS(RESTAURANT_ID)
);

SHOW TABLES;

-- 1,000 synthetic sample customers for RESTAURANT_ANALYTICS
-- Run after creating the CUSTOMERS table.
USE RESTAURANT_ANALYTICS;

INSERT INTO CUSTOMERS
(CUSTOMER_ID, CUSTOMER_NAME, PHONE_NUMBER, EMAIL, ADDRESS, CITY, REGISTRATION_DATE)
VALUES
(1, 'Shaurya Sharma', '8181241943', 'shaurya.sharma1@example.com', '63, Gandhi Nagar', 'Ranchi', '2024-10-12'),
(2, 'Ishaan Reddy', '9536146025', 'ishaan.reddy2@example.com', '109, Civil Lines', 'Pune', '2024-03-02'),
(3, 'Krishna Jain', '9170484433', 'krishna.jain3@example.com', '155, Civil Lines', 'Moradabad', '2025-02-11'),
(4, 'Payal Malhotra', '8929338154', 'payal.malhotra4@example.com', '151, Rajendra Nagar', 'Moradabad', '2024-01-14'),
(5, 'Ananya Malhotra', '8193448329', 'ananya.malhotra5@example.com', '40, Gandhi Nagar', 'Gurugram', '2025-11-20'),
(6, 'Ishaan Verma', '7415393687', 'ishaan.verma6@example.com', '92, Lake View', 'Dehradun', '2025-12-05'),
(7, 'Akash Patel', '7186618211', 'akash.patel7@example.com', '187, Sector 12', 'Kochi', '2024-09-12'),
(8, 'Simran Verma', '8259191105', 'simran.verma8@example.com', '213, Vikas Nagar', 'Kolkata', '2026-01-10'),
(9, 'Harsh Jain', '7298737106', 'harsh.jain9@example.com', '12, Vikas Nagar', 'Patna', '2025-04-11'),
(10, 'Riya Verma', '7999829240', 'riya.verma10@example.com', '222, Model Town', 'Ludhiana', '2026-02-17'),
(11, 'Neha Kapoor', '8566942273', 'neha.kapoor11@example.com', '42, Indira Nagar', 'Indore', '2025-12-28'),
(12, 'Saanvi Patel', '9935814872', 'saanvi.patel12@example.com', '166, Model Town', 'Patna', '2024-12-16'),
(13, 'Payal Mehta', '8985392498', 'payal.mehta13@example.com', '98, Rajendra Nagar', 'Kanpur', '2025-03-25'),
(14, 'Sneha Gupta', '7137869475', 'sneha.gupta14@example.com', '207, Indira Nagar', 'Moradabad', '2026-04-01'),
(15, 'Neha Verma', '9436019774', 'neha.verma15@example.com', '225, Station Road', 'Bareilly', '2025-10-06'),
(16, 'Saanvi Bansal', '9761027762', 'saanvi.bansal16@example.com', '118, Shastri Nagar', 'Dehradun', '2025-06-26'),
(17, 'Atharv Mehta', '9411057787', 'atharv.mehta17@example.com', '138, Rajendra Nagar', 'Ranchi', '2026-05-27'),
(18, 'Sahil Mishra', '7941975480', 'sahil.mishra18@example.com', '36, Green Park', 'Chandigarh', '2026-10-07'),
(19, 'Krishna Gupta', '7470939445', 'krishna.gupta19@example.com', '40, Vikas Nagar', 'Ludhiana', '2024-11-23'),
(20, 'Vivek Chopra', '8652563013', 'vivek.chopra20@example.com', '98, Nehru Nagar', 'Pune', '2026-08-16'),
(21, 'Muskan Patel', '7049310608', 'muskan.patel21@example.com', '175, Station Road', 'Kolkata', '2024-08-22'),
(22, 'Payal Patel', '9752909971', 'payal.patel22@example.com', '88, Model Town', 'Chennai', '2025-08-24'),
(23, 'Vivek Agarwal', '7013938521', 'vivek.agarwal23@example.com', '245, Station Road', 'Rishikesh', '2025-06-23'),
(24, 'Shreya Agarwal', '7457031004', 'shreya.agarwal24@example.com', '223, Vikas Nagar', 'Hyderabad', '2025-09-03'),
(25, 'Shreya Chopra', '7656439677', 'shreya.chopra25@example.com', '96, Main Market', 'Bareilly', '2024-11-26'),
(26, 'Payal Nair', '9572447412', 'payal.nair26@example.com', '83, Sector 12', 'Delhi', '2024-02-09'),
(27, 'Shaurya Yadav', '8320763135', 'shaurya.yadav27@example.com', '62, Civil Lines', 'Amritsar', '2025-05-08'),
(28, 'Harsh Verma', '9087313121', 'harsh.verma28@example.com', '209, Model Town', 'Pune', '2024-09-14'),
(29, 'Atharv Bansal', '7709214891', 'atharv.bansal29@example.com', '68, Green Park', 'Kolkata', '2026-05-16'),
(30, 'Saanvi Reddy', '9962958940', 'saanvi.reddy30@example.com', '52, Station Road', 'Chennai', '2025-09-30'),
(31, 'Rahul Yadav', '9222971316', 'rahul.yadav31@example.com', '116, Model Town', 'Rishikesh', '2025-05-22'),
(32, 'Myra Verma', '7090341465', 'myra.verma32@example.com', '151, Green Park', 'Gurugram', '2025-04-16'),
(33, 'Sahil Mehta', '7304912982', 'sahil.mehta33@example.com', '182, Vikas Nagar', 'Delhi', '2024-04-30'),
(34, 'Myra Verma', '8419179580', 'myra.verma34@example.com', '19, Green Park', 'Mumbai', '2025-05-02'),
(35, 'Neha Bansal', '9315992115', 'neha.bansal35@example.com', '34, Station Road', 'Bareilly', '2026-08-26'),
(36, 'Ira Bansal', '8748309234', 'ira.bansal36@example.com', '49, Model Town', 'Kochi', '2024-07-17'),
(37, 'Vivek Yadav', '8765670844', 'vivek.yadav37@example.com', '120, Lake View', 'Haldwani', '2024-04-20'),
(38, 'Ishaan Gupta', '8457293575', 'ishaan.gupta38@example.com', '205, Lake View', 'Dehradun', '2024-08-11'),
(39, 'Ira Jain', '9303329764', 'ira.jain39@example.com', '115, Shastri Nagar', 'Bareilly', '2026-05-14'),
(40, 'Diya Patel', '8072910527', 'diya.patel40@example.com', '224, Park Street', 'Rishikesh', '2024-06-03'),
(41, 'Karan Reddy', '7217275224', 'karan.reddy41@example.com', '167, Green Park', 'Jaipur', '2024-01-31'),
(42, 'Krishna Mehta', '8745535098', 'krishna.mehta42@example.com', '125, Sector 12', 'Kanpur', '2025-03-13'),
(43, 'Rahul Gupta', '8627677155', 'rahul.gupta43@example.com', '1, Ashok Vihar', 'Kanpur', '2025-06-27'),
(44, 'Nikhil Shah', '9991837720', 'nikhil.shah44@example.com', '246, Station Road', 'Haldwani', '2026-09-23'),
(45, 'Kabir Jain', '7935018220', 'kabir.jain45@example.com', '248, Civil Lines', 'Noida', '2024-05-04'),
(46, 'Sneha Gupta', '9509023674', 'sneha.gupta46@example.com', '123, Green Park', 'Mumbai', '2024-11-18'),
(47, 'Arjun Nair', '7798112150', 'arjun.nair47@example.com', '18, Nehru Nagar', 'Pune', '2024-05-19'),
(48, 'Ira Mishra', '9446737272', 'ira.mishra48@example.com', '64, Nehru Nagar', 'Jaipur', '2024-03-22'),
(49, 'Komal Verma', '9823396242', 'komal.verma49@example.com', '150, Nehru Nagar', 'Haldwani', '2026-12-06'),
(50, 'Sneha Patel', '9876451163', 'sneha.patel50@example.com', '184, Indira Nagar', 'Bareilly', '2025-05-03'),
(51, 'Priya Mishra', '9884887548', 'priya.mishra51@example.com', '166, Rajendra Nagar', 'Lucknow', '2026-07-25'),
(52, 'Sneha Verma', '8968321319', 'sneha.verma52@example.com', '160, Nehru Nagar', 'Delhi', '2024-07-23'),
(53, 'Reyansh Reddy', '9172758220', 'reyansh.reddy53@example.com', '68, Shastri Nagar', 'Bareilly', '2025-12-15'),
(54, 'Reyansh Mehta', '8224011538', 'reyansh.mehta54@example.com', '41, Sector 12', 'Chandigarh', '2025-09-11'),
(55, 'Komal Nair', '9868450609', 'komal.nair55@example.com', '210, Green Park', 'Delhi', '2025-09-05'),
(56, 'Ishaan Kumar', '7495762348', 'ishaan.kumar56@example.com', '228, Model Town', 'Rampur', '2024-11-14'),
(57, 'Neha Shah', '7904647469', 'neha.shah57@example.com', '184, Indira Nagar', 'Surat', '2025-02-20'),
(58, 'Priya Nair', '8078557553', 'priya.nair58@example.com', '232, Park Street', 'Bengaluru', '2024-04-14'),
(59, 'Krishna Malhotra', '8188332531', 'krishna.malhotra59@example.com', '12, Civil Lines', 'Amritsar', '2025-11-14'),
(60, 'Atharv Patel', '8897669065', 'atharv.patel60@example.com', '142, Station Road', 'Kanpur', '2026-05-25'),
(61, 'Divya Sharma', '7323169889', 'divya.sharma61@example.com', '242, Park Street', 'Jaipur', '2024-11-01'),
(62, 'Payal Gupta', '8585770584', 'payal.gupta62@example.com', '150, Green Park', 'Amritsar', '2024-10-30'),
(63, 'Vivek Kumar', '8323959527', 'vivek.kumar63@example.com', '94, Park Street', 'Mumbai', '2024-03-22'),
(64, 'Anjali Jain', '8071722055', 'anjali.jain64@example.com', '171, Model Town', 'Bhopal', '2025-12-25'),
(65, 'Divya Malhotra', '7663801533', 'divya.malhotra65@example.com', '237, Park Street', 'Surat', '2025-04-29'),
(66, 'Ananya Agarwal', '7106456634', 'ananya.agarwal66@example.com', '46, Station Road', 'Haldwani', '2025-11-11'),
(67, 'Rohan Mehta', '7683749521', 'rohan.mehta67@example.com', '202, Station Road', 'Rampur', '2024-08-09'),
(68, 'Simran Gupta', '9021598245', 'simran.gupta68@example.com', '57, Gandhi Nagar', 'Ludhiana', '2026-07-31'),
(69, 'Anjali Shah', '7977515194', 'anjali.shah69@example.com', '58, Civil Lines', 'Amritsar', '2025-01-30'),
(70, 'Rahul Joshi', '7298159856', 'rahul.joshi70@example.com', '248, Main Market', 'Rampur', '2025-07-25'),
(71, 'Anjali Nair', '9918508077', 'anjali.nair71@example.com', '216, Green Park', 'Dehradun', '2025-11-09'),
(72, 'Vivaan Singh', '7766942939', 'vivaan.singh72@example.com', '149, Rajendra Nagar', 'Rampur', '2024-03-19'),
(73, 'Ishaan Chopra', '8484714820', 'ishaan.chopra73@example.com', '187, Main Market', 'Haldwani', '2025-10-04'),
(74, 'Vivek Chopra', '7496694873', 'vivek.chopra74@example.com', '99, Park Street', 'Hyderabad', '2025-01-24'),
(75, 'Priya Gupta', '8872852789', 'priya.gupta75@example.com', '1, Green Park', 'Patna', '2025-02-07'),
(76, 'Meera Malhotra', '9852879124', 'meera.malhotra76@example.com', '236, Indira Nagar', 'Pune', '2025-10-04'),
(77, 'Shaurya Shah', '8328367510', 'shaurya.shah77@example.com', '171, Ashok Vihar', 'Hyderabad', '2025-10-30'),
(78, 'Rahul Shah', '7546696950', 'rahul.shah78@example.com', '50, Ashok Vihar', 'Kolkata', '2026-02-15'),
(79, 'Diya Chopra', '8292569882', 'diya.chopra79@example.com', '104, Green Park', 'Ahmedabad', '2024-01-01'),
(80, 'Kavya Shah', '8846355528', 'kavya.shah80@example.com', '202, Nehru Nagar', 'Bareilly', '2025-10-21'),
(81, 'Nikhil Kapoor', '9901796894', 'nikhil.kapoor81@example.com', '55, Green Park', 'Rishikesh', '2026-08-27'),
(82, 'Ananya Verma', '9213849513', 'ananya.verma82@example.com', '170, Vikas Nagar', 'Noida', '2025-11-17'),
(83, 'Krishna Mehta', '8333241445', 'krishna.mehta83@example.com', '58, Main Market', 'Bhopal', '2025-02-11'),
(84, 'Kabir Sharma', '8051590706', 'kabir.sharma84@example.com', '122, Nehru Nagar', 'Mumbai', '2024-05-29'),
(85, 'Nikhil Malhotra', '9472487690', 'nikhil.malhotra85@example.com', '50, Station Road', 'Indore', '2026-02-25'),
(86, 'Tanya Mishra', '7633814084', 'tanya.mishra86@example.com', '168, Station Road', 'Moradabad', '2024-01-12'),
(87, 'Ishaan Malhotra', '7755427535', 'ishaan.malhotra87@example.com', '206, Station Road', 'Moradabad', '2026-11-26'),
(88, 'Nikhil Gupta', '8070298438', 'nikhil.gupta88@example.com', '235, Lake View', 'Kolkata', '2024-09-05'),
(89, 'Nikhil Kumar', '8995627518', 'nikhil.kumar89@example.com', '171, Green Park', 'Kochi', '2025-10-11'),
(90, 'Karan Chopra', '9168005699', 'karan.chopra90@example.com', '110, Lake View', 'Amritsar', '2026-07-02'),
(91, 'Ananya Bansal', '8113219231', 'ananya.bansal91@example.com', '193, Gandhi Nagar', 'Rishikesh', '2025-07-21'),
(92, 'Muskan Bansal', '8027553177', 'muskan.bansal92@example.com', '71, Sector 12', 'Indore', '2024-06-07'),
(93, 'Riya Mehta', '8442454200', 'riya.mehta93@example.com', '82, Park Street', 'Rampur', '2024-06-14'),
(94, 'Atharv Kumar', '8645124051', 'atharv.kumar94@example.com', '178, Shastri Nagar', 'Moradabad', '2025-03-14'),
(95, 'Reyansh Malhotra', '8421124738', 'reyansh.malhotra95@example.com', '139, Sector 12', 'Haldwani', '2026-05-01'),
(96, 'Arjun Jain', '8804502687', 'arjun.jain96@example.com', '100, Park Street', 'Amritsar', '2024-02-10'),
(97, 'Harsh Mishra', '7025323460', 'harsh.mishra97@example.com', '242, Indira Nagar', 'Bengaluru', '2025-09-03'),
(98, 'Simran Malhotra', '9345620385', 'simran.malhotra98@example.com', '205, Nehru Nagar', 'Kolkata', '2025-03-27'),
(99, 'Tanya Mehta', '8871901278', 'tanya.mehta99@example.com', '125, Civil Lines', 'Rampur', '2026-03-07'),
(100, 'Pooja Mishra', '7708861714', 'pooja.mishra100@example.com', '216, Sector 12', 'Ranchi', '2024-09-18'),
(101, 'Komal Reddy', '8692304102', 'komal.reddy101@example.com', '152, Nehru Nagar', 'Delhi', '2024-02-25'),
(102, 'Krishna Malhotra', '8982979741', 'krishna.malhotra102@example.com', '47, Civil Lines', 'Lucknow', '2025-06-16'),
(103, 'Simran Joshi', '8952918745', 'simran.joshi103@example.com', '84, Indira Nagar', 'Bareilly', '2026-02-15'),
(104, 'Neha Malhotra', '7351784589', 'neha.malhotra104@example.com', '121, Civil Lines', 'Rampur', '2024-04-16'),
(105, 'Anjali Mehta', '7294713656', 'anjali.mehta105@example.com', '200, Vikas Nagar', 'Indore', '2024-03-23'),
(106, 'Vivaan Mehta', '7087531510', 'vivaan.mehta106@example.com', '160, Shastri Nagar', 'Bareilly', '2025-05-03'),
(107, 'Atharv Bansal', '7491298929', 'atharv.bansal107@example.com', '145, Gandhi Nagar', 'Bhopal', '2026-08-10'),
(108, 'Priya Yadav', '9602289301', 'priya.yadav108@example.com', '156, Station Road', 'Kanpur', '2024-08-22'),
(109, 'Ananya Shah', '9485432021', 'ananya.shah109@example.com', '7, Park Street', 'Jaipur', '2025-09-30'),
(110, 'Harsh Mishra', '7851819913', 'harsh.mishra110@example.com', '20, Nehru Nagar', 'Dehradun', '2025-05-12'),
(111, 'Ishaan Shah', '9938870196', 'ishaan.shah111@example.com', '154, Main Market', 'Ludhiana', '2024-09-04'),
(112, 'Harsh Gupta', '9288123416', 'harsh.gupta112@example.com', '110, Vikas Nagar', 'Chandigarh', '2026-01-28'),
(113, 'Reyansh Nair', '8465576748', 'reyansh.nair113@example.com', '4, Lake View', 'Indore', '2026-05-10'),
(114, 'Tanya Singh', '8555585773', 'tanya.singh114@example.com', '163, Park Street', 'Haldwani', '2026-07-30'),
(115, 'Kabir Malhotra', '9240885202', 'kabir.malhotra115@example.com', '248, Vikas Nagar', 'Kanpur', '2025-07-07'),
(116, 'Komal Reddy', '9076605983', 'komal.reddy116@example.com', '120, Ashok Vihar', 'Chennai', '2025-07-03'),
(117, 'Sneha Mehta', '7372214308', 'sneha.mehta117@example.com', '72, Park Street', 'Amritsar', '2026-07-12'),
(118, 'Ira Kapoor', '9621354709', 'ira.kapoor118@example.com', '172, Ashok Vihar', 'Ahmedabad', '2025-11-19'),
(119, 'Vivaan Bansal', '8395925222', 'vivaan.bansal119@example.com', '47, Sector 12', 'Ludhiana', '2025-03-10'),
(120, 'Anjali Patel', '8201124041', 'anjali.patel120@example.com', '226, Nehru Nagar', 'Gurugram', '2025-07-19'),
(121, 'Divya Sharma', '7820581106', 'divya.sharma121@example.com', '22, Gandhi Nagar', 'Hyderabad', '2026-04-12'),
(122, 'Tanya Reddy', '8032183433', 'tanya.reddy122@example.com', '177, Sector 12', 'Chennai', '2026-10-02'),
(123, 'Karan Sharma', '8263732197', 'karan.sharma123@example.com', '57, Ashok Vihar', 'Pune', '2025-05-13'),
(124, 'Kavya Das', '9032638323', 'kavya.das124@example.com', '142, Green Park', 'Chandigarh', '2025-12-05'),
(125, 'Vivek Reddy', '8511014697', 'vivek.reddy125@example.com', '180, Sector 12', 'Gurugram', '2025-07-08'),
(126, 'Kavya Patel', '7518213060', 'kavya.patel126@example.com', '185, Gandhi Nagar', 'Moradabad', '2025-10-08'),
(127, 'Shaurya Reddy', '9964229896', 'shaurya.reddy127@example.com', '48, Gandhi Nagar', 'Chennai', '2025-03-19'),
(128, 'Aditi Patel', '9532256470', 'aditi.patel128@example.com', '195, Green Park', 'Ranchi', '2025-08-02'),
(129, 'Ishaan Jain', '7977032766', 'ishaan.jain129@example.com', '93, Shastri Nagar', 'Noida', '2025-09-11'),
(130, 'Aarav Reddy', '8178158203', 'aarav.reddy130@example.com', '12, Civil Lines', 'Lucknow', '2025-08-21'),
(131, 'Atharv Bansal', '7052679490', 'atharv.bansal131@example.com', '147, Rajendra Nagar', 'Jaipur', '2026-08-19'),
(132, 'Aditi Kapoor', '7791835934', 'aditi.kapoor132@example.com', '248, Civil Lines', 'Gurugram', '2025-06-01'),
(133, 'Aditi Singh', '7280647907', 'aditi.singh133@example.com', '103, Sector 12', 'Amritsar', '2024-05-31'),
(134, 'Harsh Gupta', '7640798731', 'harsh.gupta134@example.com', '208, Nehru Nagar', 'Lucknow', '2025-09-14'),
(135, 'Krishna Mehta', '9396905421', 'krishna.mehta135@example.com', '196, Ashok Vihar', 'Jaipur', '2025-04-07'),
(136, 'Muskan Mishra', '8901472238', 'muskan.mishra136@example.com', '77, Lake View', 'Rishikesh', '2026-05-28'),
(137, 'Kavya Das', '7258687184', 'kavya.das137@example.com', '157, Station Road', 'Surat', '2024-07-22'),
(138, 'Saanvi Jain', '9836517266', 'saanvi.jain138@example.com', '21, Shastri Nagar', 'Rampur', '2025-05-06'),
(139, 'Diya Reddy', '7672302490', 'diya.reddy139@example.com', '1, Ashok Vihar', 'Pune', '2026-07-11'),
(140, 'Akash Bansal', '7140187131', 'akash.bansal140@example.com', '60, Rajendra Nagar', 'Noida', '2025-08-02'),
(141, 'Nikhil Verma', '8002547591', 'nikhil.verma141@example.com', '237, Rajendra Nagar', 'Bhopal', '2025-02-09'),
(142, 'Vivek Singh', '7965549222', 'vivek.singh142@example.com', '166, Shastri Nagar', 'Kolkata', '2025-06-28'),
(143, 'Kabir Verma', '7712632936', 'kabir.verma143@example.com', '203, Rajendra Nagar', 'Mumbai', '2025-08-14'),
(144, 'Karan Singh', '9957849462', 'karan.singh144@example.com', '78, Station Road', 'Rishikesh', '2026-04-04'),
(145, 'Neha Nair', '9120834317', 'neha.nair145@example.com', '113, Model Town', 'Kolkata', '2024-03-22'),
(146, 'Vivek Joshi', '8075321966', 'vivek.joshi146@example.com', '7, Model Town', 'Surat', '2025-04-13'),
(147, 'Harsh Das', '9887427412', 'harsh.das147@example.com', '211, Rajendra Nagar', 'Delhi', '2024-03-23'),
(148, 'Diya Bansal', '9798211967', 'diya.bansal148@example.com', '114, Park Street', 'Hyderabad', '2025-07-23'),
(149, 'Diya Das', '9726379588', 'diya.das149@example.com', '209, Sector 12', 'Haldwani', '2024-07-05'),
(150, 'Aditi Yadav', '8431548670', 'aditi.yadav150@example.com', '83, Vikas Nagar', 'Haldwani', '2024-08-02'),
(151, 'Ananya Joshi', '9979305739', 'ananya.joshi151@example.com', '127, Rajendra Nagar', 'Haldwani', '2026-03-31'),
(152, 'Divya Gupta', '7378213925', 'divya.gupta152@example.com', '81, Rajendra Nagar', 'Rishikesh', '2025-10-24'),
(153, 'Shaurya Mishra', '9210174072', 'shaurya.mishra153@example.com', '212, Civil Lines', 'Ludhiana', '2026-08-04'),
(154, 'Rohan Gupta', '9226680251', 'rohan.gupta154@example.com', '93, Nehru Nagar', 'Bareilly', '2026-10-17'),
(155, 'Karan Gupta', '8146997816', 'karan.gupta155@example.com', '141, Shastri Nagar', 'Bareilly', '2025-08-12'),
(156, 'Karan Bansal', '7123993296', 'karan.bansal156@example.com', '250, Vikas Nagar', 'Jaipur', '2025-05-05'),
(157, 'Ananya Shah', '7058731376', 'ananya.shah157@example.com', '142, Ashok Vihar', 'Kolkata', '2024-07-09'),
(158, 'Myra Singh', '7504513251', 'myra.singh158@example.com', '166, Lake View', 'Rishikesh', '2024-11-11'),
(159, 'Tanya Shah', '8174350979', 'tanya.shah159@example.com', '107, Lake View', 'Hyderabad', '2026-09-15'),
(160, 'Aditi Mehta', '9367665472', 'aditi.mehta160@example.com', '38, Ashok Vihar', 'Rishikesh', '2025-01-25'),
(161, 'Akash Nair', '7586298866', 'akash.nair161@example.com', '222, Model Town', 'Ranchi', '2025-07-19'),
(162, 'Rohan Joshi', '9180716723', 'rohan.joshi162@example.com', '69, Lake View', 'Kochi', '2024-01-06'),
(163, 'Riya Shah', '9520878317', 'riya.shah163@example.com', '149, Vikas Nagar', 'Amritsar', '2026-09-29'),
(164, 'Kabir Kapoor', '9080230418', 'kabir.kapoor164@example.com', '89, Indira Nagar', 'Kolkata', '2026-02-11'),
(165, 'Nikhil Joshi', '7810255760', 'nikhil.joshi165@example.com', '179, Gandhi Nagar', 'Ludhiana', '2026-02-23'),
(166, 'Myra Malhotra', '8366556920', 'myra.malhotra166@example.com', '191, Sector 12', 'Mumbai', '2026-02-19'),
(167, 'Simran Kumar', '7158998032', 'simran.kumar167@example.com', '33, Green Park', 'Bengaluru', '2025-11-10'),
(168, 'Ishaan Kapoor', '9258942692', 'ishaan.kapoor168@example.com', '234, Sector 12', 'Jaipur', '2024-02-01'),
(169, 'Kabir Malhotra', '9812264367', 'kabir.malhotra169@example.com', '249, Shastri Nagar', 'Ludhiana', '2024-06-02'),
(170, 'Aditi Patel', '9676878743', 'aditi.patel170@example.com', '178, Ashok Vihar', 'Gurugram', '2024-06-13'),
(171, 'Pooja Reddy', '8360049298', 'pooja.reddy171@example.com', '161, Station Road', 'Dehradun', '2026-09-26'),
(172, 'Payal Gupta', '7293864877', 'payal.gupta172@example.com', '61, Vikas Nagar', 'Surat', '2025-08-11'),
(173, 'Myra Verma', '7422809996', 'myra.verma173@example.com', '195, Vikas Nagar', 'Haldwani', '2024-07-24'),
(174, 'Karan Agarwal', '8286196999', 'karan.agarwal174@example.com', '232, Civil Lines', 'Patna', '2024-04-04'),
(175, 'Sneha Gupta', '8539588337', 'sneha.gupta175@example.com', '96, Ashok Vihar', 'Noida', '2024-10-25'),
(176, 'Ira Nair', '9430642523', 'ira.nair176@example.com', '175, Main Market', 'Haldwani', '2025-01-03'),
(177, 'Ananya Agarwal', '9617747281', 'ananya.agarwal177@example.com', '223, Ashok Vihar', 'Pune', '2025-05-08'),
(178, 'Tanya Das', '7997241761', 'tanya.das178@example.com', '119, Vikas Nagar', 'Lucknow', '2025-06-04'),
(179, 'Nikhil Patel', '7040361651', 'nikhil.patel179@example.com', '231, Main Market', 'Bhopal', '2026-08-10'),
(180, 'Riya Reddy', '7317234448', 'riya.reddy180@example.com', '114, Indira Nagar', 'Kanpur', '2025-09-04'),
(181, 'Vivek Patel', '8297602688', 'vivek.patel181@example.com', '51, Ashok Vihar', 'Rishikesh', '2026-09-16'),
(182, 'Ishaan Mehta', '9456389272', 'ishaan.mehta182@example.com', '92, Nehru Nagar', 'Dehradun', '2025-08-28'),
(183, 'Riya Sharma', '9827075539', 'riya.sharma183@example.com', '102, Rajendra Nagar', 'Amritsar', '2024-01-17'),
(184, 'Harsh Gupta', '9133427445', 'harsh.gupta184@example.com', '214, Park Street', 'Surat', '2025-08-09'),
(185, 'Myra Chopra', '8513206988', 'myra.chopra185@example.com', '57, Vikas Nagar', 'Kochi', '2025-01-24'),
(186, 'Komal Patel', '9831163141', 'komal.patel186@example.com', '175, Lake View', 'Bhopal', '2024-10-07'),
(187, 'Ishaan Gupta', '8893321208', 'ishaan.gupta187@example.com', '9, Nehru Nagar', 'Noida', '2026-01-17'),
(188, 'Atharv Verma', '8403247962', 'atharv.verma188@example.com', '192, Ashok Vihar', 'Noida', '2024-12-25'),
(189, 'Aadhya Kumar', '9316738668', 'aadhya.kumar189@example.com', '225, Indira Nagar', 'Kochi', '2026-10-24'),
(190, 'Neha Agarwal', '9069520666', 'neha.agarwal190@example.com', '248, Main Market', 'Rampur', '2025-08-27'),
(191, 'Pooja Singh', '7323408297', 'pooja.singh191@example.com', '37, Main Market', 'Rishikesh', '2025-04-07'),
(192, 'Rahul Reddy', '7387847884', 'rahul.reddy192@example.com', '203, Ashok Vihar', 'Chandigarh', '2024-01-29'),
(193, 'Priya Reddy', '8953291127', 'priya.reddy193@example.com', '95, Vikas Nagar', 'Jaipur', '2025-06-20'),
(194, 'Sahil Mishra', '9742548209', 'sahil.mishra194@example.com', '241, Indira Nagar', 'Amritsar', '2024-08-09'),
(195, 'Myra Bansal', '9660933507', 'myra.bansal195@example.com', '227, Green Park', 'Delhi', '2025-11-02'),
(196, 'Komal Mehta', '7271515109', 'komal.mehta196@example.com', '163, Lake View', 'Indore', '2026-08-08'),
(197, 'Kavya Malhotra', '7600337712', 'kavya.malhotra197@example.com', '12, Civil Lines', 'Jaipur', '2025-09-15'),
(198, 'Tanya Singh', '8008458444', 'tanya.singh198@example.com', '228, Green Park', 'Jaipur', '2024-10-04'),
(199, 'Simran Kapoor', '9879716355', 'simran.kapoor199@example.com', '244, Station Road', 'Chandigarh', '2026-05-08'),
(200, 'Sahil Kumar', '9812868150', 'sahil.kumar200@example.com', '26, Lake View', 'Haldwani', '2026-09-29'),
(201, 'Komal Malhotra', '7140515379', 'komal.malhotra201@example.com', '177, Indira Nagar', 'Rampur', '2025-03-20'),
(202, 'Karan Kapoor', '8557724698', 'karan.kapoor202@example.com', '26, Vikas Nagar', 'Moradabad', '2026-01-22'),
(203, 'Payal Yadav', '8709996749', 'payal.yadav203@example.com', '71, Gandhi Nagar', 'Mumbai', '2024-09-07'),
(204, 'Nikhil Verma', '7910987546', 'nikhil.verma204@example.com', '165, Vikas Nagar', 'Bhopal', '2024-02-13'),
(205, 'Arjun Joshi', '7540838949', 'arjun.joshi205@example.com', '202, Nehru Nagar', 'Moradabad', '2025-02-24'),
(206, 'Reyansh Reddy', '9518496186', 'reyansh.reddy206@example.com', '56, Lake View', 'Bareilly', '2025-04-22'),
(207, 'Pooja Kumar', '9559721644', 'pooja.kumar207@example.com', '1, Rajendra Nagar', 'Kochi', '2024-10-23'),
(208, 'Atharv Reddy', '7749459431', 'atharv.reddy208@example.com', '29, Vikas Nagar', 'Rampur', '2024-02-22'),
(209, 'Atharv Sharma', '8021908455', 'atharv.sharma209@example.com', '151, Indira Nagar', 'Chandigarh', '2024-02-02'),
(210, 'Diya Patel', '7544423789', 'diya.patel210@example.com', '190, Ashok Vihar', 'Mumbai', '2026-12-13'),
(211, 'Shaurya Verma', '8925327382', 'shaurya.verma211@example.com', '200, Indira Nagar', 'Bengaluru', '2026-11-17'),
(212, 'Sahil Singh', '9163970710', 'sahil.singh212@example.com', '57, Nehru Nagar', 'Rishikesh', '2024-03-29'),
(213, 'Muskan Shah', '9763127185', 'muskan.shah213@example.com', '247, Civil Lines', 'Rishikesh', '2024-05-04'),
(214, 'Aditi Mishra', '9946766309', 'aditi.mishra214@example.com', '28, Sector 12', 'Haldwani', '2026-06-27'),
(215, 'Reyansh Verma', '9612617557', 'reyansh.verma215@example.com', '38, Model Town', 'Gurugram', '2024-09-15'),
(216, 'Neha Chopra', '9514122177', 'neha.chopra216@example.com', '141, Station Road', 'Indore', '2025-10-27'),
(217, 'Simran Chopra', '8266576188', 'simran.chopra217@example.com', '117, Green Park', 'Hyderabad', '2026-05-31'),
(218, 'Ishaan Singh', '9811970742', 'ishaan.singh218@example.com', '167, Park Street', 'Ludhiana', '2025-03-16'),
(219, 'Vivek Kapoor', '8777315761', 'vivek.kapoor219@example.com', '87, Lake View', 'Moradabad', '2026-07-17'),
(220, 'Rahul Malhotra', '7408390575', 'rahul.malhotra220@example.com', '81, Ashok Vihar', 'Ranchi', '2025-10-02'),
(221, 'Priya Yadav', '9949873860', 'priya.yadav221@example.com', '237, Sector 12', 'Lucknow', '2024-05-17'),
(222, 'Krishna Verma', '8854895521', 'krishna.verma222@example.com', '25, Station Road', 'Pune', '2026-02-02'),
(223, 'Atharv Reddy', '9518848328', 'atharv.reddy223@example.com', '245, Green Park', 'Mumbai', '2025-11-06'),
(224, 'Shaurya Malhotra', '9857615772', 'shaurya.malhotra224@example.com', '241, Main Market', 'Chandigarh', '2026-05-16'),
(225, 'Arjun Shah', '8341957809', 'arjun.shah225@example.com', '91, Model Town', 'Surat', '2026-11-05'),
(226, 'Saanvi Kumar', '9070987704', 'saanvi.kumar226@example.com', '58, Lake View', 'Bhopal', '2024-08-09'),
(227, 'Anjali Reddy', '7493428666', 'anjali.reddy227@example.com', '196, Rajendra Nagar', 'Chandigarh', '2025-04-08'),
(228, 'Vivek Reddy', '9670283403', 'vivek.reddy228@example.com', '158, Vikas Nagar', 'Chennai', '2024-02-23'),
(229, 'Akash Patel', '7774881143', 'akash.patel229@example.com', '70, Station Road', 'Delhi', '2025-09-24'),
(230, 'Pooja Yadav', '7779130936', 'pooja.yadav230@example.com', '223, Shastri Nagar', 'Delhi', '2026-03-31'),
(231, 'Reyansh Kumar', '9719453060', 'reyansh.kumar231@example.com', '249, Civil Lines', 'Ranchi', '2024-07-06'),
(232, 'Muskan Jain', '8803166816', 'muskan.jain232@example.com', '117, Indira Nagar', 'Dehradun', '2024-11-18'),
(233, 'Meera Shah', '8393213895', 'meera.shah233@example.com', '199, Nehru Nagar', 'Ranchi', '2024-06-22'),
(234, 'Arjun Kumar', '9653594796', 'arjun.kumar234@example.com', '13, Vikas Nagar', 'Kanpur', '2024-06-16'),
(235, 'Neha Kapoor', '8821129578', 'neha.kapoor235@example.com', '125, Nehru Nagar', 'Bhopal', '2026-06-24'),
(236, 'Rohan Patel', '9200510647', 'rohan.patel236@example.com', '30, Indira Nagar', 'Bareilly', '2026-05-30'),
(237, 'Shaurya Shah', '9914076272', 'shaurya.shah237@example.com', '152, Sector 12', 'Bhopal', '2025-09-23'),
(238, 'Aditya Mehta', '9574081104', 'aditya.mehta238@example.com', '15, Civil Lines', 'Dehradun', '2025-02-22'),
(239, 'Kavya Jain', '7589418977', 'kavya.jain239@example.com', '196, Rajendra Nagar', 'Chennai', '2025-08-15'),
(240, 'Sneha Singh', '9136253713', 'sneha.singh240@example.com', '192, Ashok Vihar', 'Delhi', '2024-12-25'),
(241, 'Atharv Mishra', '7988317990', 'atharv.mishra241@example.com', '129, Green Park', 'Kolkata', '2025-12-26'),
(242, 'Reyansh Mishra', '7181686832', 'reyansh.mishra242@example.com', '112, Civil Lines', 'Ludhiana', '2026-07-30'),
(243, 'Reyansh Joshi', '8843761970', 'reyansh.joshi243@example.com', '147, Ashok Vihar', 'Ahmedabad', '2026-05-05'),
(244, 'Riya Singh', '7089578218', 'riya.singh244@example.com', '248, Indira Nagar', 'Dehradun', '2024-12-17'),
(245, 'Komal Kapoor', '9961852565', 'komal.kapoor245@example.com', '236, Indira Nagar', 'Amritsar', '2024-06-29'),
(246, 'Vivek Singh', '8871216424', 'vivek.singh246@example.com', '151, Ashok Vihar', 'Moradabad', '2026-12-09'),
(247, 'Krishna Mishra', '8332619083', 'krishna.mishra247@example.com', '191, Indira Nagar', 'Ludhiana', '2025-03-29'),
(248, 'Pooja Agarwal', '9192509020', 'pooja.agarwal248@example.com', '163, Model Town', 'Pune', '2026-11-10'),
(249, 'Aadhya Yadav', '9772156452', 'aadhya.yadav249@example.com', '209, Shastri Nagar', 'Chandigarh', '2025-04-28'),
(250, 'Ishaan Kumar', '7847275937', 'ishaan.kumar250@example.com', '45, Nehru Nagar', 'Rampur', '2024-11-09'),
(251, 'Reyansh Agarwal', '9697019445', 'reyansh.agarwal251@example.com', '127, Sector 12', 'Chennai', '2026-07-08'),
(252, 'Harsh Chopra', '9693878240', 'harsh.chopra252@example.com', '81, Shastri Nagar', 'Gurugram', '2026-06-19'),
(253, 'Reyansh Bansal', '9711778437', 'reyansh.bansal253@example.com', '78, Main Market', 'Rishikesh', '2025-07-16'),
(254, 'Sahil Gupta', '9178995337', 'sahil.gupta254@example.com', '19, Rajendra Nagar', 'Chandigarh', '2026-08-03'),
(255, 'Karan Gupta', '8583715924', 'karan.gupta255@example.com', '213, Rajendra Nagar', 'Mumbai', '2024-06-06'),
(256, 'Krishna Chopra', '9177839698', 'krishna.chopra256@example.com', '99, Sector 12', 'Surat', '2024-03-25'),
(257, 'Karan Das', '7808482355', 'karan.das257@example.com', '83, Nehru Nagar', 'Indore', '2026-09-01'),
(258, 'Shreya Kumar', '8934982045', 'shreya.kumar258@example.com', '27, Main Market', 'Mumbai', '2025-12-04'),
(259, 'Krishna Nair', '7741134891', 'krishna.nair259@example.com', '11, Gandhi Nagar', 'Indore', '2026-06-15'),
(260, 'Karan Nair', '9619094295', 'karan.nair260@example.com', '41, Indira Nagar', 'Hyderabad', '2026-02-02'),
(261, 'Riya Mishra', '8453275827', 'riya.mishra261@example.com', '174, Nehru Nagar', 'Haldwani', '2024-04-17'),
(262, 'Pooja Verma', '7405899939', 'pooja.verma262@example.com', '143, Vikas Nagar', 'Gurugram', '2026-03-02'),
(263, 'Riya Patel', '9819921250', 'riya.patel263@example.com', '247, Park Street', 'Ranchi', '2024-11-03'),
(264, 'Pooja Verma', '9850192297', 'pooja.verma264@example.com', '37, Park Street', 'Ahmedabad', '2025-12-17'),
(265, 'Kavya Mishra', '9555682594', 'kavya.mishra265@example.com', '182, Model Town', 'Lucknow', '2025-09-26'),
(266, 'Divya Mishra', '8410796055', 'divya.mishra266@example.com', '209, Shastri Nagar', 'Indore', '2026-12-14'),
(267, 'Krishna Malhotra', '8554039848', 'krishna.malhotra267@example.com', '5, Indira Nagar', 'Hyderabad', '2025-09-24'),
(268, 'Diya Jain', '9088517710', 'diya.jain268@example.com', '50, Gandhi Nagar', 'Gurugram', '2024-10-08'),
(269, 'Kabir Verma', '7434396266', 'kabir.verma269@example.com', '130, Main Market', 'Noida', '2026-12-14'),
(270, 'Aditya Joshi', '9654424954', 'aditya.joshi270@example.com', '34, Nehru Nagar', 'Chennai', '2026-02-10'),
(271, 'Kabir Agarwal', '9975749366', 'kabir.agarwal271@example.com', '198, Nehru Nagar', 'Kanpur', '2024-12-05'),
(272, 'Karan Gupta', '8564654057', 'karan.gupta272@example.com', '174, Station Road', 'Haldwani', '2025-05-01'),
(273, 'Karan Chopra', '8928130926', 'karan.chopra273@example.com', '60, Green Park', 'Noida', '2025-05-04'),
(274, 'Kavya Bansal', '7833293142', 'kavya.bansal274@example.com', '95, Vikas Nagar', 'Amritsar', '2026-06-21'),
(275, 'Nikhil Shah', '8640129626', 'nikhil.shah275@example.com', '129, Green Park', 'Chennai', '2026-05-07'),
(276, 'Ananya Jain', '9597009738', 'ananya.jain276@example.com', '36, Lake View', 'Kochi', '2025-05-27'),
(277, 'Arjun Bansal', '8594343845', 'arjun.bansal277@example.com', '142, Park Street', 'Ludhiana', '2024-07-29'),
(278, 'Muskan Singh', '7360240905', 'muskan.singh278@example.com', '196, Shastri Nagar', 'Noida', '2025-07-12'),
(279, 'Karan Nair', '8878930355', 'karan.nair279@example.com', '24, Park Street', 'Lucknow', '2025-03-30'),
(280, 'Karan Yadav', '8781968664', 'karan.yadav280@example.com', '14, Ashok Vihar', 'Delhi', '2026-10-25'),
(281, 'Meera Mehta', '7350492684', 'meera.mehta281@example.com', '96, Gandhi Nagar', 'Dehradun', '2024-02-27'),
(282, 'Sneha Singh', '9791559885', 'sneha.singh282@example.com', '86, Main Market', 'Amritsar', '2024-10-26'),
(283, 'Atharv Gupta', '9029178475', 'atharv.gupta283@example.com', '179, Lake View', 'Noida', '2024-10-11'),
(284, 'Aditi Kapoor', '7022553699', 'aditi.kapoor284@example.com', '232, Model Town', 'Surat', '2024-02-08'),
(285, 'Priya Jain', '7642181881', 'priya.jain285@example.com', '141, Station Road', 'Amritsar', '2026-05-16'),
(286, 'Shaurya Shah', '8293434554', 'shaurya.shah286@example.com', '32, Civil Lines', 'Moradabad', '2025-05-03'),
(287, 'Rohan Chopra', '7269754673', 'rohan.chopra287@example.com', '29, Lake View', 'Rishikesh', '2026-10-20'),
(288, 'Akash Reddy', '9714225802', 'akash.reddy288@example.com', '132, Nehru Nagar', 'Delhi', '2025-05-10'),
(289, 'Kabir Shah', '7006718781', 'kabir.shah289@example.com', '158, Indira Nagar', 'Haldwani', '2025-05-07'),
(290, 'Harsh Malhotra', '9853453016', 'harsh.malhotra290@example.com', '172, Model Town', 'Kanpur', '2026-12-08'),
(291, 'Meera Verma', '9336814230', 'meera.verma291@example.com', '130, Main Market', 'Hyderabad', '2026-11-05'),
(292, 'Divya Sharma', '9019214800', 'divya.sharma292@example.com', '12, Vikas Nagar', 'Dehradun', '2026-03-03'),
(293, 'Meera Patel', '7069759864', 'meera.patel293@example.com', '92, Main Market', 'Ranchi', '2024-05-18'),
(294, 'Anjali Mehta', '9822241896', 'anjali.mehta294@example.com', '161, Model Town', 'Ranchi', '2025-11-11'),
(295, 'Atharv Gupta', '9345111169', 'atharv.gupta295@example.com', '87, Lake View', 'Chandigarh', '2024-12-24'),
(296, 'Nikhil Bansal', '7782878018', 'nikhil.bansal296@example.com', '208, Shastri Nagar', 'Indore', '2024-05-09'),
(297, 'Nikhil Gupta', '7865826728', 'nikhil.gupta297@example.com', '12, Main Market', 'Noida', '2025-02-12'),
(298, 'Aditya Joshi', '9213555655', 'aditya.joshi298@example.com', '102, Lake View', 'Noida', '2026-08-27'),
(299, 'Priya Gupta', '9778416511', 'priya.gupta299@example.com', '49, Rajendra Nagar', 'Chennai', '2026-01-01'),
(300, 'Arjun Joshi', '7534616074', 'arjun.joshi300@example.com', '205, Indira Nagar', 'Rampur', '2026-06-13'),
(301, 'Rahul Kapoor', '8456151216', 'rahul.kapoor301@example.com', '250, Shastri Nagar', 'Dehradun', '2026-10-13'),
(302, 'Tanya Yadav', '9230272804', 'tanya.yadav302@example.com', '69, Main Market', 'Kochi', '2024-06-18'),
(303, 'Vivek Verma', '9587517187', 'vivek.verma303@example.com', '211, Shastri Nagar', 'Haldwani', '2025-08-24'),
(304, 'Sneha Singh', '8408405265', 'sneha.singh304@example.com', '170, Rajendra Nagar', 'Pune', '2025-09-19'),
(305, 'Karan Chopra', '8830154607', 'karan.chopra305@example.com', '43, Station Road', 'Patna', '2026-06-28'),
(306, 'Anjali Kapoor', '8514230707', 'anjali.kapoor306@example.com', '158, Ashok Vihar', 'Mumbai', '2025-07-16'),
(307, 'Arjun Verma', '9738095498', 'arjun.verma307@example.com', '104, Indira Nagar', 'Bhopal', '2026-11-16'),
(308, 'Ananya Sharma', '9609505739', 'ananya.sharma308@example.com', '174, Main Market', 'Lucknow', '2026-06-16'),
(309, 'Aditya Kumar', '8013592436', 'aditya.kumar309@example.com', '200, Vikas Nagar', 'Pune', '2026-01-20'),
(310, 'Meera Mishra', '7139093888', 'meera.mishra310@example.com', '155, Shastri Nagar', 'Ahmedabad', '2026-07-10'),
(311, 'Meera Yadav', '7330220406', 'meera.yadav311@example.com', '147, Shastri Nagar', 'Rishikesh', '2026-01-21'),
(312, 'Rahul Joshi', '8196963451', 'rahul.joshi312@example.com', '64, Model Town', 'Indore', '2024-02-23'),
(313, 'Diya Bansal', '8662098122', 'diya.bansal313@example.com', '234, Green Park', 'Hyderabad', '2024-08-29'),
(314, 'Priya Patel', '8916728422', 'priya.patel314@example.com', '55, Nehru Nagar', 'Patna', '2025-08-07'),
(315, 'Tanya Jain', '7582949109', 'tanya.jain315@example.com', '219, Model Town', 'Jaipur', '2026-07-14'),
(316, 'Diya Kapoor', '9928863857', 'diya.kapoor316@example.com', '248, Lake View', 'Pune', '2025-10-16'),
(317, 'Anjali Verma', '9328608265', 'anjali.verma317@example.com', '75, Park Street', 'Kolkata', '2025-09-06'),
(318, 'Ananya Agarwal', '8552597094', 'ananya.agarwal318@example.com', '131, Gandhi Nagar', 'Kochi', '2024-09-05'),
(319, 'Aadhya Kumar', '9121808073', 'aadhya.kumar319@example.com', '7, Indira Nagar', 'Moradabad', '2026-01-25'),
(320, 'Nikhil Reddy', '9628298180', 'nikhil.reddy320@example.com', '227, Model Town', 'Lucknow', '2024-05-14'),
(321, 'Kavya Mishra', '9055850987', 'kavya.mishra321@example.com', '135, Ashok Vihar', 'Patna', '2026-04-18'),
(322, 'Harsh Verma', '8361623473', 'harsh.verma322@example.com', '165, Model Town', 'Lucknow', '2026-07-10'),
(323, 'Nikhil Nair', '7551192946', 'nikhil.nair323@example.com', '225, Lake View', 'Chandigarh', '2025-01-07'),
(324, 'Atharv Malhotra', '7237996376', 'atharv.malhotra324@example.com', '213, Model Town', 'Hyderabad', '2026-11-27'),
(325, 'Kabir Shah', '7695642802', 'kabir.shah325@example.com', '83, Park Street', 'Kanpur', '2025-04-06'),
(326, 'Anjali Nair', '7338700713', 'anjali.nair326@example.com', '65, Gandhi Nagar', 'Noida', '2025-07-16'),
(327, 'Atharv Shah', '9291270703', 'atharv.shah327@example.com', '24, Green Park', 'Surat', '2024-12-11'),
(328, 'Sahil Das', '7735301069', 'sahil.das328@example.com', '169, Nehru Nagar', 'Lucknow', '2025-11-22'),
(329, 'Harsh Gupta', '7121863227', 'harsh.gupta329@example.com', '21, Civil Lines', 'Amritsar', '2025-06-26'),
(330, 'Saanvi Das', '9654755464', 'saanvi.das330@example.com', '164, Civil Lines', 'Haldwani', '2026-10-16'),
(331, 'Payal Shah', '8297484349', 'payal.shah331@example.com', '124, Gandhi Nagar', 'Indore', '2026-04-11'),
(332, 'Kavya Kapoor', '9957572769', 'kavya.kapoor332@example.com', '16, Shastri Nagar', 'Pune', '2026-06-19'),
(333, 'Rohan Bansal', '7876272170', 'rohan.bansal333@example.com', '88, Nehru Nagar', 'Rishikesh', '2024-10-21'),
(334, 'Sneha Joshi', '8483355242', 'sneha.joshi334@example.com', '250, Ashok Vihar', 'Ranchi', '2024-09-24'),
(335, 'Meera Nair', '7456056539', 'meera.nair335@example.com', '82, Gandhi Nagar', 'Kolkata', '2026-08-13'),
(336, 'Shaurya Patel', '8064803502', 'shaurya.patel336@example.com', '37, Model Town', 'Rishikesh', '2024-04-13'),
(337, 'Riya Mishra', '9643025991', 'riya.mishra337@example.com', '108, Gandhi Nagar', 'Ludhiana', '2024-11-23'),
(338, 'Sneha Das', '8343100352', 'sneha.das338@example.com', '49, Main Market', 'Ranchi', '2024-11-22'),
(339, 'Tanya Nair', '9142156616', 'tanya.nair339@example.com', '226, Rajendra Nagar', 'Rishikesh', '2026-10-15'),
(340, 'Vivaan Verma', '9170867436', 'vivaan.verma340@example.com', '118, Gandhi Nagar', 'Dehradun', '2025-03-16'),
(341, 'Sahil Yadav', '7217069388', 'sahil.yadav341@example.com', '73, Sector 12', 'Mumbai', '2026-08-21'),
(342, 'Riya Reddy', '7461696451', 'riya.reddy342@example.com', '111, Shastri Nagar', 'Delhi', '2025-06-25'),
(343, 'Meera Mishra', '7194314620', 'meera.mishra343@example.com', '103, Civil Lines', 'Chandigarh', '2025-02-02'),
(344, 'Meera Reddy', '7315816454', 'meera.reddy344@example.com', '99, Green Park', 'Noida', '2026-07-11'),
(345, 'Divya Patel', '9676802207', 'divya.patel345@example.com', '175, Nehru Nagar', 'Amritsar', '2024-08-31'),
(346, 'Atharv Singh', '8602874642', 'atharv.singh346@example.com', '204, Indira Nagar', 'Dehradun', '2026-01-18'),
(347, 'Kabir Jain', '9186664545', 'kabir.jain347@example.com', '103, Green Park', 'Surat', '2024-03-23'),
(348, 'Aditya Gupta', '8430398942', 'aditya.gupta348@example.com', '206, Sector 12', 'Lucknow', '2026-11-29'),
(349, 'Nikhil Kumar', '9214080278', 'nikhil.kumar349@example.com', '36, Indira Nagar', 'Surat', '2025-10-14'),
(350, 'Ananya Mishra', '8285201700', 'ananya.mishra350@example.com', '152, Indira Nagar', 'Surat', '2026-11-04'),
(351, 'Shreya Reddy', '9417741295', 'shreya.reddy351@example.com', '77, Sector 12', 'Bengaluru', '2024-02-04'),
(352, 'Meera Joshi', '7470748124', 'meera.joshi352@example.com', '107, Nehru Nagar', 'Bhopal', '2025-09-22'),
(353, 'Vivaan Chopra', '8140444523', 'vivaan.chopra353@example.com', '248, Vikas Nagar', 'Bengaluru', '2025-04-11'),
(354, 'Arjun Das', '7732343731', 'arjun.das354@example.com', '135, Vikas Nagar', 'Bengaluru', '2026-02-17'),
(355, 'Kabir Mehta', '9459170565', 'kabir.mehta355@example.com', '243, Station Road', 'Mumbai', '2024-08-13'),
(356, 'Aadhya Sharma', '8347298951', 'aadhya.sharma356@example.com', '108, Shastri Nagar', 'Rishikesh', '2026-04-25'),
(357, 'Saanvi Malhotra', '9626278260', 'saanvi.malhotra357@example.com', '236, Sector 12', 'Hyderabad', '2024-05-07'),
(358, 'Atharv Nair', '9408990341', 'atharv.nair358@example.com', '84, Vikas Nagar', 'Bareilly', '2026-09-06'),
(359, 'Muskan Mishra', '7743812855', 'muskan.mishra359@example.com', '118, Park Street', 'Gurugram', '2025-12-02'),
(360, 'Payal Yadav', '9923781318', 'payal.yadav360@example.com', '165, Main Market', 'Bhopal', '2025-06-25'),
(361, 'Komal Bansal', '8058791632', 'komal.bansal361@example.com', '72, Green Park', 'Bareilly', '2025-09-03'),
(362, 'Myra Shah', '8241263320', 'myra.shah362@example.com', '181, Gandhi Nagar', 'Chennai', '2026-09-28'),
(363, 'Sneha Bansal', '9407275865', 'sneha.bansal363@example.com', '240, Park Street', 'Chandigarh', '2025-07-14'),
(364, 'Riya Singh', '9906070430', 'riya.singh364@example.com', '140, Ashok Vihar', 'Ahmedabad', '2026-03-19'),
(365, 'Anjali Kumar', '7180674181', 'anjali.kumar365@example.com', '74, Station Road', 'Noida', '2024-06-10'),
(366, 'Anjali Kapoor', '8101418477', 'anjali.kapoor366@example.com', '192, Sector 12', 'Indore', '2025-03-14'),
(367, 'Aadhya Reddy', '9413849014', 'aadhya.reddy367@example.com', '179, Rajendra Nagar', 'Rampur', '2024-10-08'),
(368, 'Ishaan Chopra', '9520417815', 'ishaan.chopra368@example.com', '62, Gandhi Nagar', 'Ranchi', '2024-04-13'),
(369, 'Muskan Mehta', '8000025413', 'muskan.mehta369@example.com', '14, Model Town', 'Indore', '2026-04-26'),
(370, 'Pooja Bansal', '9925697292', 'pooja.bansal370@example.com', '198, Shastri Nagar', 'Jaipur', '2024-01-11'),
(371, 'Divya Agarwal', '9804153202', 'divya.agarwal371@example.com', '240, Park Street', 'Haldwani', '2026-09-01'),
(372, 'Aditi Jain', '8233708056', 'aditi.jain372@example.com', '83, Rajendra Nagar', 'Chennai', '2024-05-01'),
(373, 'Krishna Das', '9298461504', 'krishna.das373@example.com', '190, Station Road', 'Moradabad', '2024-03-17'),
(374, 'Diya Malhotra', '7755006725', 'diya.malhotra374@example.com', '240, Park Street', 'Amritsar', '2024-03-15'),
(375, 'Rahul Bansal', '8243251189', 'rahul.bansal375@example.com', '225, Civil Lines', 'Kanpur', '2024-01-19'),
(376, 'Kavya Das', '7460852958', 'kavya.das376@example.com', '238, Indira Nagar', 'Surat', '2025-08-05'),
(377, 'Nikhil Reddy', '9121337685', 'nikhil.reddy377@example.com', '228, Shastri Nagar', 'Hyderabad', '2026-10-29'),
(378, 'Nikhil Patel', '7483814153', 'nikhil.patel378@example.com', '85, Shastri Nagar', 'Bareilly', '2026-07-28'),
(379, 'Priya Agarwal', '8447885778', 'priya.agarwal379@example.com', '203, Rajendra Nagar', 'Delhi', '2025-01-30'),
(380, 'Diya Chopra', '9743306394', 'diya.chopra380@example.com', '230, Ashok Vihar', 'Ludhiana', '2026-05-25'),
(381, 'Shreya Joshi', '8721565695', 'shreya.joshi381@example.com', '172, Model Town', 'Pune', '2025-01-13'),
(382, 'Atharv Bansal', '8065354117', 'atharv.bansal382@example.com', '2, Rajendra Nagar', 'Gurugram', '2026-02-24'),
(383, 'Ira Kapoor', '8146731886', 'ira.kapoor383@example.com', '245, Indira Nagar', 'Chennai', '2025-09-10'),
(384, 'Sahil Das', '8123362233', 'sahil.das384@example.com', '168, Indira Nagar', 'Delhi', '2025-04-28'),
(385, 'Arjun Singh', '8317723211', 'arjun.singh385@example.com', '41, Ashok Vihar', 'Rishikesh', '2026-10-26'),
(386, 'Kavya Singh', '8267176863', 'kavya.singh386@example.com', '95, Nehru Nagar', 'Indore', '2025-03-28'),
(387, 'Myra Kumar', '7657926994', 'myra.kumar387@example.com', '117, Station Road', 'Bengaluru', '2026-02-04'),
(388, 'Rohan Reddy', '9308620882', 'rohan.reddy388@example.com', '206, Vikas Nagar', 'Bengaluru', '2025-03-23'),
(389, 'Ira Chopra', '7351630288', 'ira.chopra389@example.com', '135, Sector 12', 'Ludhiana', '2026-01-10'),
(390, 'Reyansh Das', '7265248799', 'reyansh.das390@example.com', '213, Green Park', 'Jaipur', '2026-11-01'),
(391, 'Aadhya Das', '7643611097', 'aadhya.das391@example.com', '43, Indira Nagar', 'Kolkata', '2026-12-01'),
(392, 'Karan Singh', '7882192670', 'karan.singh392@example.com', '184, Nehru Nagar', 'Bhopal', '2026-09-28'),
(393, 'Krishna Nair', '7238953970', 'krishna.nair393@example.com', '117, Shastri Nagar', 'Rishikesh', '2026-11-17'),
(394, 'Rohan Kapoor', '7247977570', 'rohan.kapoor394@example.com', '144, Sector 12', 'Ahmedabad', '2025-09-23'),
(395, 'Vivaan Mishra', '7012951344', 'vivaan.mishra395@example.com', '191, Gandhi Nagar', 'Rampur', '2024-05-29'),
(396, 'Aditya Malhotra', '7273846739', 'aditya.malhotra396@example.com', '139, Civil Lines', 'Chandigarh', '2024-05-21'),
(397, 'Aditi Gupta', '8756070122', 'aditi.gupta397@example.com', '47, Main Market', 'Noida', '2024-10-04'),
(398, 'Rohan Yadav', '8926452312', 'rohan.yadav398@example.com', '223, Park Street', 'Dehradun', '2026-02-12'),
(399, 'Simran Verma', '9842377282', 'simran.verma399@example.com', '224, Green Park', 'Bhopal', '2024-09-29'),
(400, 'Anjali Singh', '9307507627', 'anjali.singh400@example.com', '101, Green Park', 'Kanpur', '2024-09-17'),
(401, 'Myra Sharma', '7097647459', 'myra.sharma401@example.com', '77, Sector 12', 'Chennai', '2026-05-18'),
(402, 'Payal Mishra', '7986399651', 'payal.mishra402@example.com', '64, Sector 12', 'Amritsar', '2025-12-09'),
(403, 'Kabir Patel', '7484664056', 'kabir.patel403@example.com', '9, Main Market', 'Bareilly', '2026-05-08'),
(404, 'Komal Sharma', '7885113834', 'komal.sharma404@example.com', '18, Model Town', 'Moradabad', '2024-03-09'),
(405, 'Karan Chopra', '7209063208', 'karan.chopra405@example.com', '63, Station Road', 'Bhopal', '2024-03-31'),
(406, 'Rahul Kapoor', '9318250726', 'rahul.kapoor406@example.com', '56, Main Market', 'Moradabad', '2024-04-25'),
(407, 'Atharv Nair', '8005716063', 'atharv.nair407@example.com', '209, Park Street', 'Noida', '2025-10-15'),
(408, 'Harsh Chopra', '9888502524', 'harsh.chopra408@example.com', '210, Indira Nagar', 'Chennai', '2025-04-30'),
(409, 'Kavya Kumar', '9238756255', 'kavya.kumar409@example.com', '57, Ashok Vihar', 'Bhopal', '2025-09-07'),
(410, 'Neha Gupta', '9541190928', 'neha.gupta410@example.com', '226, Station Road', 'Kolkata', '2024-12-24'),
(411, 'Vivek Reddy', '7201365642', 'vivek.reddy411@example.com', '249, Indira Nagar', 'Bengaluru', '2026-02-19'),
(412, 'Muskan Joshi', '8788100692', 'muskan.joshi412@example.com', '105, Shastri Nagar', 'Patna', '2025-09-06'),
(413, 'Simran Agarwal', '9310384304', 'simran.agarwal413@example.com', '122, Gandhi Nagar', 'Chennai', '2025-04-06'),
(414, 'Kavya Kumar', '8988677919', 'kavya.kumar414@example.com', '235, Civil Lines', 'Kochi', '2026-04-25'),
(415, 'Rohan Reddy', '7575923974', 'rohan.reddy415@example.com', '100, Gandhi Nagar', 'Hyderabad', '2025-06-06'),
(416, 'Saanvi Joshi', '7339604915', 'saanvi.joshi416@example.com', '237, Sector 12', 'Indore', '2026-01-29'),
(417, 'Krishna Reddy', '7818112342', 'krishna.reddy417@example.com', '14, Rajendra Nagar', 'Ranchi', '2026-02-11'),
(418, 'Akash Chopra', '7312606333', 'akash.chopra418@example.com', '49, Main Market', 'Mumbai', '2025-03-20'),
(419, 'Aditi Jain', '8430070821', 'aditi.jain419@example.com', '78, Park Street', 'Ludhiana', '2024-02-01'),
(420, 'Saanvi Jain', '7503869216', 'saanvi.jain420@example.com', '192, Main Market', 'Ranchi', '2026-09-07'),
(421, 'Ira Chopra', '7878377268', 'ira.chopra421@example.com', '102, Park Street', 'Patna', '2025-05-05'),
(422, 'Divya Joshi', '8215730003', 'divya.joshi422@example.com', '98, Sector 12', 'Chennai', '2026-01-05'),
(423, 'Kavya Patel', '9202530266', 'kavya.patel423@example.com', '226, Sector 12', 'Chandigarh', '2026-08-12'),
(424, 'Ishaan Bansal', '8375391482', 'ishaan.bansal424@example.com', '235, Gandhi Nagar', 'Chennai', '2026-01-29'),
(425, 'Sneha Malhotra', '9416025300', 'sneha.malhotra425@example.com', '222, Gandhi Nagar', 'Mumbai', '2024-10-25'),
(426, 'Vivaan Patel', '9508397912', 'vivaan.patel426@example.com', '149, Station Road', 'Kolkata', '2026-05-05'),
(427, 'Riya Kumar', '8416760621', 'riya.kumar427@example.com', '59, Ashok Vihar', 'Bareilly', '2025-05-18'),
(428, 'Tanya Reddy', '9941393812', 'tanya.reddy428@example.com', '87, Rajendra Nagar', 'Indore', '2026-09-27'),
(429, 'Tanya Kapoor', '8512585138', 'tanya.kapoor429@example.com', '44, Shastri Nagar', 'Kanpur', '2026-09-27'),
(430, 'Diya Reddy', '7252252252', 'diya.reddy430@example.com', '135, Civil Lines', 'Indore', '2024-06-01'),
(431, 'Arjun Sharma', '7590521614', 'arjun.sharma431@example.com', '216, Vikas Nagar', 'Haldwani', '2025-04-18'),
(432, 'Reyansh Kumar', '7939393836', 'reyansh.kumar432@example.com', '130, Sector 12', 'Delhi', '2026-02-03'),
(433, 'Arjun Chopra', '9863689749', 'arjun.chopra433@example.com', '240, Nehru Nagar', 'Indore', '2026-09-16'),
(434, 'Tanya Sharma', '9285835206', 'tanya.sharma434@example.com', '142, Ashok Vihar', 'Delhi', '2024-01-25'),
(435, 'Vivaan Nair', '8180002487', 'vivaan.nair435@example.com', '138, Rajendra Nagar', 'Ranchi', '2024-02-05'),
(436, 'Shreya Malhotra', '7769945233', 'shreya.malhotra436@example.com', '28, Park Street', 'Kochi', '2024-07-16'),
(437, 'Muskan Kumar', '7824341906', 'muskan.kumar437@example.com', '159, Green Park', 'Moradabad', '2025-05-31'),
(438, 'Anjali Patel', '8704657157', 'anjali.patel438@example.com', '21, Indira Nagar', 'Kochi', '2026-04-11'),
(439, 'Nikhil Das', '9994607170', 'nikhil.das439@example.com', '58, Rajendra Nagar', 'Moradabad', '2024-06-14'),
(440, 'Aditya Verma', '8628926576', 'aditya.verma440@example.com', '97, Green Park', 'Dehradun', '2026-09-01'),
(441, 'Arjun Sharma', '7736086849', 'arjun.sharma441@example.com', '22, Sector 12', 'Patna', '2026-06-07'),
(442, 'Pooja Das', '7409575959', 'pooja.das442@example.com', '230, Green Park', 'Ludhiana', '2024-03-28'),
(443, 'Myra Jain', '9973353078', 'myra.jain443@example.com', '228, Nehru Nagar', 'Ludhiana', '2026-08-31'),
(444, 'Neha Gupta', '9939599052', 'neha.gupta444@example.com', '237, Rajendra Nagar', 'Pune', '2024-03-08'),
(445, 'Diya Joshi', '7889737338', 'diya.joshi445@example.com', '151, Shastri Nagar', 'Delhi', '2026-03-26'),
(446, 'Reyansh Shah', '9422182038', 'reyansh.shah446@example.com', '62, Nehru Nagar', 'Kanpur', '2026-03-07'),
(447, 'Payal Joshi', '7601083212', 'payal.joshi447@example.com', '203, Station Road', 'Dehradun', '2024-06-09'),
(448, 'Shreya Yadav', '7419557255', 'shreya.yadav448@example.com', '112, Gandhi Nagar', 'Mumbai', '2024-06-04'),
(449, 'Pooja Chopra', '9636531097', 'pooja.chopra449@example.com', '245, Nehru Nagar', 'Chennai', '2026-03-23'),
(450, 'Sneha Sharma', '8173930637', 'sneha.sharma450@example.com', '201, Sector 12', 'Indore', '2026-10-01'),
(451, 'Myra Yadav', '8612446667', 'myra.yadav451@example.com', '111, Shastri Nagar', 'Kolkata', '2026-02-17'),
(452, 'Krishna Chopra', '8058493748', 'krishna.chopra452@example.com', '183, Model Town', 'Noida', '2024-06-17'),
(453, 'Neha Kumar', '9722583581', 'neha.kumar453@example.com', '40, Station Road', 'Dehradun', '2026-03-08'),
(454, 'Sneha Yadav', '7393077279', 'sneha.yadav454@example.com', '2, Rajendra Nagar', 'Jaipur', '2026-06-29'),
(455, 'Meera Patel', '7569113257', 'meera.patel455@example.com', '23, Shastri Nagar', 'Jaipur', '2026-06-01'),
(456, 'Karan Reddy', '9200916676', 'karan.reddy456@example.com', '105, Model Town', 'Kolkata', '2024-02-23'),
(457, 'Krishna Yadav', '7399707954', 'krishna.yadav457@example.com', '153, Nehru Nagar', 'Kolkata', '2025-10-26'),
(458, 'Simran Sharma', '8777300707', 'simran.sharma458@example.com', '100, Main Market', 'Noida', '2024-06-22'),
(459, 'Divya Mehta', '9238126936', 'divya.mehta459@example.com', '44, Vikas Nagar', 'Ahmedabad', '2026-02-18'),
(460, 'Ananya Kumar', '8293348937', 'ananya.kumar460@example.com', '69, Sector 12', 'Rampur', '2024-10-25'),
(461, 'Reyansh Agarwal', '8185247208', 'reyansh.agarwal461@example.com', '108, Rajendra Nagar', 'Haldwani', '2026-09-18'),
(462, 'Reyansh Yadav', '8059096258', 'reyansh.yadav462@example.com', '185, Vikas Nagar', 'Rampur', '2026-10-12'),
(463, 'Akash Chopra', '8966500767', 'akash.chopra463@example.com', '28, Shastri Nagar', 'Bareilly', '2025-09-15'),
(464, 'Aarav Mishra', '9663705160', 'aarav.mishra464@example.com', '98, Main Market', 'Gurugram', '2025-11-05'),
(465, 'Karan Joshi', '9796181989', 'karan.joshi465@example.com', '250, Nehru Nagar', 'Haldwani', '2024-10-05'),
(466, 'Kavya Joshi', '9986257683', 'kavya.joshi466@example.com', '52, Sector 12', 'Surat', '2025-10-05'),
(467, 'Diya Mishra', '8251760286', 'diya.mishra467@example.com', '189, Station Road', 'Gurugram', '2026-10-02'),
(468, 'Harsh Mehta', '8615145225', 'harsh.mehta468@example.com', '72, Lake View', 'Gurugram', '2026-03-15'),
(469, 'Meera Singh', '7858134663', 'meera.singh469@example.com', '152, Green Park', 'Ahmedabad', '2025-01-03'),
(470, 'Divya Sharma', '8982652348', 'divya.sharma470@example.com', '242, Station Road', 'Ranchi', '2025-03-05'),
(471, 'Karan Shah', '9975704877', 'karan.shah471@example.com', '18, Lake View', 'Amritsar', '2026-04-17'),
(472, 'Tanya Kumar', '8300656317', 'tanya.kumar472@example.com', '62, Rajendra Nagar', 'Indore', '2024-11-11'),
(473, 'Vivek Mishra', '8928726872', 'vivek.mishra473@example.com', '154, Sector 12', 'Pune', '2026-03-31'),
(474, 'Payal Nair', '9970866955', 'payal.nair474@example.com', '108, Green Park', 'Ludhiana', '2024-03-16'),
(475, 'Meera Reddy', '9740963777', 'meera.reddy475@example.com', '235, Model Town', 'Surat', '2024-08-11'),
(476, 'Ira Yadav', '9778843173', 'ira.yadav476@example.com', '157, Civil Lines', 'Kanpur', '2026-03-29'),
(477, 'Pooja Malhotra', '7045302356', 'pooja.malhotra477@example.com', '26, Rajendra Nagar', 'Jaipur', '2025-03-30'),
(478, 'Shreya Nair', '9493307092', 'shreya.nair478@example.com', '177, Nehru Nagar', 'Kolkata', '2025-03-28'),
(479, 'Karan Yadav', '8988841342', 'karan.yadav479@example.com', '198, Vikas Nagar', 'Dehradun', '2026-10-21'),
(480, 'Kabir Yadav', '9073486033', 'kabir.yadav480@example.com', '27, Rajendra Nagar', 'Delhi', '2026-05-01'),
(481, 'Krishna Singh', '7608490241', 'krishna.singh481@example.com', '90, Rajendra Nagar', 'Amritsar', '2025-12-03'),
(482, 'Nikhil Jain', '9074151376', 'nikhil.jain482@example.com', '90, Sector 12', 'Hyderabad', '2024-07-18'),
(483, 'Karan Kapoor', '7288511612', 'karan.kapoor483@example.com', '77, Civil Lines', 'Gurugram', '2024-08-23'),
(484, 'Vivaan Joshi', '7469709122', 'vivaan.joshi484@example.com', '174, Main Market', 'Indore', '2024-12-02'),
(485, 'Ira Nair', '9370436671', 'ira.nair485@example.com', '41, Indira Nagar', 'Kanpur', '2026-05-23'),
(486, 'Nikhil Mehta', '8739665472', 'nikhil.mehta486@example.com', '162, Shastri Nagar', 'Kochi', '2025-01-16'),
(487, 'Vivek Mishra', '9637569206', 'vivek.mishra487@example.com', '227, Gandhi Nagar', 'Delhi', '2026-07-09'),
(488, 'Sahil Malhotra', '7019112776', 'sahil.malhotra488@example.com', '181, Gandhi Nagar', 'Dehradun', '2025-02-25'),
(489, 'Neha Verma', '7437021700', 'neha.verma489@example.com', '205, Lake View', 'Ahmedabad', '2025-01-17'),
(490, 'Meera Joshi', '8965164102', 'meera.joshi490@example.com', '30, Rajendra Nagar', 'Bareilly', '2026-09-29'),
(491, 'Muskan Joshi', '8669192918', 'muskan.joshi491@example.com', '157, Ashok Vihar', 'Surat', '2024-08-21'),
(492, 'Anjali Yadav', '8966496239', 'anjali.yadav492@example.com', '159, Shastri Nagar', 'Ludhiana', '2025-09-01'),
(493, 'Komal Das', '9886690817', 'komal.das493@example.com', '35, Indira Nagar', 'Pune', '2024-08-29'),
(494, 'Ira Shah', '7786170238', 'ira.shah494@example.com', '96, Station Road', 'Jaipur', '2024-10-16'),
(495, 'Shreya Mishra', '9561629386', 'shreya.mishra495@example.com', '36, Nehru Nagar', 'Haldwani', '2026-02-24'),
(496, 'Vivek Agarwal', '9729458763', 'vivek.agarwal496@example.com', '138, Station Road', 'Bengaluru', '2024-12-20'),
(497, 'Divya Agarwal', '8240535933', 'divya.agarwal497@example.com', '36, Shastri Nagar', 'Bengaluru', '2025-10-06'),
(498, 'Karan Chopra', '8542061491', 'karan.chopra498@example.com', '244, Civil Lines', 'Mumbai', '2026-09-19'),
(499, 'Atharv Jain', '8649027664', 'atharv.jain499@example.com', '247, Green Park', 'Amritsar', '2026-11-01'),
(500, 'Tanya Malhotra', '9111946589', 'tanya.malhotra500@example.com', '107, Station Road', 'Bhopal', '2026-06-28'),
(501, 'Tanya Agarwal', '9428365056', 'tanya.agarwal501@example.com', '8, Main Market', 'Pune', '2025-03-27'),
(502, 'Riya Gupta', '7965695131', 'riya.gupta502@example.com', '138, Rajendra Nagar', 'Rampur', '2024-12-10'),
(503, 'Nikhil Das', '9127354612', 'nikhil.das503@example.com', '141, Green Park', 'Ranchi', '2024-08-19'),
(504, 'Harsh Singh', '9332623275', 'harsh.singh504@example.com', '211, Indira Nagar', 'Rampur', '2024-03-26'),
(505, 'Karan Reddy', '8826025489', 'karan.reddy505@example.com', '27, Station Road', 'Bareilly', '2025-05-21'),
(506, 'Kavya Gupta', '8128782794', 'kavya.gupta506@example.com', '90, Lake View', 'Rishikesh', '2024-06-27'),
(507, 'Karan Singh', '8017675569', 'karan.singh507@example.com', '54, Main Market', 'Chennai', '2025-12-19'),
(508, 'Komal Malhotra', '9646349248', 'komal.malhotra508@example.com', '36, Main Market', 'Kanpur', '2025-02-27'),
(509, 'Saanvi Gupta', '8506741005', 'saanvi.gupta509@example.com', '137, Rajendra Nagar', 'Ahmedabad', '2024-12-10'),
(510, 'Sneha Shah', '9459880594', 'sneha.shah510@example.com', '69, Lake View', 'Noida', '2026-11-19'),
(511, 'Ishaan Kumar', '8767792297', 'ishaan.kumar511@example.com', '236, Civil Lines', 'Chennai', '2025-07-21'),
(512, 'Atharv Kumar', '7628110811', 'atharv.kumar512@example.com', '183, Indira Nagar', 'Moradabad', '2025-05-21'),
(513, 'Rahul Bansal', '9480023764', 'rahul.bansal513@example.com', '162, Rajendra Nagar', 'Lucknow', '2026-04-28'),
(514, 'Simran Kapoor', '9721410516', 'simran.kapoor514@example.com', '204, Park Street', 'Pune', '2024-07-09'),
(515, 'Rahul Nair', '8194970235', 'rahul.nair515@example.com', '178, Park Street', 'Ranchi', '2026-01-25'),
(516, 'Nikhil Bansal', '9499480048', 'nikhil.bansal516@example.com', '1, Lake View', 'Gurugram', '2024-07-09'),
(517, 'Nikhil Yadav', '7272003213', 'nikhil.yadav517@example.com', '204, Green Park', 'Ludhiana', '2026-03-25'),
(518, 'Saanvi Malhotra', '7909895115', 'saanvi.malhotra518@example.com', '127, Rajendra Nagar', 'Amritsar', '2025-10-23'),
(519, 'Riya Joshi', '9482206102', 'riya.joshi519@example.com', '34, Nehru Nagar', 'Kolkata', '2026-09-20'),
(520, 'Pooja Gupta', '7427670241', 'pooja.gupta520@example.com', '161, Main Market', 'Mumbai', '2026-07-30'),
(521, 'Vivaan Singh', '7678534043', 'vivaan.singh521@example.com', '113, Sector 12', 'Ludhiana', '2024-01-02'),
(522, 'Vivek Jain', '7566562369', 'vivek.jain522@example.com', '226, Vikas Nagar', 'Patna', '2025-09-10'),
(523, 'Ananya Patel', '9811433912', 'ananya.patel523@example.com', '93, Rajendra Nagar', 'Pune', '2024-06-17'),
(524, 'Meera Agarwal', '8702274064', 'meera.agarwal524@example.com', '161, Rajendra Nagar', 'Mumbai', '2025-04-24'),
(525, 'Vivek Verma', '7408810792', 'vivek.verma525@example.com', '1, Gandhi Nagar', 'Patna', '2026-09-03'),
(526, 'Reyansh Kumar', '7971482353', 'reyansh.kumar526@example.com', '133, Vikas Nagar', 'Ahmedabad', '2026-06-30'),
(527, 'Aarav Sharma', '8475639733', 'aarav.sharma527@example.com', '210, Model Town', 'Patna', '2026-05-14'),
(528, 'Atharv Bansal', '7983319304', 'atharv.bansal528@example.com', '99, Model Town', 'Pune', '2024-07-28'),
(529, 'Ishaan Joshi', '8285291868', 'ishaan.joshi529@example.com', '36, Ashok Vihar', 'Chandigarh', '2024-09-29'),
(530, 'Kabir Verma', '9419317349', 'kabir.verma530@example.com', '3, Nehru Nagar', 'Hyderabad', '2024-12-02'),
(531, 'Karan Yadav', '7915066176', 'karan.yadav531@example.com', '161, Station Road', 'Ranchi', '2024-11-06'),
(532, 'Rohan Chopra', '8900024225', 'rohan.chopra532@example.com', '221, Gandhi Nagar', 'Bhopal', '2024-06-26'),
(533, 'Ishaan Kumar', '7528956230', 'ishaan.kumar533@example.com', '151, Station Road', 'Chennai', '2026-02-25'),
(534, 'Anjali Malhotra', '7600566083', 'anjali.malhotra534@example.com', '64, Rajendra Nagar', 'Gurugram', '2024-06-21'),
(535, 'Ira Reddy', '9577014150', 'ira.reddy535@example.com', '185, Nehru Nagar', 'Surat', '2025-08-06'),
(536, 'Vivaan Shah', '9223715568', 'vivaan.shah536@example.com', '156, Green Park', 'Bareilly', '2025-01-21'),
(537, 'Rahul Shah', '7234372626', 'rahul.shah537@example.com', '201, Park Street', 'Indore', '2025-05-05'),
(538, 'Tanya Mishra', '8035438246', 'tanya.mishra538@example.com', '128, Vikas Nagar', 'Jaipur', '2024-05-25'),
(539, 'Muskan Sharma', '8359239702', 'muskan.sharma539@example.com', '34, Ashok Vihar', 'Chandigarh', '2026-05-11'),
(540, 'Meera Reddy', '7742042844', 'meera.reddy540@example.com', '196, Sector 12', 'Bhopal', '2024-05-29'),
(541, 'Vivaan Das', '7059242317', 'vivaan.das541@example.com', '68, Gandhi Nagar', 'Pune', '2024-03-22'),
(542, 'Arjun Mishra', '8230455714', 'arjun.mishra542@example.com', '161, Station Road', 'Hyderabad', '2026-10-23'),
(543, 'Rohan Malhotra', '8727768349', 'rohan.malhotra543@example.com', '22, Vikas Nagar', 'Patna', '2024-11-08'),
(544, 'Neha Verma', '7339395013', 'neha.verma544@example.com', '131, Park Street', 'Noida', '2025-02-20'),
(545, 'Kabir Reddy', '8678179022', 'kabir.reddy545@example.com', '151, Vikas Nagar', 'Gurugram', '2024-05-15'),
(546, 'Kavya Malhotra', '8024939794', 'kavya.malhotra546@example.com', '15, Gandhi Nagar', 'Ranchi', '2024-06-25'),
(547, 'Vivek Singh', '9629794700', 'vivek.singh547@example.com', '156, Civil Lines', 'Rishikesh', '2025-09-25'),
(548, 'Diya Singh', '7589320181', 'diya.singh548@example.com', '180, Civil Lines', 'Delhi', '2024-12-01'),
(549, 'Tanya Yadav', '9221455181', 'tanya.yadav549@example.com', '201, Lake View', 'Hyderabad', '2025-06-14'),
(550, 'Ananya Yadav', '8154334685', 'ananya.yadav550@example.com', '188, Park Street', 'Lucknow', '2024-08-29'),
(551, 'Vivaan Joshi', '8843934986', 'vivaan.joshi551@example.com', '70, Green Park', 'Kochi', '2024-05-10'),
(552, 'Priya Das', '7331013265', 'priya.das552@example.com', '128, Sector 12', 'Indore', '2026-11-12'),
(553, 'Meera Gupta', '9434757387', 'meera.gupta553@example.com', '43, Indira Nagar', 'Bengaluru', '2024-11-18'),
(554, 'Priya Singh', '9895325210', 'priya.singh554@example.com', '186, Model Town', 'Ahmedabad', '2025-04-12'),
(555, 'Shreya Sharma', '7052776893', 'shreya.sharma555@example.com', '63, Civil Lines', 'Mumbai', '2026-08-24'),
(556, 'Meera Mishra', '7768631342', 'meera.mishra556@example.com', '239, Lake View', 'Lucknow', '2024-03-13'),
(557, 'Divya Malhotra', '8382129132', 'divya.malhotra557@example.com', '64, Ashok Vihar', 'Moradabad', '2025-10-17'),
(558, 'Neha Verma', '8601198885', 'neha.verma558@example.com', '31, Green Park', 'Ahmedabad', '2024-04-17'),
(559, 'Diya Mehta', '9215233002', 'diya.mehta559@example.com', '12, Ashok Vihar', 'Kochi', '2024-05-21'),
(560, 'Nikhil Shah', '8334436786', 'nikhil.shah560@example.com', '84, Model Town', 'Chennai', '2026-07-24'),
(561, 'Aarav Yadav', '8252391379', 'aarav.yadav561@example.com', '145, Main Market', 'Bareilly', '2025-09-14'),
(562, 'Komal Mehta', '8581723170', 'komal.mehta562@example.com', '152, Sector 12', 'Rishikesh', '2025-02-04'),
(563, 'Payal Mehta', '7027392783', 'payal.mehta563@example.com', '239, Ashok Vihar', 'Lucknow', '2024-02-18'),
(564, 'Myra Reddy', '9731349392', 'myra.reddy564@example.com', '215, Station Road', 'Chandigarh', '2024-01-20'),
(565, 'Pooja Sharma', '9823098529', 'pooja.sharma565@example.com', '97, Lake View', 'Chennai', '2025-09-21'),
(566, 'Ishaan Jain', '8022922016', 'ishaan.jain566@example.com', '108, Sector 12', 'Hyderabad', '2024-05-02'),
(567, 'Kabir Patel', '7188550198', 'kabir.patel567@example.com', '236, Gandhi Nagar', 'Pune', '2026-11-30'),
(568, 'Rohan Yadav', '7364653118', 'rohan.yadav568@example.com', '149, Model Town', 'Rishikesh', '2026-11-01'),
(569, 'Atharv Mishra', '9542172946', 'atharv.mishra569@example.com', '146, Civil Lines', 'Pune', '2026-06-09'),
(570, 'Atharv Mehta', '8120947541', 'atharv.mehta570@example.com', '218, Indira Nagar', 'Noida', '2026-03-15'),
(571, 'Sneha Joshi', '8168041588', 'sneha.joshi571@example.com', '60, Model Town', 'Rishikesh', '2025-02-19'),
(572, 'Atharv Das', '7667483244', 'atharv.das572@example.com', '28, Shastri Nagar', 'Jaipur', '2026-07-09'),
(573, 'Nikhil Joshi', '7518560332', 'nikhil.joshi573@example.com', '138, Indira Nagar', 'Haldwani', '2025-03-01'),
(574, 'Karan Shah', '8138200363', 'karan.shah574@example.com', '219, Model Town', 'Rishikesh', '2024-07-04'),
(575, 'Ananya Shah', '9993068140', 'ananya.shah575@example.com', '155, Civil Lines', 'Amritsar', '2025-03-16'),
(576, 'Sneha Kumar', '8066091571', 'sneha.kumar576@example.com', '248, Indira Nagar', 'Pune', '2026-03-22'),
(577, 'Shreya Gupta', '8283511098', 'shreya.gupta577@example.com', '67, Lake View', 'Bhopal', '2024-12-22'),
(578, 'Vivaan Mishra', '8942189222', 'vivaan.mishra578@example.com', '143, Station Road', 'Ludhiana', '2025-05-26'),
(579, 'Ishaan Kapoor', '7600406558', 'ishaan.kapoor579@example.com', '32, Civil Lines', 'Jaipur', '2024-05-06'),
(580, 'Myra Kumar', '8720485787', 'myra.kumar580@example.com', '96, Vikas Nagar', 'Bareilly', '2024-06-21'),
(581, 'Sahil Das', '7322067505', 'sahil.das581@example.com', '6, Model Town', 'Rampur', '2025-02-08'),
(582, 'Karan Kumar', '8423995953', 'karan.kumar582@example.com', '32, Civil Lines', 'Pune', '2026-08-02'),
(583, 'Arjun Agarwal', '8860392455', 'arjun.agarwal583@example.com', '211, Station Road', 'Ahmedabad', '2026-03-19'),
(584, 'Tanya Sharma', '9934377138', 'tanya.sharma584@example.com', '110, Shastri Nagar', 'Dehradun', '2025-12-25'),
(585, 'Saanvi Agarwal', '8201966146', 'saanvi.agarwal585@example.com', '115, Park Street', 'Rampur', '2024-10-31'),
(586, 'Aditya Chopra', '9649896750', 'aditya.chopra586@example.com', '63, Vikas Nagar', 'Surat', '2025-08-27'),
(587, 'Tanya Malhotra', '9057422183', 'tanya.malhotra587@example.com', '16, Model Town', 'Kolkata', '2025-07-26'),
(588, 'Simran Kumar', '7856664739', 'simran.kumar588@example.com', '165, Park Street', 'Haldwani', '2026-12-12'),
(589, 'Ira Reddy', '7083880626', 'ira.reddy589@example.com', '98, Main Market', 'Kochi', '2026-01-05'),
(590, 'Aditi Reddy', '9081682554', 'aditi.reddy590@example.com', '89, Park Street', 'Kochi', '2026-10-25'),
(591, 'Sneha Mishra', '7772303297', 'sneha.mishra591@example.com', '7, Indira Nagar', 'Rampur', '2025-03-24'),
(592, 'Vivaan Patel', '9025869016', 'vivaan.patel592@example.com', '136, Indira Nagar', 'Mumbai', '2025-04-21'),
(593, 'Ananya Singh', '9821211202', 'ananya.singh593@example.com', '62, Rajendra Nagar', 'Moradabad', '2024-04-24'),
(594, 'Myra Das', '8668262032', 'myra.das594@example.com', '91, Park Street', 'Ludhiana', '2024-12-21'),
(595, 'Diya Mehta', '8365818354', 'diya.mehta595@example.com', '207, Station Road', 'Ahmedabad', '2026-01-04'),
(596, 'Sahil Sharma', '8510463320', 'sahil.sharma596@example.com', '243, Nehru Nagar', 'Patna', '2024-10-18'),
(597, 'Harsh Jain', '9114097693', 'harsh.jain597@example.com', '139, Rajendra Nagar', 'Amritsar', '2024-12-25'),
(598, 'Tanya Gupta', '7241239647', 'tanya.gupta598@example.com', '60, Nehru Nagar', 'Pune', '2025-03-24'),
(599, 'Vivaan Nair', '7002935589', 'vivaan.nair599@example.com', '85, Park Street', 'Bengaluru', '2025-02-16'),
(600, 'Atharv Joshi', '7762184337', 'atharv.joshi600@example.com', '236, Main Market', 'Patna', '2025-10-24'),
(601, 'Arjun Sharma', '9519467229', 'arjun.sharma601@example.com', '181, Park Street', 'Lucknow', '2024-10-17'),
(602, 'Shaurya Nair', '8567189960', 'shaurya.nair602@example.com', '246, Model Town', 'Ludhiana', '2026-02-04'),
(603, 'Rahul Das', '8445518797', 'rahul.das603@example.com', '78, Indira Nagar', 'Jaipur', '2024-10-06'),
(604, 'Ananya Malhotra', '9745626499', 'ananya.malhotra604@example.com', '246, Sector 12', 'Kochi', '2025-10-11'),
(605, 'Diya Reddy', '9635860024', 'diya.reddy605@example.com', '202, Indira Nagar', 'Patna', '2025-04-02'),
(606, 'Sahil Agarwal', '8317795722', 'sahil.agarwal606@example.com', '188, Station Road', 'Dehradun', '2025-08-26'),
(607, 'Atharv Agarwal', '7007721941', 'atharv.agarwal607@example.com', '243, Station Road', 'Ranchi', '2026-03-12'),
(608, 'Harsh Gupta', '9587239638', 'harsh.gupta608@example.com', '82, Park Street', 'Kanpur', '2025-03-28'),
(609, 'Harsh Singh', '7604058666', 'harsh.singh609@example.com', '85, Station Road', 'Bengaluru', '2024-06-08'),
(610, 'Ira Yadav', '7721070971', 'ira.yadav610@example.com', '163, Park Street', 'Gurugram', '2024-06-30'),
(611, 'Pooja Kapoor', '8139078760', 'pooja.kapoor611@example.com', '54, Gandhi Nagar', 'Delhi', '2024-05-18'),
(612, 'Anjali Patel', '7464005062', 'anjali.patel612@example.com', '185, Civil Lines', 'Kochi', '2024-04-08'),
(613, 'Simran Kapoor', '8802396869', 'simran.kapoor613@example.com', '249, Shastri Nagar', 'Ranchi', '2026-04-27'),
(614, 'Tanya Mishra', '9345155074', 'tanya.mishra614@example.com', '97, Model Town', 'Chandigarh', '2026-09-08'),
(615, 'Harsh Mehta', '8938264714', 'harsh.mehta615@example.com', '19, Main Market', 'Kanpur', '2024-03-09'),
(616, 'Riya Sharma', '8121534958', 'riya.sharma616@example.com', '244, Model Town', 'Gurugram', '2024-05-31'),
(617, 'Pooja Agarwal', '7691079537', 'pooja.agarwal617@example.com', '188, Model Town', 'Dehradun', '2024-07-09'),
(618, 'Pooja Chopra', '9073338701', 'pooja.chopra618@example.com', '181, Civil Lines', 'Surat', '2026-06-02'),
(619, 'Ananya Chopra', '7674755608', 'ananya.chopra619@example.com', '14, Model Town', 'Haldwani', '2025-11-09'),
(620, 'Saanvi Jain', '9994437044', 'saanvi.jain620@example.com', '142, Station Road', 'Haldwani', '2025-06-27'),
(621, 'Riya Shah', '7411955771', 'riya.shah621@example.com', '13, Ashok Vihar', 'Moradabad', '2026-10-02'),
(622, 'Kabir Gupta', '7016387764', 'kabir.gupta622@example.com', '110, Model Town', 'Chandigarh', '2025-08-26'),
(623, 'Akash Bansal', '7416555576', 'akash.bansal623@example.com', '7, Gandhi Nagar', 'Bareilly', '2024-12-15'),
(624, 'Riya Verma', '7496107065', 'riya.verma624@example.com', '79, Main Market', 'Bengaluru', '2026-03-25'),
(625, 'Aditi Bansal', '8138185235', 'aditi.bansal625@example.com', '24, Vikas Nagar', 'Bhopal', '2026-03-04'),
(626, 'Diya Yadav', '8586568081', 'diya.yadav626@example.com', '48, Sector 12', 'Dehradun', '2024-04-01'),
(627, 'Priya Kapoor', '8131297865', 'priya.kapoor627@example.com', '58, Lake View', 'Rishikesh', '2025-07-04'),
(628, 'Harsh Gupta', '9991319958', 'harsh.gupta628@example.com', '171, Model Town', 'Lucknow', '2024-06-24'),
(629, 'Anjali Reddy', '9532855799', 'anjali.reddy629@example.com', '59, Green Park', 'Haldwani', '2024-05-04'),
(630, 'Simran Nair', '9300016872', 'simran.nair630@example.com', '176, Lake View', 'Haldwani', '2026-08-30'),
(631, 'Harsh Mehta', '8283560032', 'harsh.mehta631@example.com', '21, Ashok Vihar', 'Bengaluru', '2024-03-12'),
(632, 'Shreya Das', '9454511113', 'shreya.das632@example.com', '174, Nehru Nagar', 'Hyderabad', '2024-10-28'),
(633, 'Shaurya Kapoor', '7717967293', 'shaurya.kapoor633@example.com', '249, Gandhi Nagar', 'Kanpur', '2025-01-29'),
(634, 'Atharv Gupta', '7336590217', 'atharv.gupta634@example.com', '175, Ashok Vihar', 'Haldwani', '2025-02-17'),
(635, 'Kabir Chopra', '8373313591', 'kabir.chopra635@example.com', '234, Station Road', 'Rampur', '2024-05-17'),
(636, 'Krishna Mishra', '8706626708', 'krishna.mishra636@example.com', '142, Indira Nagar', 'Kolkata', '2025-07-19'),
(637, 'Muskan Kapoor', '7053102106', 'muskan.kapoor637@example.com', '202, Station Road', 'Ludhiana', '2026-12-06'),
(638, 'Rohan Singh', '7642708893', 'rohan.singh638@example.com', '38, Nehru Nagar', 'Haldwani', '2024-07-24'),
(639, 'Ishaan Das', '7433750626', 'ishaan.das639@example.com', '202, Rajendra Nagar', 'Chennai', '2025-12-05'),
(640, 'Rohan Patel', '9812291645', 'rohan.patel640@example.com', '125, Nehru Nagar', 'Dehradun', '2026-08-26'),
(641, 'Aditya Agarwal', '8730759996', 'aditya.agarwal641@example.com', '37, Nehru Nagar', 'Rampur', '2026-04-02'),
(642, 'Aditya Mishra', '9965734008', 'aditya.mishra642@example.com', '61, Civil Lines', 'Gurugram', '2026-08-31'),
(643, 'Neha Yadav', '8451123758', 'neha.yadav643@example.com', '210, Main Market', 'Delhi', '2025-09-12'),
(644, 'Kavya Patel', '9111488438', 'kavya.patel644@example.com', '220, Station Road', 'Amritsar', '2024-07-20'),
(645, 'Myra Kumar', '8903145590', 'myra.kumar645@example.com', '199, Lake View', 'Noida', '2025-10-19'),
(646, 'Neha Malhotra', '9772636814', 'neha.malhotra646@example.com', '23, Gandhi Nagar', 'Surat', '2026-06-23'),
(647, 'Saanvi Malhotra', '9080741273', 'saanvi.malhotra647@example.com', '195, Green Park', 'Ranchi', '2026-02-04'),
(648, 'Arjun Nair', '7682781467', 'arjun.nair648@example.com', '17, Rajendra Nagar', 'Kochi', '2026-11-03'),
(649, 'Rahul Kumar', '9251792132', 'rahul.kumar649@example.com', '226, Nehru Nagar', 'Chennai', '2024-02-29'),
(650, 'Diya Jain', '7862114934', 'diya.jain650@example.com', '215, Civil Lines', 'Amritsar', '2025-05-25'),
(651, 'Aditya Kapoor', '8547799171', 'aditya.kapoor651@example.com', '181, Gandhi Nagar', 'Mumbai', '2025-07-15'),
(652, 'Meera Kapoor', '8704854104', 'meera.kapoor652@example.com', '163, Park Street', 'Hyderabad', '2024-09-10'),
(653, 'Vivaan Mehta', '9099323053', 'vivaan.mehta653@example.com', '153, Sector 12', 'Chandigarh', '2024-12-29'),
(654, 'Aditi Das', '8502207340', 'aditi.das654@example.com', '89, Shastri Nagar', 'Kolkata', '2025-06-13'),
(655, 'Krishna Shah', '8660286914', 'krishna.shah655@example.com', '13, Shastri Nagar', 'Delhi', '2025-03-14'),
(656, 'Myra Mehta', '7887902820', 'myra.mehta656@example.com', '69, Vikas Nagar', 'Bhopal', '2026-04-18'),
(657, 'Shreya Sharma', '9930025537', 'shreya.sharma657@example.com', '3, Sector 12', 'Ludhiana', '2024-09-27'),
(658, 'Diya Chopra', '7036351450', 'diya.chopra658@example.com', '58, Rajendra Nagar', 'Kochi', '2025-09-17'),
(659, 'Neha Malhotra', '8497694598', 'neha.malhotra659@example.com', '118, Rajendra Nagar', 'Dehradun', '2025-03-22'),
(660, 'Nikhil Shah', '9236122747', 'nikhil.shah660@example.com', '212, Nehru Nagar', 'Bhopal', '2026-03-24'),
(661, 'Sahil Singh', '9196934660', 'sahil.singh661@example.com', '170, Lake View', 'Delhi', '2026-02-05'),
(662, 'Divya Chopra', '8214087964', 'divya.chopra662@example.com', '77, Vikas Nagar', 'Surat', '2024-08-09'),
(663, 'Aditi Verma', '8187486518', 'aditi.verma663@example.com', '164, Indira Nagar', 'Gurugram', '2025-07-21'),
(664, 'Priya Shah', '7643941414', 'priya.shah664@example.com', '133, Main Market', 'Bareilly', '2025-05-07'),
(665, 'Arjun Chopra', '9836956156', 'arjun.chopra665@example.com', '82, Vikas Nagar', 'Dehradun', '2024-10-13'),
(666, 'Vivaan Bansal', '8114227340', 'vivaan.bansal666@example.com', '233, Ashok Vihar', 'Noida', '2026-04-08'),
(667, 'Simran Gupta', '9456903534', 'simran.gupta667@example.com', '209, Gandhi Nagar', 'Ahmedabad', '2025-12-03'),
(668, 'Myra Reddy', '9043267129', 'myra.reddy668@example.com', '233, Vikas Nagar', 'Indore', '2026-01-04'),
(669, 'Shreya Shah', '7730087155', 'shreya.shah669@example.com', '216, Vikas Nagar', 'Ludhiana', '2025-01-05'),
(670, 'Riya Singh', '7549515893', 'riya.singh670@example.com', '190, Rajendra Nagar', 'Bengaluru', '2025-01-09'),
(671, 'Pooja Verma', '8525930586', 'pooja.verma671@example.com', '58, Station Road', 'Moradabad', '2025-09-20'),
(672, 'Rohan Joshi', '8119093377', 'rohan.joshi672@example.com', '150, Rajendra Nagar', 'Chandigarh', '2026-08-07'),
(673, 'Shaurya Bansal', '9724713263', 'shaurya.bansal673@example.com', '150, Nehru Nagar', 'Mumbai', '2024-05-25'),
(674, 'Aditi Jain', '7514605529', 'aditi.jain674@example.com', '223, Vikas Nagar', 'Hyderabad', '2026-02-20'),
(675, 'Muskan Shah', '7232194392', 'muskan.shah675@example.com', '223, Lake View', 'Haldwani', '2024-11-04'),
(676, 'Atharv Jain', '8757465583', 'atharv.jain676@example.com', '146, Park Street', 'Gurugram', '2026-07-26'),
(677, 'Kabir Joshi', '7774626412', 'kabir.joshi677@example.com', '200, Model Town', 'Ludhiana', '2026-09-25'),
(678, 'Pooja Agarwal', '9725152347', 'pooja.agarwal678@example.com', '15, Civil Lines', 'Gurugram', '2026-07-14'),
(679, 'Neha Jain', '7724156214', 'neha.jain679@example.com', '148, Main Market', 'Chennai', '2024-11-20'),
(680, 'Tanya Verma', '9639170397', 'tanya.verma680@example.com', '112, Vikas Nagar', 'Lucknow', '2026-05-29'),
(681, 'Rahul Malhotra', '8646331504', 'rahul.malhotra681@example.com', '2, Civil Lines', 'Bengaluru', '2025-02-12'),
(682, 'Meera Sharma', '9280772748', 'meera.sharma682@example.com', '49, Civil Lines', 'Gurugram', '2024-01-09'),
(683, 'Ira Mehta', '8478971008', 'ira.mehta683@example.com', '80, Shastri Nagar', 'Patna', '2024-07-29'),
(684, 'Simran Nair', '8314754322', 'simran.nair684@example.com', '43, Model Town', 'Ahmedabad', '2024-04-03'),
(685, 'Kavya Shah', '9234621711', 'kavya.shah685@example.com', '153, Green Park', 'Rishikesh', '2025-11-22'),
(686, 'Vivek Kumar', '9105301413', 'vivek.kumar686@example.com', '92, Main Market', 'Gurugram', '2025-01-20'),
(687, 'Ananya Mishra', '7981049082', 'ananya.mishra687@example.com', '58, Station Road', 'Delhi', '2024-09-25'),
(688, 'Saanvi Sharma', '9167384632', 'saanvi.sharma688@example.com', '44, Model Town', 'Ahmedabad', '2026-01-20'),
(689, 'Aditya Mishra', '8098606132', 'aditya.mishra689@example.com', '198, Green Park', 'Indore', '2024-04-09'),
(690, 'Akash Gupta', '7464343720', 'akash.gupta690@example.com', '168, Lake View', 'Bhopal', '2024-02-10'),
(691, 'Arjun Singh', '8908315331', 'arjun.singh691@example.com', '98, Model Town', 'Haldwani', '2025-06-01'),
(692, 'Aditi Kumar', '9985827033', 'aditi.kumar692@example.com', '176, Vikas Nagar', 'Bareilly', '2024-01-20'),
(693, 'Kavya Malhotra', '7433705141', 'kavya.malhotra693@example.com', '170, Green Park', 'Bhopal', '2025-07-06'),
(694, 'Komal Chopra', '7589112843', 'komal.chopra694@example.com', '108, Lake View', 'Patna', '2024-08-02'),
(695, 'Shreya Chopra', '8214216328', 'shreya.chopra695@example.com', '30, Main Market', 'Jaipur', '2024-08-05'),
(696, 'Tanya Jain', '7857917067', 'tanya.jain696@example.com', '200, Rajendra Nagar', 'Surat', '2026-12-07'),
(697, 'Aadhya Yadav', '8759889613', 'aadhya.yadav697@example.com', '76, Shastri Nagar', 'Patna', '2024-03-21'),
(698, 'Divya Bansal', '9955813290', 'divya.bansal698@example.com', '239, Sector 12', 'Bareilly', '2025-11-08'),
(699, 'Ira Sharma', '9884642366', 'ira.sharma699@example.com', '23, Park Street', 'Delhi', '2024-08-14'),
(700, 'Harsh Bansal', '7386902139', 'harsh.bansal700@example.com', '200, Green Park', 'Lucknow', '2024-06-02'),
(701, 'Ishaan Patel', '7992825867', 'ishaan.patel701@example.com', '117, Rajendra Nagar', 'Indore', '2025-06-24'),
(702, 'Nikhil Gupta', '7750338556', 'nikhil.gupta702@example.com', '224, Civil Lines', 'Jaipur', '2025-08-18'),
(703, 'Meera Joshi', '7497791242', 'meera.joshi703@example.com', '25, Lake View', 'Haldwani', '2024-04-03'),
(704, 'Aarav Kumar', '9779696951', 'aarav.kumar704@example.com', '44, Indira Nagar', 'Bhopal', '2026-01-02'),
(705, 'Karan Chopra', '7399222877', 'karan.chopra705@example.com', '96, Lake View', 'Rampur', '2025-12-02'),
(706, 'Diya Singh', '8719061621', 'diya.singh706@example.com', '247, Sector 12', 'Dehradun', '2025-07-10'),
(707, 'Simran Bansal', '8811358735', 'simran.bansal707@example.com', '167, Park Street', 'Kochi', '2024-12-07'),
(708, 'Shaurya Kumar', '7251884343', 'shaurya.kumar708@example.com', '242, Lake View', 'Patna', '2024-11-22'),
(709, 'Ishaan Malhotra', '9073072687', 'ishaan.malhotra709@example.com', '206, Nehru Nagar', 'Ahmedabad', '2026-06-16'),
(710, 'Diya Chopra', '8540170604', 'diya.chopra710@example.com', '157, Civil Lines', 'Dehradun', '2024-09-24'),
(711, 'Aditi Bansal', '8766452453', 'aditi.bansal711@example.com', '113, Civil Lines', 'Jaipur', '2024-05-09'),
(712, 'Priya Joshi', '9911682538', 'priya.joshi712@example.com', '135, Main Market', 'Delhi', '2025-04-03'),
(713, 'Pooja Nair', '9955975343', 'pooja.nair713@example.com', '180, Nehru Nagar', 'Hyderabad', '2024-07-14'),
(714, 'Vivek Mehta', '8484982750', 'vivek.mehta714@example.com', '170, Vikas Nagar', 'Bengaluru', '2026-02-27'),
(715, 'Kabir Reddy', '7234359689', 'kabir.reddy715@example.com', '3, Vikas Nagar', 'Surat', '2024-11-17'),
(716, 'Shreya Bansal', '9129594795', 'shreya.bansal716@example.com', '223, Shastri Nagar', 'Ludhiana', '2024-06-02'),
(717, 'Tanya Joshi', '8421182517', 'tanya.joshi717@example.com', '249, Rajendra Nagar', 'Moradabad', '2024-04-13'),
(718, 'Shreya Mehta', '9763026830', 'shreya.mehta718@example.com', '97, Ashok Vihar', 'Kolkata', '2025-04-26'),
(719, 'Krishna Kapoor', '9461166285', 'krishna.kapoor719@example.com', '115, Model Town', 'Rishikesh', '2026-10-17'),
(720, 'Karan Joshi', '9136202250', 'karan.joshi720@example.com', '191, Vikas Nagar', 'Jaipur', '2024-02-06'),
(721, 'Ishaan Mishra', '7153896961', 'ishaan.mishra721@example.com', '143, Green Park', 'Haldwani', '2024-01-01'),
(722, 'Krishna Chopra', '9738205384', 'krishna.chopra722@example.com', '78, Park Street', 'Surat', '2026-11-07'),
(723, 'Divya Jain', '9883960470', 'divya.jain723@example.com', '117, Indira Nagar', 'Indore', '2026-01-14'),
(724, 'Arjun Mehta', '8951890759', 'arjun.mehta724@example.com', '85, Green Park', 'Ludhiana', '2026-08-26'),
(725, 'Meera Kapoor', '7418488804', 'meera.kapoor725@example.com', '195, Vikas Nagar', 'Jaipur', '2025-03-30'),
(726, 'Aarav Joshi', '9721554031', 'aarav.joshi726@example.com', '247, Main Market', 'Chandigarh', '2025-08-20'),
(727, 'Divya Nair', '7456650521', 'divya.nair727@example.com', '12, Park Street', 'Chandigarh', '2024-12-02'),
(728, 'Tanya Kumar', '8757546829', 'tanya.kumar728@example.com', '28, Rajendra Nagar', 'Amritsar', '2025-02-05'),
(729, 'Aadhya Singh', '8687477596', 'aadhya.singh729@example.com', '56, Sector 12', 'Ludhiana', '2025-01-25'),
(730, 'Pooja Singh', '8780136605', 'pooja.singh730@example.com', '12, Park Street', 'Chennai', '2024-09-09'),
(731, 'Karan Kapoor', '9531093634', 'karan.kapoor731@example.com', '245, Green Park', 'Bhopal', '2024-10-02'),
(732, 'Tanya Sharma', '7208613457', 'tanya.sharma732@example.com', '142, Park Street', 'Hyderabad', '2026-06-05'),
(733, 'Sahil Bansal', '7761078677', 'sahil.bansal733@example.com', '178, Nehru Nagar', 'Hyderabad', '2024-12-21'),
(734, 'Atharv Singh', '9824034657', 'atharv.singh734@example.com', '154, Nehru Nagar', 'Dehradun', '2025-10-21'),
(735, 'Shreya Mishra', '9615607979', 'shreya.mishra735@example.com', '235, Station Road', 'Haldwani', '2025-05-23'),
(736, 'Neha Mishra', '8263465731', 'neha.mishra736@example.com', '116, Main Market', 'Gurugram', '2024-09-30'),
(737, 'Atharv Malhotra', '9200288670', 'atharv.malhotra737@example.com', '77, Lake View', 'Surat', '2025-10-04'),
(738, 'Divya Jain', '7900709165', 'divya.jain738@example.com', '160, Station Road', 'Bareilly', '2025-08-18'),
(739, 'Anjali Kumar', '9792099745', 'anjali.kumar739@example.com', '250, Shastri Nagar', 'Patna', '2026-10-28'),
(740, 'Payal Joshi', '7495661785', 'payal.joshi740@example.com', '195, Indira Nagar', 'Patna', '2026-09-10'),
(741, 'Sahil Das', '8793054056', 'sahil.das741@example.com', '173, Station Road', 'Bhopal', '2025-08-08'),
(742, 'Vivek Sharma', '7457287198', 'vivek.sharma742@example.com', '7, Ashok Vihar', 'Hyderabad', '2024-10-24'),
(743, 'Arjun Gupta', '8146662918', 'arjun.gupta743@example.com', '193, Main Market', 'Bareilly', '2024-11-25'),
(744, 'Riya Patel', '7266428954', 'riya.patel744@example.com', '177, Main Market', 'Lucknow', '2025-08-27'),
(745, 'Saanvi Reddy', '8540529329', 'saanvi.reddy745@example.com', '209, Sector 12', 'Mumbai', '2024-07-28'),
(746, 'Komal Reddy', '7963392891', 'komal.reddy746@example.com', '191, Vikas Nagar', 'Ludhiana', '2026-03-07'),
(747, 'Ira Nair', '9989849148', 'ira.nair747@example.com', '74, Station Road', 'Kochi', '2024-04-06'),
(748, 'Simran Mishra', '9942691532', 'simran.mishra748@example.com', '81, Green Park', 'Haldwani', '2024-04-20'),
(749, 'Aarav Patel', '9665292162', 'aarav.patel749@example.com', '223, Main Market', 'Bareilly', '2026-06-26'),
(750, 'Myra Yadav', '9527095794', 'myra.yadav750@example.com', '140, Station Road', 'Chennai', '2025-02-06'),
(751, 'Aadhya Shah', '7762038402', 'aadhya.shah751@example.com', '175, Model Town', 'Rishikesh', '2025-01-17'),
(752, 'Diya Nair', '8620054076', 'diya.nair752@example.com', '11, Ashok Vihar', 'Jaipur', '2025-07-25'),
(753, 'Divya Patel', '7691184145', 'divya.patel753@example.com', '150, Lake View', 'Lucknow', '2025-06-06'),
(754, 'Aarav Joshi', '7664885408', 'aarav.joshi754@example.com', '11, Shastri Nagar', 'Rishikesh', '2025-10-22'),
(755, 'Akash Gupta', '9685929361', 'akash.gupta755@example.com', '158, Lake View', 'Chennai', '2025-09-08'),
(756, 'Tanya Das', '8537965898', 'tanya.das756@example.com', '19, Main Market', 'Kolkata', '2025-10-12'),
(757, 'Muskan Mehta', '9235986982', 'muskan.mehta757@example.com', '18, Main Market', 'Kanpur', '2026-10-31'),
(758, 'Ananya Malhotra', '9306551869', 'ananya.malhotra758@example.com', '104, Model Town', 'Kolkata', '2025-12-16'),
(759, 'Myra Jain', '8425428846', 'myra.jain759@example.com', '85, Indira Nagar', 'Bhopal', '2025-08-24'),
(760, 'Saanvi Chopra', '9039496086', 'saanvi.chopra760@example.com', '144, Lake View', 'Hyderabad', '2024-01-19'),
(761, 'Shaurya Yadav', '8032286260', 'shaurya.yadav761@example.com', '232, Vikas Nagar', 'Rishikesh', '2025-05-14'),
(762, 'Aditya Joshi', '7486937758', 'aditya.joshi762@example.com', '99, Rajendra Nagar', 'Dehradun', '2025-08-02'),
(763, 'Vivaan Nair', '8610432533', 'vivaan.nair763@example.com', '132, Main Market', 'Amritsar', '2026-11-07'),
(764, 'Karan Bansal', '8273174184', 'karan.bansal764@example.com', '230, Vikas Nagar', 'Mumbai', '2025-01-29'),
(765, 'Sneha Nair', '7412129737', 'sneha.nair765@example.com', '43, Main Market', 'Pune', '2024-01-16'),
(766, 'Reyansh Jain', '9703744107', 'reyansh.jain766@example.com', '199, Gandhi Nagar', 'Bhopal', '2026-05-18'),
(767, 'Ishaan Jain', '8869331955', 'ishaan.jain767@example.com', '166, Lake View', 'Kolkata', '2024-05-27'),
(768, 'Kabir Sharma', '8424706705', 'kabir.sharma768@example.com', '10, Model Town', 'Rishikesh', '2024-05-30'),
(769, 'Arjun Agarwal', '8081936639', 'arjun.agarwal769@example.com', '143, Model Town', 'Kochi', '2025-04-11'),
(770, 'Priya Malhotra', '8937569973', 'priya.malhotra770@example.com', '162, Ashok Vihar', 'Dehradun', '2026-06-05'),
(771, 'Sneha Sharma', '9891796055', 'sneha.sharma771@example.com', '31, Green Park', 'Dehradun', '2024-01-13'),
(772, 'Komal Verma', '9515167269', 'komal.verma772@example.com', '12, Station Road', 'Chennai', '2024-05-28'),
(773, 'Anjali Nair', '8244838690', 'anjali.nair773@example.com', '202, Vikas Nagar', 'Jaipur', '2025-09-09'),
(774, 'Akash Verma', '8879804739', 'akash.verma774@example.com', '98, Ashok Vihar', 'Noida', '2024-03-04'),
(775, 'Aditi Agarwal', '7944316108', 'aditi.agarwal775@example.com', '35, Station Road', 'Kolkata', '2026-03-11'),
(776, 'Payal Shah', '7618799724', 'payal.shah776@example.com', '77, Vikas Nagar', 'Indore', '2026-02-03'),
(777, 'Aarav Reddy', '9384006407', 'aarav.reddy777@example.com', '37, Model Town', 'Ludhiana', '2024-03-26'),
(778, 'Aarav Das', '8692568000', 'aarav.das778@example.com', '138, Green Park', 'Surat', '2024-06-23'),
(779, 'Kavya Jain', '8476831585', 'kavya.jain779@example.com', '55, Ashok Vihar', 'Ranchi', '2026-11-15'),
(780, 'Kabir Agarwal', '7948277118', 'kabir.agarwal780@example.com', '158, Lake View', 'Kanpur', '2025-06-01'),
(781, 'Aadhya Singh', '9881828165', 'aadhya.singh781@example.com', '205, Nehru Nagar', 'Kanpur', '2024-04-21'),
(782, 'Divya Kapoor', '9360791536', 'divya.kapoor782@example.com', '19, Rajendra Nagar', 'Indore', '2024-05-17'),
(783, 'Priya Singh', '9493639344', 'priya.singh783@example.com', '125, Indira Nagar', 'Bareilly', '2026-01-01'),
(784, 'Atharv Mehta', '8224654701', 'atharv.mehta784@example.com', '159, Model Town', 'Jaipur', '2025-01-31'),
(785, 'Sneha Bansal', '8410235649', 'sneha.bansal785@example.com', '158, Vikas Nagar', 'Rishikesh', '2025-09-18'),
(786, 'Sahil Kumar', '9434653305', 'sahil.kumar786@example.com', '94, Main Market', 'Ahmedabad', '2025-10-09'),
(787, 'Vivek Agarwal', '8345247256', 'vivek.agarwal787@example.com', '64, Main Market', 'Delhi', '2025-03-29'),
(788, 'Vivek Patel', '8543980627', 'vivek.patel788@example.com', '35, Vikas Nagar', 'Amritsar', '2025-11-10'),
(789, 'Aditi Kapoor', '8540783437', 'aditi.kapoor789@example.com', '199, Rajendra Nagar', 'Rishikesh', '2026-09-24'),
(790, 'Divya Singh', '9772623033', 'divya.singh790@example.com', '156, Model Town', 'Kanpur', '2025-07-28'),
(791, 'Atharv Reddy', '8130584220', 'atharv.reddy791@example.com', '188, Park Street', 'Bareilly', '2024-06-05'),
(792, 'Reyansh Sharma', '9178314265', 'reyansh.sharma792@example.com', '162, Civil Lines', 'Ludhiana', '2026-04-09'),
(793, 'Sahil Jain', '9369078206', 'sahil.jain793@example.com', '67, Green Park', 'Mumbai', '2026-08-24'),
(794, 'Kabir Yadav', '7959094724', 'kabir.yadav794@example.com', '229, Main Market', 'Dehradun', '2025-08-18'),
(795, 'Atharv Kapoor', '9192202822', 'atharv.kapoor795@example.com', '24, Ashok Vihar', 'Hyderabad', '2026-01-15'),
(796, 'Shreya Sharma', '8025985237', 'shreya.sharma796@example.com', '218, Main Market', 'Bhopal', '2024-12-05'),
(797, 'Shreya Kumar', '7683855081', 'shreya.kumar797@example.com', '46, Nehru Nagar', 'Rishikesh', '2024-10-26'),
(798, 'Aditi Yadav', '7939820934', 'aditi.yadav798@example.com', '195, Sector 12', 'Mumbai', '2025-04-19'),
(799, 'Reyansh Patel', '8005102559', 'reyansh.patel799@example.com', '11, Vikas Nagar', 'Chandigarh', '2025-02-27'),
(800, 'Muskan Yadav', '9017235435', 'muskan.yadav800@example.com', '235, Sector 12', 'Dehradun', '2024-04-05'),
(801, 'Aditya Joshi', '9239279558', 'aditya.joshi801@example.com', '163, Lake View', 'Jaipur', '2025-07-14'),
(802, 'Priya Das', '9448819206', 'priya.das802@example.com', '45, Ashok Vihar', 'Kolkata', '2026-02-14'),
(803, 'Meera Das', '7334309386', 'meera.das803@example.com', '133, Rajendra Nagar', 'Indore', '2026-02-09'),
(804, 'Myra Nair', '8515685383', 'myra.nair804@example.com', '210, Lake View', 'Dehradun', '2025-12-07'),
(805, 'Tanya Bansal', '7028336833', 'tanya.bansal805@example.com', '129, Park Street', 'Surat', '2024-10-11'),
(806, 'Karan Agarwal', '7331091398', 'karan.agarwal806@example.com', '132, Vikas Nagar', 'Moradabad', '2025-07-29'),
(807, 'Saanvi Kumar', '7675844672', 'saanvi.kumar807@example.com', '93, Nehru Nagar', 'Kanpur', '2024-08-30'),
(808, 'Myra Malhotra', '8418304567', 'myra.malhotra808@example.com', '185, Model Town', 'Kochi', '2026-09-13'),
(809, 'Aditi Bansal', '9537427612', 'aditi.bansal809@example.com', '42, Vikas Nagar', 'Bareilly', '2026-04-21'),
(810, 'Vivaan Mehta', '7549262370', 'vivaan.mehta810@example.com', '147, Nehru Nagar', 'Mumbai', '2024-11-25'),
(811, 'Atharv Nair', '9457877922', 'atharv.nair811@example.com', '38, Civil Lines', 'Mumbai', '2024-12-06'),
(812, 'Priya Agarwal', '8741421625', 'priya.agarwal812@example.com', '154, Nehru Nagar', 'Hyderabad', '2024-02-08'),
(813, 'Riya Verma', '8929313730', 'riya.verma813@example.com', '156, Sector 12', 'Bareilly', '2026-09-13'),
(814, 'Ananya Mehta', '8764230206', 'ananya.mehta814@example.com', '154, Shastri Nagar', 'Amritsar', '2025-01-07'),
(815, 'Komal Nair', '7720359227', 'komal.nair815@example.com', '186, Vikas Nagar', 'Rampur', '2025-12-02'),
(816, 'Nikhil Chopra', '7295678014', 'nikhil.chopra816@example.com', '59, Ashok Vihar', 'Ahmedabad', '2026-02-28'),
(817, 'Atharv Singh', '7869080406', 'atharv.singh817@example.com', '134, Lake View', 'Delhi', '2026-10-29'),
(818, 'Rohan Kumar', '7413599241', 'rohan.kumar818@example.com', '46, Sector 12', 'Surat', '2024-03-20'),
(819, 'Payal Nair', '7504729135', 'payal.nair819@example.com', '24, Sector 12', 'Chennai', '2024-09-23'),
(820, 'Akash Reddy', '7005154842', 'akash.reddy820@example.com', '230, Main Market', 'Amritsar', '2026-06-02'),
(821, 'Muskan Malhotra', '7186566008', 'muskan.malhotra821@example.com', '179, Green Park', 'Chandigarh', '2026-05-28'),
(822, 'Myra Bansal', '8637398296', 'myra.bansal822@example.com', '90, Nehru Nagar', 'Kochi', '2024-07-19'),
(823, 'Vivek Kumar', '9049305985', 'vivek.kumar823@example.com', '197, Gandhi Nagar', 'Rampur', '2024-06-20'),
(824, 'Riya Chopra', '8755124229', 'riya.chopra824@example.com', '66, Gandhi Nagar', 'Kolkata', '2024-01-12'),
(825, 'Aarav Das', '7506070001', 'aarav.das825@example.com', '134, Civil Lines', 'Hyderabad', '2026-02-07'),
(826, 'Saanvi Joshi', '8555936898', 'saanvi.joshi826@example.com', '28, Shastri Nagar', 'Haldwani', '2026-05-22'),
(827, 'Sahil Patel', '9302552969', 'sahil.patel827@example.com', '109, Nehru Nagar', 'Rampur', '2026-01-18'),
(828, 'Komal Patel', '8707052548', 'komal.patel828@example.com', '194, Gandhi Nagar', 'Bhopal', '2026-04-26'),
(829, 'Divya Reddy', '7767594840', 'divya.reddy829@example.com', '95, Green Park', 'Bengaluru', '2026-09-17'),
(830, 'Priya Shah', '8478999069', 'priya.shah830@example.com', '199, Station Road', 'Ahmedabad', '2026-03-26'),
(831, 'Atharv Singh', '7986860232', 'atharv.singh831@example.com', '115, Main Market', 'Ranchi', '2024-11-27'),
(832, 'Ishaan Jain', '8720395994', 'ishaan.jain832@example.com', '202, Indira Nagar', 'Hyderabad', '2024-04-16'),
(833, 'Ananya Mishra', '7022723101', 'ananya.mishra833@example.com', '206, Model Town', 'Indore', '2024-10-24'),
(834, 'Aditi Chopra', '7378561387', 'aditi.chopra834@example.com', '17, Rajendra Nagar', 'Haldwani', '2025-03-30'),
(835, 'Meera Verma', '7162157936', 'meera.verma835@example.com', '186, Ashok Vihar', 'Surat', '2026-03-31'),
(836, 'Komal Nair', '9566125120', 'komal.nair836@example.com', '15, Main Market', 'Noida', '2024-12-24'),
(837, 'Tanya Kapoor', '7866326003', 'tanya.kapoor837@example.com', '218, Vikas Nagar', 'Delhi', '2026-11-27'),
(838, 'Riya Jain', '9574896934', 'riya.jain838@example.com', '131, Green Park', 'Mumbai', '2025-04-19'),
(839, 'Komal Agarwal', '7154881394', 'komal.agarwal839@example.com', '93, Gandhi Nagar', 'Bhopal', '2024-01-01'),
(840, 'Ananya Verma', '8715554644', 'ananya.verma840@example.com', '91, Vikas Nagar', 'Rampur', '2026-03-20'),
(841, 'Rahul Das', '9223687972', 'rahul.das841@example.com', '4, Station Road', 'Bareilly', '2024-05-20'),
(842, 'Krishna Reddy', '9401375748', 'krishna.reddy842@example.com', '235, Nehru Nagar', 'Noida', '2025-12-13'),
(843, 'Anjali Patel', '9604310993', 'anjali.patel843@example.com', '247, Gandhi Nagar', 'Moradabad', '2026-07-20'),
(844, 'Rahul Das', '8121448210', 'rahul.das844@example.com', '45, Ashok Vihar', 'Delhi', '2026-11-02'),
(845, 'Ishaan Reddy', '9161095131', 'ishaan.reddy845@example.com', '76, Indira Nagar', 'Pune', '2024-08-27'),
(846, 'Shreya Patel', '9469150409', 'shreya.patel846@example.com', '65, Station Road', 'Kolkata', '2026-06-25'),
(847, 'Simran Das', '8044850685', 'simran.das847@example.com', '194, Indira Nagar', 'Bengaluru', '2026-07-28'),
(848, 'Nikhil Das', '7117470362', 'nikhil.das848@example.com', '124, Model Town', 'Ludhiana', '2025-06-12'),
(849, 'Reyansh Mishra', '7946534877', 'reyansh.mishra849@example.com', '174, Station Road', 'Indore', '2025-04-15'),
(850, 'Sneha Malhotra', '9218368729', 'sneha.malhotra850@example.com', '138, Civil Lines', 'Chandigarh', '2025-06-23'),
(851, 'Ira Shah', '8713394023', 'ira.shah851@example.com', '173, Station Road', 'Pune', '2025-12-01'),
(852, 'Reyansh Reddy', '9046790105', 'reyansh.reddy852@example.com', '81, Indira Nagar', 'Kanpur', '2025-03-23'),
(853, 'Harsh Patel', '9933923529', 'harsh.patel853@example.com', '239, Park Street', 'Kanpur', '2025-01-24'),
(854, 'Tanya Jain', '8039624809', 'tanya.jain854@example.com', '224, Rajendra Nagar', 'Moradabad', '2025-02-27'),
(855, 'Myra Jain', '8072433719', 'myra.jain855@example.com', '215, Nehru Nagar', 'Amritsar', '2025-12-30'),
(856, 'Kabir Singh', '7337101561', 'kabir.singh856@example.com', '174, Vikas Nagar', 'Jaipur', '2026-10-05'),
(857, 'Komal Sharma', '9325612900', 'komal.sharma857@example.com', '246, Civil Lines', 'Chennai', '2026-09-14'),
(858, 'Meera Chopra', '9114585794', 'meera.chopra858@example.com', '230, Park Street', 'Gurugram', '2025-07-16'),
(859, 'Tanya Agarwal', '9195302260', 'tanya.agarwal859@example.com', '72, Ashok Vihar', 'Chennai', '2025-03-30'),
(860, 'Harsh Kumar', '9258016513', 'harsh.kumar860@example.com', '205, Ashok Vihar', 'Mumbai', '2026-09-06'),
(861, 'Payal Gupta', '8491594744', 'payal.gupta861@example.com', '101, Lake View', 'Hyderabad', '2024-12-23'),
(862, 'Nikhil Singh', '9225674121', 'nikhil.singh862@example.com', '118, Indira Nagar', 'Patna', '2024-01-18'),
(863, 'Aarav Jain', '9495411322', 'aarav.jain863@example.com', '26, Indira Nagar', 'Dehradun', '2026-01-10'),
(864, 'Komal Patel', '9356061869', 'komal.patel864@example.com', '68, Gandhi Nagar', 'Kanpur', '2025-07-05'),
(865, 'Aditi Chopra', '8571632270', 'aditi.chopra865@example.com', '48, Sector 12', 'Gurugram', '2026-05-18'),
(866, 'Saanvi Malhotra', '8599057680', 'saanvi.malhotra866@example.com', '94, Lake View', 'Patna', '2026-03-31'),
(867, 'Neha Kapoor', '9454186065', 'neha.kapoor867@example.com', '34, Nehru Nagar', 'Kanpur', '2025-04-13'),
(868, 'Ishaan Patel', '8012775490', 'ishaan.patel868@example.com', '143, Ashok Vihar', 'Kochi', '2026-02-19'),
(869, 'Aadhya Kumar', '7642304025', 'aadhya.kumar869@example.com', '122, Main Market', 'Kochi', '2024-01-20'),
(870, 'Diya Malhotra', '7577551466', 'diya.malhotra870@example.com', '229, Lake View', 'Bengaluru', '2026-11-24'),
(871, 'Payal Joshi', '9090017854', 'payal.joshi871@example.com', '77, Rajendra Nagar', 'Kochi', '2024-04-07'),
(872, 'Rahul Singh', '7701548051', 'rahul.singh872@example.com', '16, Gandhi Nagar', 'Patna', '2025-06-04'),
(873, 'Aditi Singh', '8437338886', 'aditi.singh873@example.com', '67, Indira Nagar', 'Rishikesh', '2026-01-07'),
(874, 'Divya Reddy', '8106876746', 'divya.reddy874@example.com', '89, Civil Lines', 'Kochi', '2026-04-23'),
(875, 'Shaurya Yadav', '9918798987', 'shaurya.yadav875@example.com', '247, Nehru Nagar', 'Ludhiana', '2025-02-11'),
(876, 'Harsh Das', '9787996193', 'harsh.das876@example.com', '138, Shastri Nagar', 'Indore', '2025-08-05'),
(877, 'Anjali Joshi', '9192342557', 'anjali.joshi877@example.com', '125, Main Market', 'Bhopal', '2026-07-04'),
(878, 'Krishna Mishra', '8230609389', 'krishna.mishra878@example.com', '119, Vikas Nagar', 'Surat', '2024-10-23'),
(879, 'Ananya Joshi', '9711298634', 'ananya.joshi879@example.com', '157, Nehru Nagar', 'Haldwani', '2026-04-08'),
(880, 'Reyansh Verma', '8475860255', 'reyansh.verma880@example.com', '59, Indira Nagar', 'Kanpur', '2025-10-10'),
(881, 'Riya Patel', '9768726167', 'riya.patel881@example.com', '102, Rajendra Nagar', 'Surat', '2026-06-30'),
(882, 'Meera Das', '8933975047', 'meera.das882@example.com', '106, Shastri Nagar', 'Hyderabad', '2025-01-11'),
(883, 'Vivaan Kumar', '8007716123', 'vivaan.kumar883@example.com', '170, Rajendra Nagar', 'Ranchi', '2024-06-12'),
(884, 'Saanvi Agarwal', '7442421654', 'saanvi.agarwal884@example.com', '25, Model Town', 'Dehradun', '2026-08-27'),
(885, 'Divya Gupta', '8705155784', 'divya.gupta885@example.com', '135, Main Market', 'Delhi', '2024-06-19'),
(886, 'Ishaan Patel', '7666898313', 'ishaan.patel886@example.com', '22, Vikas Nagar', 'Surat', '2026-03-09'),
(887, 'Kavya Mehta', '8220523522', 'kavya.mehta887@example.com', '114, Vikas Nagar', 'Moradabad', '2024-09-15'),
(888, 'Atharv Nair', '7732755730', 'atharv.nair888@example.com', '8, Civil Lines', 'Amritsar', '2025-12-31'),
(889, 'Sneha Bansal', '9321791292', 'sneha.bansal889@example.com', '240, Rajendra Nagar', 'Rishikesh', '2026-06-30'),
(890, 'Atharv Reddy', '9537599506', 'atharv.reddy890@example.com', '153, Sector 12', 'Kanpur', '2026-06-09'),
(891, 'Muskan Reddy', '8491076495', 'muskan.reddy891@example.com', '124, Green Park', 'Noida', '2025-04-10'),
(892, 'Krishna Kapoor', '8571027407', 'krishna.kapoor892@example.com', '106, Rajendra Nagar', 'Noida', '2024-11-14'),
(893, 'Kavya Sharma', '9247626139', 'kavya.sharma893@example.com', '209, Main Market', 'Delhi', '2024-10-06'),
(894, 'Anjali Shah', '9298232225', 'anjali.shah894@example.com', '3, Station Road', 'Bengaluru', '2026-10-04'),
(895, 'Aditi Shah', '8848705588', 'aditi.shah895@example.com', '205, Rajendra Nagar', 'Delhi', '2025-04-18'),
(896, 'Aarav Reddy', '7809906184', 'aarav.reddy896@example.com', '106, Park Street', 'Chandigarh', '2026-06-14'),
(897, 'Rahul Mehta', '9774509349', 'rahul.mehta897@example.com', '100, Lake View', 'Kanpur', '2026-02-13'),
(898, 'Myra Patel', '8813504336', 'myra.patel898@example.com', '161, Gandhi Nagar', 'Pune', '2026-11-24'),
(899, 'Komal Patel', '9785101763', 'komal.patel899@example.com', '191, Green Park', 'Noida', '2025-07-04'),
(900, 'Rohan Jain', '7294050451', 'rohan.jain900@example.com', '47, Shastri Nagar', 'Ludhiana', '2025-08-16'),
(901, 'Shaurya Kapoor', '8944620470', 'shaurya.kapoor901@example.com', '70, Station Road', 'Surat', '2026-10-04'),
(902, 'Aadhya Joshi', '7653476296', 'aadhya.joshi902@example.com', '13, Green Park', 'Delhi', '2024-02-15'),
(903, 'Diya Singh', '8156184315', 'diya.singh903@example.com', '33, Station Road', 'Noida', '2026-06-16'),
(904, 'Aarav Mehta', '7647181551', 'aarav.mehta904@example.com', '4, Sector 12', 'Pune', '2025-03-20'),
(905, 'Pooja Malhotra', '9140593461', 'pooja.malhotra905@example.com', '96, Sector 12', 'Noida', '2024-03-05'),
(906, 'Pooja Verma', '7627442454', 'pooja.verma906@example.com', '15, Rajendra Nagar', 'Amritsar', '2026-03-14'),
(907, 'Reyansh Reddy', '7779982123', 'reyansh.reddy907@example.com', '50, Park Street', 'Bengaluru', '2025-05-27'),
(908, 'Simran Sharma', '8069285207', 'simran.sharma908@example.com', '99, Main Market', 'Jaipur', '2026-06-26'),
(909, 'Ira Gupta', '8979269680', 'ira.gupta909@example.com', '189, Main Market', 'Bareilly', '2024-07-11'),
(910, 'Muskan Jain', '8671270375', 'muskan.jain910@example.com', '175, Rajendra Nagar', 'Bengaluru', '2025-10-23'),
(911, 'Ananya Gupta', '9360427902', 'ananya.gupta911@example.com', '134, Model Town', 'Ranchi', '2025-06-02'),
(912, 'Aditi Shah', '8548020689', 'aditi.shah912@example.com', '228, Civil Lines', 'Bareilly', '2025-03-22'),
(913, 'Shaurya Mehta', '8864710094', 'shaurya.mehta913@example.com', '84, Civil Lines', 'Indore', '2024-12-08'),
(914, 'Neha Das', '8699983711', 'neha.das914@example.com', '203, Gandhi Nagar', 'Jaipur', '2024-01-19'),
(915, 'Aditya Das', '9966754731', 'aditya.das915@example.com', '122, Station Road', 'Kochi', '2024-11-13'),
(916, 'Meera Verma', '7677309706', 'meera.verma916@example.com', '128, Model Town', 'Moradabad', '2025-11-24'),
(917, 'Arjun Gupta', '9768428107', 'arjun.gupta917@example.com', '40, Station Road', 'Chandigarh', '2024-08-07'),
(918, 'Atharv Bansal', '8360386030', 'atharv.bansal918@example.com', '143, Main Market', 'Moradabad', '2025-12-12'),
(919, 'Karan Jain', '9960306120', 'karan.jain919@example.com', '97, Indira Nagar', 'Delhi', '2024-10-02'),
(920, 'Priya Gupta', '8879048201', 'priya.gupta920@example.com', '144, Rajendra Nagar', 'Bengaluru', '2026-09-30'),
(921, 'Aadhya Das', '9334832473', 'aadhya.das921@example.com', '90, Indira Nagar', 'Kanpur', '2026-08-17'),
(922, 'Neha Chopra', '9381646593', 'neha.chopra922@example.com', '42, Model Town', 'Ludhiana', '2024-11-13'),
(923, 'Karan Shah', '8131076509', 'karan.shah923@example.com', '139, Indira Nagar', 'Amritsar', '2026-07-18'),
(924, 'Aarav Nair', '7796863703', 'aarav.nair924@example.com', '227, Civil Lines', 'Dehradun', '2026-01-15'),
(925, 'Komal Mehta', '7272050780', 'komal.mehta925@example.com', '169, Green Park', 'Gurugram', '2026-03-04'),
(926, 'Aadhya Nair', '9136957354', 'aadhya.nair926@example.com', '197, Green Park', 'Bhopal', '2024-11-11'),
(927, 'Komal Shah', '8760097041', 'komal.shah927@example.com', '165, Indira Nagar', 'Gurugram', '2024-08-14'),
(928, 'Ishaan Nair', '7286387753', 'ishaan.nair928@example.com', '12, Lake View', 'Bhopal', '2024-09-22'),
(929, 'Diya Gupta', '7459798459', 'diya.gupta929@example.com', '125, Gandhi Nagar', 'Bareilly', '2024-07-21'),
(930, 'Aditya Das', '8669019208', 'aditya.das930@example.com', '169, Sector 12', 'Indore', '2026-12-12'),
(931, 'Komal Das', '7210821160', 'komal.das931@example.com', '94, Gandhi Nagar', 'Rampur', '2024-05-25'),
(932, 'Aarav Jain', '9110570534', 'aarav.jain932@example.com', '238, Park Street', 'Indore', '2024-06-12'),
(933, 'Nikhil Gupta', '9396677171', 'nikhil.gupta933@example.com', '191, Park Street', 'Chandigarh', '2026-05-01'),
(934, 'Meera Gupta', '9649708468', 'meera.gupta934@example.com', '69, Green Park', 'Amritsar', '2024-03-24'),
(935, 'Reyansh Shah', '7927283698', 'reyansh.shah935@example.com', '246, Green Park', 'Pune', '2024-07-17'),
(936, 'Ishaan Mehta', '8654984428', 'ishaan.mehta936@example.com', '49, Gandhi Nagar', 'Kolkata', '2026-12-13'),
(937, 'Ira Das', '7768360597', 'ira.das937@example.com', '143, Station Road', 'Indore', '2026-04-30'),
(938, 'Ishaan Das', '9896923497', 'ishaan.das938@example.com', '118, Station Road', 'Chandigarh', '2026-05-24'),
(939, 'Ishaan Agarwal', '7774797220', 'ishaan.agarwal939@example.com', '141, Ashok Vihar', 'Kochi', '2026-10-30'),
(940, 'Pooja Agarwal', '9576618444', 'pooja.agarwal940@example.com', '114, Park Street', 'Kolkata', '2025-12-22'),
(941, 'Sneha Reddy', '8596523152', 'sneha.reddy941@example.com', '106, Main Market', 'Gurugram', '2026-05-31'),
(942, 'Sneha Chopra', '9418688092', 'sneha.chopra942@example.com', '140, Gandhi Nagar', 'Moradabad', '2026-02-07'),
(943, 'Divya Patel', '8943058119', 'divya.patel943@example.com', '115, Ashok Vihar', 'Chandigarh', '2024-01-01'),
(944, 'Aditya Shah', '7070018477', 'aditya.shah944@example.com', '133, Shastri Nagar', 'Surat', '2025-09-10'),
(945, 'Aarav Shah', '7922656948', 'aarav.shah945@example.com', '220, Indira Nagar', 'Moradabad', '2024-02-14'),
(946, 'Neha Reddy', '9389389445', 'neha.reddy946@example.com', '147, Park Street', 'Hyderabad', '2024-11-12'),
(947, 'Ishaan Gupta', '8527529840', 'ishaan.gupta947@example.com', '40, Shastri Nagar', 'Rishikesh', '2025-06-26'),
(948, 'Meera Das', '8000702246', 'meera.das948@example.com', '66, Main Market', 'Moradabad', '2025-09-07'),
(949, 'Krishna Das', '9444115276', 'krishna.das949@example.com', '235, Gandhi Nagar', 'Dehradun', '2024-06-07'),
(950, 'Sneha Bansal', '9097131154', 'sneha.bansal950@example.com', '212, Park Street', 'Kanpur', '2024-07-14'),
(951, 'Akash Shah', '9475119635', 'akash.shah951@example.com', '98, Model Town', 'Mumbai', '2024-04-24'),
(952, 'Pooja Yadav', '8865323193', 'pooja.yadav952@example.com', '107, Park Street', 'Amritsar', '2024-09-03'),
(953, 'Myra Chopra', '9722524375', 'myra.chopra953@example.com', '200, Vikas Nagar', 'Delhi', '2026-02-22'),
(954, 'Arjun Shah', '7176876436', 'arjun.shah954@example.com', '82, Green Park', 'Hyderabad', '2024-11-02'),
(955, 'Sneha Nair', '7948316671', 'sneha.nair955@example.com', '40, Civil Lines', 'Patna', '2026-03-15'),
(956, 'Karan Chopra', '9167796058', 'karan.chopra956@example.com', '24, Gandhi Nagar', 'Ahmedabad', '2026-06-03'),
(957, 'Riya Mishra', '7567747634', 'riya.mishra957@example.com', '87, Model Town', 'Lucknow', '2026-09-01'),
(958, 'Harsh Gupta', '8714513575', 'harsh.gupta958@example.com', '68, Model Town', 'Kolkata', '2026-03-27'),
(959, 'Shreya Malhotra', '9997331061', 'shreya.malhotra959@example.com', '34, Main Market', 'Chennai', '2024-10-03'),
(960, 'Aditi Reddy', '9095347470', 'aditi.reddy960@example.com', '102, Vikas Nagar', 'Bareilly', '2025-02-05'),
(961, 'Divya Chopra', '9251627092', 'divya.chopra961@example.com', '64, Gandhi Nagar', 'Ranchi', '2024-05-26'),
(962, 'Neha Malhotra', '9940927197', 'neha.malhotra962@example.com', '237, Nehru Nagar', 'Gurugram', '2024-07-02'),
(963, 'Shaurya Malhotra', '8568812602', 'shaurya.malhotra963@example.com', '90, Gandhi Nagar', 'Haldwani', '2025-10-18'),
(964, 'Anjali Chopra', '7103967542', 'anjali.chopra964@example.com', '198, Rajendra Nagar', 'Indore', '2024-12-12'),
(965, 'Anjali Chopra', '8899277934', 'anjali.chopra965@example.com', '160, Shastri Nagar', 'Amritsar', '2026-06-21'),
(966, 'Aditya Mehta', '9943595471', 'aditya.mehta966@example.com', '96, Shastri Nagar', 'Bareilly', '2024-06-24'),
(967, 'Shaurya Gupta', '9667185159', 'shaurya.gupta967@example.com', '238, Shastri Nagar', 'Moradabad', '2025-08-12'),
(968, 'Aarav Joshi', '7477935341', 'aarav.joshi968@example.com', '79, Sector 12', 'Patna', '2026-08-22'),
(969, 'Vivaan Joshi', '9310715848', 'vivaan.joshi969@example.com', '55, Gandhi Nagar', 'Bareilly', '2026-12-07'),
(970, 'Priya Reddy', '9675944972', 'priya.reddy970@example.com', '187, Shastri Nagar', 'Bengaluru', '2024-02-07'),
(971, 'Simran Das', '9262584884', 'simran.das971@example.com', '12, Rajendra Nagar', 'Bhopal', '2024-12-14'),
(972, 'Arjun Shah', '9991559353', 'arjun.shah972@example.com', '159, Rajendra Nagar', 'Bareilly', '2024-04-18'),
(973, 'Nikhil Sharma', '8669218196', 'nikhil.sharma973@example.com', '170, Rajendra Nagar', 'Pune', '2026-01-07'),
(974, 'Ishaan Sharma', '9789199634', 'ishaan.sharma974@example.com', '99, Gandhi Nagar', 'Noida', '2026-02-18'),
(975, 'Shreya Singh', '9081608088', 'shreya.singh975@example.com', '222, Nehru Nagar', 'Gurugram', '2024-06-29'),
(976, 'Diya Jain', '8967036002', 'diya.jain976@example.com', '144, Park Street', 'Hyderabad', '2024-02-14'),
(977, 'Aditya Mehta', '8309653729', 'aditya.mehta977@example.com', '86, Sector 12', 'Hyderabad', '2026-03-16'),
(978, 'Ananya Sharma', '9939094899', 'ananya.sharma978@example.com', '91, Indira Nagar', 'Chandigarh', '2025-09-11'),
(979, 'Ira Nair', '7266329625', 'ira.nair979@example.com', '161, Rajendra Nagar', 'Rampur', '2026-03-03'),
(980, 'Vivaan Reddy', '7968870326', 'vivaan.reddy980@example.com', '39, Indira Nagar', 'Rampur', '2026-03-15'),
(981, 'Atharv Verma', '8641567077', 'atharv.verma981@example.com', '134, Vikas Nagar', 'Ranchi', '2025-04-10'),
(982, 'Rohan Mehta', '7656052639', 'rohan.mehta982@example.com', '110, Rajendra Nagar', 'Ahmedabad', '2025-11-05'),
(983, 'Karan Reddy', '7888015719', 'karan.reddy983@example.com', '168, Shastri Nagar', 'Lucknow', '2025-02-18'),
(984, 'Atharv Shah', '9249727410', 'atharv.shah984@example.com', '233, Shastri Nagar', 'Patna', '2026-05-30'),
(985, 'Kabir Das', '8363635846', 'kabir.das985@example.com', '18, Green Park', 'Kanpur', '2024-08-30'),
(986, 'Diya Joshi', '7625015806', 'diya.joshi986@example.com', '187, Civil Lines', 'Amritsar', '2025-10-14'),
(987, 'Rohan Malhotra', '8902689772', 'rohan.malhotra987@example.com', '191, Park Street', 'Noida', '2025-07-14'),
(988, 'Kabir Jain', '7564985269', 'kabir.jain988@example.com', '48, Civil Lines', 'Jaipur', '2025-06-30'),
(989, 'Akash Das', '7991756673', 'akash.das989@example.com', '153, Gandhi Nagar', 'Surat', '2025-04-17'),
(990, 'Vivaan Yadav', '9955544302', 'vivaan.yadav990@example.com', '200, Sector 12', 'Pune', '2024-10-01'),
(991, 'Shreya Chopra', '9789875688', 'shreya.chopra991@example.com', '96, Shastri Nagar', 'Bengaluru', '2026-03-04'),
(992, 'Tanya Bansal', '7703457120', 'tanya.bansal992@example.com', '50, Gandhi Nagar', 'Lucknow', '2024-03-07'),
(993, 'Rohan Sharma', '8774010584', 'rohan.sharma993@example.com', '57, Station Road', 'Rampur', '2025-02-19'),
(994, 'Saanvi Verma', '8886715571', 'saanvi.verma994@example.com', '222, Nehru Nagar', 'Kanpur', '2026-09-30'),
(995, 'Sneha Kapoor', '8836337675', 'sneha.kapoor995@example.com', '104, Main Market', 'Moradabad', '2024-03-26'),
(996, 'Akash Mishra', '8343884495', 'akash.mishra996@example.com', '101, Nehru Nagar', 'Ranchi', '2026-12-11'),
(997, 'Aditya Nair', '8939648421', 'aditya.nair997@example.com', '117, Lake View', 'Jaipur', '2024-03-27'),
(998, 'Ira Nair', '8699137133', 'ira.nair998@example.com', '189, Civil Lines', 'Kolkata', '2026-03-04'),
(999, 'Muskan Gupta', '8250605847', 'muskan.gupta999@example.com', '113, Ashok Vihar', 'Bareilly', '2025-09-15'),
(1000, 'Riya Kapoor', '8814461270', 'riya.kapoor1000@example.com', '76, Nehru Nagar', 'Kanpur', '2024-04-21');

-- Verify inserted records
SELECT COUNT(*) AS TOTAL_CUSTOMERS FROM CUSTOMERS;
SELECT * FROM CUSTOMERS LIMIT 10;

USE RESTAURANT_ANALYTICS;

INSERT INTO RESTAURANTS
(RESTAURANT_NAME, CITY, ADDRESS, PHONE_NUMBER)
VALUES
('Food Hub', 'Delhi', 'Connaught Place', '9876500001'),
('Tasty Bites', 'Mumbai', 'Andheri West', '9876500002'),
('Spice Garden', 'Lucknow', 'Hazratganj', '9876500003'),
('Food Junction', 'Noida', 'Sector 18', '9876500004'),
('Urban Kitchen', 'Dehradun', 'Rajpur Road', '9876500005');

SELECT * FROM RESTAURANTS;

INSERT INTO CATEGORIES (CATEGORY_NAME)
VALUES
('Burgers'),
('Pizza'),
('Sandwiches'),
('Chinese'),
('Indian Food'),
('Biryani'),
('Beverages'),
('Desserts'),
('Snacks'),
('Rolls');

SELECT * FROM CATEGORIES;

INSERT INTO FOOD_ITEMS
(FOOD_NAME, CATEGORY_ID, PRICE)
VALUES
('Veg Burger',1,120),
('Cheese Burger',1,160),
('Chicken Burger',1,180),
('Paneer Burger',1,150),
('Double Cheese Burger',1,200),
('Mexican Burger',1,190),

('Margherita Pizza',2,220),
('Farmhouse Pizza',2,280),
('Paneer Pizza',2,260),
('Chicken Pizza',2,320),
('Cheese Burst Pizza',2,350),
('Veg Supreme Pizza',2,300),

('Veg Sandwich',3,100),
('Grilled Sandwich',3,140),
('Cheese Sandwich',3,130),
('Club Sandwich',3,180),
('Paneer Sandwich',3,160),
('Corn Sandwich',3,150),

('Veg Chowmein',4,130),
('Chicken Chowmein',4,170),
('Veg Momos',4,100),
('Chicken Momos',4,150),
('Veg Manchurian',4,150),
('Chilli Paneer',4,180),

('Dal Makhani',5,180),
('Shahi Paneer',5,220),
('Kadai Paneer',5,210),
('Chole Bhature',5,160),
('Paneer Tikka',5,200),
('Butter Chicken',5,280),

('Veg Biryani',6,180),
('Chicken Biryani',6,250),
('Paneer Biryani',6,220),
('Hyderabadi Biryani',6,280),
('Mutton Biryani',6,320),
('Egg Biryani',6,200),

('Cold Coffee',7,120),
('Mango Shake',7,130),
('Chocolate Shake',7,150),
('Lemonade',7,80),
('Oreo Shake',7,170),
('Masala Chai',7,40),

('Gulab Jamun',8,90),
('Ice Cream',8,100),
('Brownie',8,140),
('Chocolate Cake',8,180),
('Rasgulla',8,80),
('Cheesecake',8,200),

('French Fries',9,90),
('Peri Peri Fries',9,120),
('Garlic Bread',9,110),
('Cheese Garlic Bread',9,150),
('Spring Roll',9,130),
('Onion Rings',9,100),

('Paneer Roll',10,140),
('Chicken Roll',10,180),
('Egg Roll',10,100),
('Veg Roll',10,120),
('Double Chicken Roll',10,220),
('Cheese Roll',10,160);

SELECT COUNT(*) AS TOTAL_FOOD_ITEMS
FROM FOOD_ITEMS;

INSERT INTO EMPLOYEES
(EMPLOYEE_NAME, JOB_ROLE, SALARY, RESTAURANT_ID)
VALUES
('Amit Sharma','Manager',35000,1),
('Rahul Verma','Chef',25000,1),
('Priya Gupta','Cashier',18000,1),
('Rohit Kumar','Waiter',15000,1),
('Neha Singh','Chef',26000,1),
('Karan Mehta','Manager',35000,2),
('Pooja Sharma','Chef',24000,2),
('Vivek Jain','Cashier',18000,2),
('Anjali Verma','Waiter',15000,2),
('Arjun Patel','Chef',25000,2),
('Ravi Gupta','Manager',35000,3),
('Sneha Singh','Chef',26000,3),
('Mohit Kumar','Cashier',18000,3),
('Kavya Jain','Waiter',15000,3),
('Aditya Sharma','Chef',25000,3),
('Nikhil Verma','Manager',35000,4),
('Simran Kaur','Chef',24000,4),
('Yash Gupta','Cashier',18000,4),
('Isha Mehta','Waiter',15000,4),
('Harsh Patel','Chef',25000,4),
('Sahil Kumar','Manager',35000,5),
('Riya Sharma','Chef',26000,5),
('Akash Jain','Cashier',18000,5),
('Divya Gupta','Waiter',15000,5),
('Varun Singh','Chef',25000,5),
('Meera Nair','Waiter',15000,1),
('Deepak Yadav','Chef',26000,2),
('Tanya Roy','Cashier',18000,3),
('Gaurav Singh','Waiter',15000,4),
('Shreya Patel','Chef',25000,5);

SELECT COUNT(*) FROM CUSTOMERS;

SELECT COUNT(*) FROM RESTAURANTS;

SELECT COUNT(*) FROM CATEGORIES;

SELECT COUNT(*) FROM FOOD_ITEMS;

SELECT COUNT(*) FROM EMPLOYEES;


USE RESTAURANT_ANALYTICS;

CREATE TABLE ORDERS (
    ORDER_ID INT PRIMARY KEY AUTO_INCREMENT,
    CUSTOMER_ID INT NOT NULL,
    RESTAURANT_ID INT NOT NULL,
    EMPLOYEE_ID INT,
    ORDER_DATE DATETIME DEFAULT CURRENT_TIMESTAMP,
    ORDER_TYPE VARCHAR(20),
    ORDER_STATUS VARCHAR(30) DEFAULT 'Pending',

    FOREIGN KEY (CUSTOMER_ID)
        REFERENCES CUSTOMERS(CUSTOMER_ID),

    FOREIGN KEY (RESTAURANT_ID)
        REFERENCES RESTAURANTS(RESTAURANT_ID),

    FOREIGN KEY (EMPLOYEE_ID)
        REFERENCES EMPLOYEES(EMPLOYEE_ID),

    CHECK (ORDER_TYPE IN ('Delivery', 'Dine-in', 'Takeaway')),
    CHECK (ORDER_STATUS IN
        ('Pending', 'Preparing', 'Ready', 'Delivered', 'Completed', 'Cancelled'))
);
DESCRIBE ORDERS;

CREATE TABLE ORDER_ITEMS (
    ORDER_ITEM_ID INT PRIMARY KEY AUTO_INCREMENT,
    ORDER_ID INT NOT NULL,
    FOOD_ID INT NOT NULL,
    QUANTITY INT NOT NULL,
    UNIT_PRICE DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (ORDER_ID)
        REFERENCES ORDERS(ORDER_ID),

    FOREIGN KEY (FOOD_ID)
        REFERENCES FOOD_ITEMS(FOOD_ID),

    CHECK (QUANTITY > 0),
    CHECK (UNIT_PRICE > 0)
);

SHOW TABLES;

DESCRIBE ORDER_ITEMS;

USE RESTAURANT_ANALYTICS;

CREATE TABLE BILLS (
    BILL_ID INT PRIMARY KEY AUTO_INCREMENT,
    ORDER_ID INT NOT NULL UNIQUE,
    SUBTOTAL DECIMAL(10,2) NOT NULL,
    DISCOUNT_AMOUNT DECIMAL(10,2) DEFAULT 0,
    TAX_RATE DECIMAL(5,2) DEFAULT 5.00,
    TAX_AMOUNT DECIMAL(10,2) NOT NULL,
    GRAND_TOTAL DECIMAL(10,2) NOT NULL,
    BILL_DATE DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (ORDER_ID)
        REFERENCES ORDERS(ORDER_ID),

    CHECK (SUBTOTAL >= 0),
    CHECK (DISCOUNT_AMOUNT >= 0),
    CHECK (TAX_AMOUNT >= 0),
    CHECK (GRAND_TOTAL >= 0)
);

DESCRIBE BILLS;

/*SUBTOTAL = SUM(QUANTITY * UNIT_PRICE)

TAX_AMOUNT = (SUBTOTAL - DISCOUNT_AMOUNT) * TAX_RATE / 100

GRAND_TOTAL = SUBTOTAL - DISCOUNT_AMOUNT + TAX_AMOUNT*/

USE restaurant_analytics;

SET SESSION cte_max_recursion_depth = 1000;

INSERT INTO ORDERS
(CUSTOMER_ID, RESTAURANT_ID, EMPLOYEE_ID,
 ORDER_DATE, ORDER_TYPE, ORDER_STATUS)

WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 500
)

SELECT
    1 + FLOOR(RAND() * 1000),
    1 + MOD(n, 5),
    (MOD(n, 5)) * 5 + 1 + FLOOR(RAND() * 5),
    TIMESTAMPADD(
        SECOND,
        FLOOR(RAND() * 61603200),
        '2025-01-01 00:00:00'
    ),
    ELT(
        1 + FLOOR(RAND() * 3),
        'Delivery', 'Dine-in', 'Takeaway'
    ),
    ELT(
        1 + FLOOR(RAND() * 10),
        'Completed','Completed','Completed','Completed',
        'Delivered','Delivered','Delivered','Cancelled',
        'Ready','Preparing'
    )
FROM seq;


SELECT COUNT(*) AS TOTAL_ORDERS
FROM ORDERS;

SELECT * FROM ORDERS
LIMIT 10;

INSERT INTO ORDER_ITEMS
(ORDER_ID, FOOD_ID, QUANTITY, UNIT_PRICE)

SELECT
    o.ORDER_ID,
    f.FOOD_ID,
    1 + MOD(o.ORDER_ID + k.k, 3),
    f.PRICE

FROM ORDERS o

JOIN (
    SELECT 1 AS k
    UNION SELECT 2
    UNION SELECT 3
    UNION SELECT 4
) k
ON k.k <= 1 + MOD(o.ORDER_ID, 4)

JOIN FOOD_ITEMS f
ON f.FOOD_ID = 1 + MOD(o.ORDER_ID * 7 + k.k * 13, 60);

SELECT COUNT(*) AS TOTAL_ORDER_ITEMS
FROM ORDER_ITEMS;

SELECT * FROM ORDER_ITEMS
LIMIT 20;

USE RESTAURANT_ANALYTICS;

SELECT COUNT(*) AS TOTAL_ORDERS
FROM ORDERS;

USE restaurant_analytics;

INSERT INTO ORDER_ITEMS
(ORDER_ID, FOOD_ID, QUANTITY, UNIT_PRICE)

SELECT
    o.ORDER_ID,
    f.FOOD_ID,
    1 + MOD(o.ORDER_ID + k.k, 3),
    f.PRICE

FROM ORDERS o

JOIN (
    SELECT 1 AS k
    UNION SELECT 2
    UNION SELECT 3
    UNION SELECT 4
) k
ON k.k <= 1 + MOD(o.ORDER_ID, 4)

JOIN FOOD_ITEMS f
ON f.FOOD_ID = 1 + MOD(o.ORDER_ID * 7 + k.k * 13, 60);

SELECT COUNT(*) AS TOTAL_ORDER_ITEMS
FROM ORDER_ITEMS;

SELECT *
FROM ORDER_ITEMS
LIMIT 20;

SELECT
    o.ORDER_ID,
    f.FOOD_NAME,
    oi.QUANTITY,
    oi.UNIT_PRICE,
    (oi.QUANTITY * oi.UNIT_PRICE) AS ITEM_TOTAL

FROM ORDERS o

JOIN ORDER_ITEMS oi
ON o.ORDER_ID = oi.ORDER_ID

JOIN FOOD_ITEMS f
ON oi.FOOD_ID = f.FOOD_ID

WHERE o.ORDER_ID = 1;

SELECT COUNT(*) AS TOTAL_ORDER_ITEMS
FROM ORDER_ITEMS;

USE restaurant_analytics;

INSERT INTO BILLS
(
    ORDER_ID,
    SUBTOTAL,
    DISCOUNT_AMOUNT,
    TAX_RATE,
    TAX_AMOUNT,
    GRAND_TOTAL,
    BILL_DATE
)

SELECT
    ORDER_ID,
    SUBTOTAL,
    DISCOUNT,
    5.00,

    ROUND((SUBTOTAL - DISCOUNT) * 5 / 100, 2),

    SUBTOTAL - DISCOUNT +
    ROUND((SUBTOTAL - DISCOUNT) * 5 / 100, 2),

    ORDER_DATE

FROM
(
    SELECT
        o.ORDER_ID,
        o.ORDER_DATE,

        SUM(oi.QUANTITY * oi.UNIT_PRICE) AS SUBTOTAL,

        CASE
            WHEN MOD(o.ORDER_ID, 5) = 0
            THEN ROUND(
                SUM(oi.QUANTITY * oi.UNIT_PRICE) * 0.10,
                2
            )
            ELSE 0
        END AS DISCOUNT

    FROM ORDERS o

    JOIN ORDER_ITEMS oi
    ON o.ORDER_ID = oi.ORDER_ID

    WHERE o.ORDER_STATUS <> 'Cancelled'

    GROUP BY
        o.ORDER_ID,
        o.ORDER_DATE

) AS t;

SELECT COUNT(*) AS TOTAL_BILLS
FROM BILLS;

SELECT *
FROM BILLS
LIMIT 20;


SELECT
    o.ORDER_ID,
    c.CUSTOMER_NAME,
    r.RESTAURANT_NAME,
    f.FOOD_NAME,
    oi.QUANTITY,
    oi.UNIT_PRICE,
    b.SUBTOTAL,
    b.DISCOUNT_AMOUNT,
    b.TAX_AMOUNT,
    b.GRAND_TOTAL

FROM ORDERS o

JOIN CUSTOMERS c
ON o.CUSTOMER_ID = c.CUSTOMER_ID

JOIN RESTAURANTS r
ON o.RESTAURANT_ID = r.RESTAURANT_ID

JOIN ORDER_ITEMS oi
ON o.ORDER_ID = oi.ORDER_ID

JOIN FOOD_ITEMS f
ON oi.FOOD_ID = f.FOOD_ID

JOIN BILLS b
ON o.ORDER_ID = b.ORDER_ID

LIMIT 20;

-- Database Verification:

USE RESTAURANT_ANALYTICS;

SELECT 'CUSTOMERS' AS TABLE_NAME, COUNT(*) AS TOTAL
FROM CUSTOMERS

UNION ALL

SELECT 'RESTAURANTS', COUNT(*)
FROM RESTAURANTS

UNION ALL

SELECT 'CATEGORIES', COUNT(*)
FROM CATEGORIES

UNION ALL

SELECT 'FOOD_ITEMS', COUNT(*)
FROM FOOD_ITEMS

UNION ALL

SELECT 'EMPLOYEES', COUNT(*)
FROM EMPLOYEES

UNION ALL

SELECT 'ORDERS', COUNT(*)
FROM ORDERS

UNION ALL

SELECT 'ORDER_ITEMS', COUNT(*)
FROM ORDER_ITEMS

UNION ALL

SELECT 'BILLS', COUNT(*)
FROM BILLS;

-- Total Revenue Analysis:

SELECT
    COUNT(*) AS TOTAL_BILLS,
    SUM(SUBTOTAL) AS TOTAL_SUBTOTAL,
    SUM(DISCOUNT_AMOUNT) AS TOTAL_DISCOUNT,
    SUM(TAX_AMOUNT) AS TOTAL_TAX,
    SUM(GRAND_TOTAL) AS TOTAL_REVENUE

FROM BILLS;

-- Average Order Value:


SELECT
    ROUND(AVG(GRAND_TOTAL), 2) AS AVERAGE_ORDER_VALUE
FROM BILLS;

-- FINDING MAX,MIN AND AVG BILL ....
SELECT
    MAX(GRAND_TOTAL) AS HIGHEST_BILL,
    MIN(GRAND_TOTAL) AS LOWEST_BILL,
    ROUND(AVG(GRAND_TOTAL), 2) AS AVERAGE_BILL
FROM BILLS;

-- USING YEAR, MONTH, MONTHNAME, GROUP BY & ORDER BY...

SELECT
    YEAR(BILL_DATE) AS YEAR,
    MONTH(BILL_DATE) AS MONTH,
    MONTHNAME(BILL_DATE) AS MONTH_NAME,
    COUNT(*) AS TOTAL_BILLS,
    SUM(GRAND_TOTAL) AS MONTHLY_REVENUE

FROM BILLS

GROUP BY
    YEAR(BILL_DATE),
    MONTH(BILL_DATE),
    MONTHNAME(BILL_DATE)

ORDER BY
    YEAR(BILL_DATE),
    MONTH(BILL_DATE);
    
    -- Monthly Revenue Analysis ...
    
    SELECT
    YEAR(BILL_DATE) AS YEAR,
    MONTHNAME(BILL_DATE) AS MONTH_NAME,
    ROUND(SUM(GRAND_TOTAL), 2) AS TOTAL_REVENUE

FROM BILLS

GROUP BY
    YEAR(BILL_DATE),
    MONTH(BILL_DATE),
    MONTHNAME(BILL_DATE)

ORDER BY
    TOTAL_REVENUE DESC

LIMIT 1;

-- TOTAL_BILLS ACCORDING TO THERE MONTH... 

SELECT
    MONTHNAME(BILL_DATE) AS MONTH_NAME,
    COUNT(*) AS TOTAL_BILLS,
    SUM(GRAND_TOTAL) AS MONTHLY_REVENUE

FROM BILLS

GROUP BY
    YEAR(BILL_DATE),
    MONTH(BILL_DATE),
    MONTHNAME(BILL_DATE)

ORDER BY
    MONTH(BILL_DATE);  # THEY ARE SHOWING ONE MONTH NAME FOR TWO TIMES BECAUSE THEY HAVE DIFFERENT YEARS..
    
    -- TOTAL_BILLS WITH THERE MONTH AND YEAR ....
    SELECT
    YEAR(BILL_DATE) AS YEAR,
    MONTH(BILL_DATE) AS MONTH,
    MONTHNAME(BILL_DATE) AS MONTH_NAME,
    COUNT(*) AS TOTAL_BILLS,
    ROUND(SUM(GRAND_TOTAL), 2) AS MONTHLY_REVENUE

FROM BILLS

GROUP BY
    YEAR(BILL_DATE),
    MONTH(BILL_DATE),
    MONTHNAME(BILL_DATE)

ORDER BY
    MONTH(BILL_DATE),
    YEAR(BILL_DATE);
    
    -- Restaurant-wise Revenue Analysis:
    
    SELECT
    r.RESTAURANT_ID,
    r.RESTAURANT_NAME,
    COUNT(b.ORDER_ID) AS TOTAL_ORDERS,
    ROUND(SUM(b.GRAND_TOTAL), 2) AS TOTAL_REVENUE,
    ROUND(AVG(b.GRAND_TOTAL), 2) AS AVERAGE_ORDER_VALUE

FROM RESTAURANTS r

JOIN ORDERS o
    ON r.RESTAURANT_ID = o.RESTAURANT_ID

JOIN BILLS b
    ON o.ORDER_ID = b.ORDER_ID

GROUP BY
    r.RESTAURANT_ID,
    r.RESTAURANT_NAME

ORDER BY
    TOTAL_REVENUE DESC;
    
    -- Top 10 Best-Selling Food Items:
    
    SELECT
    f.FOOD_ID,
    f.FOOD_NAME,
    SUM(oi.QUANTITY) AS TOTAL_QUANTITY_SOLD,
    ROUND(SUM(oi.QUANTITY * oi.UNIT_PRICE), 2) AS TOTAL_REVENUE

FROM FOOD_ITEMS f

JOIN ORDER_ITEMS oi
    ON f.FOOD_ID = oi.FOOD_ID

JOIN ORDERS o
    ON oi.ORDER_ID = o.ORDER_ID

WHERE o.ORDER_STATUS <> 'Cancelled'

GROUP BY
    f.FOOD_ID,
    f.FOOD_NAME

ORDER BY
    TOTAL_QUANTITY_SOLD DESC

LIMIT 10;


-- Category-wise Revenue Analysis:

SELECT
    c.CATEGORY_ID,
    c.CATEGORY_NAME,
    COUNT(DISTINCT oi.ORDER_ID) AS TOTAL_ORDERS,
    SUM(oi.QUANTITY) AS TOTAL_ITEMS_SOLD,
    ROUND(
        SUM(oi.QUANTITY * oi.UNIT_PRICE), 2
    ) AS TOTAL_REVENUE

FROM CATEGORIES c

JOIN FOOD_ITEMS f
    ON c.CATEGORY_ID = f.CATEGORY_ID

JOIN ORDER_ITEMS oi
    ON f.FOOD_ID = oi.FOOD_ID

JOIN ORDERS o
    ON oi.ORDER_ID = o.ORDER_ID

WHERE o.ORDER_STATUS <> 'Cancelled'

GROUP BY
    c.CATEGORY_ID,
    c.CATEGORY_NAME

ORDER BY
    TOTAL_REVENUE DESC;
    
    -- Top 20 Customers by Spending: 
    # HOW MANY 20 CUSTOMERS SPEND MORE MONEY IN OUR RESTURANT?..
    
    SELECT
    c.CUSTOMER_ID,
    c.CUSTOMER_NAME,
    COUNT(DISTINCT o.ORDER_ID) AS TOTAL_ORDERS,
    ROUND(SUM(b.GRAND_TOTAL), 2) AS TOTAL_SPENDING,
    ROUND(AVG(b.GRAND_TOTAL), 2) AS AVERAGE_ORDER_VALUE

FROM CUSTOMERS c

JOIN ORDERS o
    ON c.CUSTOMER_ID = o.CUSTOMER_ID

JOIN BILLS b
    ON o.ORDER_ID = b.ORDER_ID

GROUP BY
    c.CUSTOMER_ID,
    c.CUSTOMER_NAME

ORDER BY
    TOTAL_SPENDING DESC

LIMIT 20;

-- Repeat vs One-Time vs No order Customers Analysis:
# HOW MANY CUSTOMERS ORDER  ONE_TIME AND ORDER MANY_TIMES AND NO ORDER?...

SELECT
    CUSTOMER_TYPE,
    COUNT(*) AS TOTAL_CUSTOMERS

FROM
(
    SELECT
        c.CUSTOMER_ID,

        COUNT(o.ORDER_ID) AS TOTAL_ORDERS,

        CASE
            WHEN COUNT(o.ORDER_ID) = 0
                THEN 'No Order Customer'

            WHEN COUNT(o.ORDER_ID) = 1
                THEN 'One-Time Customer'

            WHEN COUNT(o.ORDER_ID) > 1
                THEN 'Repeat Customer'
        END AS CUSTOMER_TYPE

    FROM CUSTOMERS c

    LEFT JOIN ORDERS o
        ON c.CUSTOMER_ID = o.CUSTOMER_ID
        AND o.ORDER_STATUS <> 'Cancelled'

    GROUP BY c.CUSTOMER_ID

) AS CUSTOMER_ANALYSIS

GROUP BY CUSTOMER_TYPE;

-- Order Type Analysis – Delivery vs Dine-in vs Takeaway:

SELECT
    o.ORDER_TYPE,

    COUNT(DISTINCT o.ORDER_ID) AS TOTAL_ORDERS,

    SUM(oi.QUANTITY) AS TOTAL_ITEMS_SOLD,

    ROUND(SUM(b.GRAND_TOTAL), 2) AS TOTAL_REVENUE,

    ROUND(AVG(b.GRAND_TOTAL), 2) AS AVERAGE_ORDER_VALUE

FROM ORDERS o

JOIN ORDER_ITEMS oi
    ON o.ORDER_ID = oi.ORDER_ID

JOIN BILLS b
    ON o.ORDER_ID = b.ORDER_ID

WHERE o.ORDER_STATUS <> 'Cancelled'

GROUP BY
    o.ORDER_TYPE

ORDER BY
    TOTAL_REVENUE DESC;
    
-- Order Status Analysis:

SELECT
    ORDER_STATUS,

    COUNT(*) AS TOTAL_ORDERS,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM ORDERS),
        2
    ) AS ORDER_PERCENTAGE

FROM ORDERS

GROUP BY
    ORDER_STATUS

ORDER BY
    TOTAL_ORDERS DESC;
    
    
   -- orders Successfully Completed and Unsuccessful/Cancelled:
   
   SELECT
    CASE
        WHEN ORDER_STATUS IN ('Completed', 'Delivered')
            THEN 'Successful Orders'

        WHEN ORDER_STATUS = 'Cancelled'
            THEN 'Cancelled Orders'

        ELSE 'In Progress'
    END AS ORDER_CATEGORY,

    COUNT(*) AS TOTAL_ORDERS

FROM ORDERS

GROUP BY ORDER_CATEGORY;

use restaurant_analytics;

-- Employee Performance Analysis:

SELECT
    e.EMPLOYEE_ID,
    e.EMPLOYEE_NAME,

    COUNT(DISTINCT o.ORDER_ID) AS TOTAL_ORDERS,

    ROUND(SUM(b.GRAND_TOTAL), 2) AS TOTAL_REVENUE,

    ROUND(AVG(b.GRAND_TOTAL), 2) AS AVERAGE_ORDER_VALUE

FROM EMPLOYEES e

JOIN ORDERS o
    ON e.EMPLOYEE_ID = o.EMPLOYEE_ID

JOIN BILLS b
    ON o.ORDER_ID = b.ORDER_ID

GROUP BY
    e.EMPLOYEE_ID,
    e.EMPLOYEE_NAME

ORDER BY
    TOTAL_REVENUE DESC;
    
    -- Average Order Value (AOV) Analysis:
    
    -- 1.Overall AOV Query:
    
    SELECT
    COUNT(*) AS TOTAL_ORDERS,

    ROUND(SUM(GRAND_TOTAL), 2) AS TOTAL_REVENUE,

    ROUND(AVG(GRAND_TOTAL), 2) AS AVERAGE_ORDER_VALUE

FROM BILLS;


-- 2.Restaurant-wise AOV Analysis:

SELECT
    r.RESTAURANT_ID,
    r.RESTAURANT_NAME,

    COUNT(b.BILL_ID) AS TOTAL_ORDERS,

    ROUND(AVG(b.GRAND_TOTAL), 2) AS AVERAGE_ORDER_VALUE

FROM RESTAURANTS r

JOIN ORDERS o
    ON r.RESTAURANT_ID = o.RESTAURANT_ID

JOIN BILLS b
    ON o.ORDER_ID = b.ORDER_ID

GROUP BY
    r.RESTAURANT_ID,
    r.RESTAURANT_NAME

ORDER BY
    AVERAGE_ORDER_VALUE DESC;
    
    -- 3.Order Type-wise AOV Analysis:
    
    SELECT
    o.ORDER_TYPE,

    COUNT(b.BILL_ID) AS TOTAL_ORDERS,

    ROUND(AVG(b.GRAND_TOTAL), 2) AS AVERAGE_ORDER_VALUE

FROM ORDERS o

JOIN BILLS b
    ON o.ORDER_ID = b.ORDER_ID

GROUP BY
    o.ORDER_TYPE

ORDER BY
    AVERAGE_ORDER_VALUE DESC;
    
    -- Monthly Revenue Growth Analysis using LAG():
    
    WITH MONTHLY_SALES AS
(
    SELECT
        YEAR(BILL_DATE) AS SALES_YEAR,
        MONTH(BILL_DATE) AS SALES_MONTH,
        MONTHNAME(BILL_DATE) AS MONTH_NAME,

        ROUND(SUM(GRAND_TOTAL), 2) AS MONTHLY_REVENUE

    FROM BILLS

    GROUP BY
        YEAR(BILL_DATE),
        MONTH(BILL_DATE),
        MONTHNAME(BILL_DATE)
),

REVENUE_COMPARISON AS
(
    SELECT
        SALES_YEAR,
        SALES_MONTH,
        MONTH_NAME,
        MONTHLY_REVENUE,

        LAG(MONTHLY_REVENUE) OVER
        (
            ORDER BY SALES_YEAR, SALES_MONTH
        ) AS PREVIOUS_MONTH_REVENUE

    FROM MONTHLY_SALES
)

SELECT
    SALES_YEAR,
    MONTH_NAME,
    MONTHLY_REVENUE,
    PREVIOUS_MONTH_REVENUE,

    ROUND(
        MONTHLY_REVENUE - PREVIOUS_MONTH_REVENUE, 2
    ) AS REVENUE_DIFFERENCE,

    ROUND(
        (MONTHLY_REVENUE - PREVIOUS_MONTH_REVENUE)
        / NULLIF(PREVIOUS_MONTH_REVENUE, 0) * 100,
        2
    ) AS GROWTH_PERCENTAGE

FROM REVENUE_COMPARISON

ORDER BY SALES_YEAR, SALES_MONTH;


-- Running Total Revenue using SUM() OVER():

WITH MONTHLY_SALES AS
(
    SELECT
        YEAR(BILL_DATE) AS SALES_YEAR,
        MONTH(BILL_DATE) AS SALES_MONTH,
        MONTHNAME(BILL_DATE) AS MONTH_NAME,

        SUM(GRAND_TOTAL) AS MONTHLY_REVENUE

    FROM BILLS

    GROUP BY
        YEAR(BILL_DATE),
        MONTH(BILL_DATE),
        MONTHNAME(BILL_DATE)
)

SELECT
    SALES_YEAR,
    MONTH_NAME,
    MONTHLY_REVENUE,

    SUM(MONTHLY_REVENUE) OVER
    (
        PARTITION BY SALES_YEAR
        ORDER BY SALES_MONTH
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RUNNING_TOTAL_REVENUE

FROM MONTHLY_SALES

ORDER BY
    SALES_YEAR,
    SALES_MONTH;
    
    -- Top 3 Best-Selling Food Items in Each Category:
    
    WITH FOOD_SALES AS
(
    SELECT
        c.CATEGORY_ID,
        c.CATEGORY_NAME,
        f.FOOD_ID,
        f.FOOD_NAME,

        SUM(oi.QUANTITY) AS TOTAL_QUANTITY_SOLD,

        ROUND(
            SUM(oi.QUANTITY * oi.UNIT_PRICE), 2
        ) AS TOTAL_REVENUE

    FROM CATEGORIES c

    JOIN FOOD_ITEMS f
        ON c.CATEGORY_ID = f.CATEGORY_ID

    JOIN ORDER_ITEMS oi
        ON f.FOOD_ID = oi.FOOD_ID

    JOIN ORDERS o
        ON oi.ORDER_ID = o.ORDER_ID

    WHERE o.ORDER_STATUS <> 'Cancelled'

    GROUP BY
        c.CATEGORY_ID,
        c.CATEGORY_NAME,
        f.FOOD_ID,
        f.FOOD_NAME
),

RANKED_FOODS AS
(
    SELECT
        *,
        DENSE_RANK() OVER
        (
            PARTITION BY CATEGORY_ID
            ORDER BY TOTAL_QUANTITY_SOLD DESC
        ) AS FOOD_RANK

    FROM FOOD_SALES
)

SELECT *
FROM RANKED_FOODS
WHERE FOOD_RANK <= 3

ORDER BY CATEGORY_ID, FOOD_RANK;

-- Top 5 Customers in Each City using PARTITION BY:

WITH CUSTOMER_SPENDING AS
(
    SELECT
        c.CUSTOMER_ID,
        c.CUSTOMER_NAME,
        c.CITY,

        COUNT(DISTINCT o.ORDER_ID) AS TOTAL_ORDERS,

        ROUND(SUM(b.GRAND_TOTAL), 2) AS TOTAL_SPENDING

    FROM CUSTOMERS c

    JOIN ORDERS o
        ON c.CUSTOMER_ID = o.CUSTOMER_ID

    JOIN BILLS b
        ON o.ORDER_ID = b.ORDER_ID

    GROUP BY
        c.CUSTOMER_ID,
        c.CUSTOMER_NAME,
        c.CITY
),

RANKED_CUSTOMERS AS
(
    SELECT
        *,

        DENSE_RANK() OVER
        (
            PARTITION BY CITY
            ORDER BY TOTAL_SPENDING DESC
        ) AS CUSTOMER_RANK

    FROM CUSTOMER_SPENDING
)

SELECT *
FROM RANKED_CUSTOMERS

WHERE CUSTOMER_RANK <= 5

ORDER BY
    CITY,
    CUSTOMER_RANK;
    
   -- Revenue Contribution by Restaurant:
   
   WITH RESTAURANT_SALES AS
(
    SELECT
        r.RESTAURANT_ID,
        r.RESTAURANT_NAME,

        ROUND(SUM(b.GRAND_TOTAL), 2) AS TOTAL_REVENUE

    FROM RESTAURANTS r

    JOIN ORDERS o
        ON r.RESTAURANT_ID = o.RESTAURANT_ID

    JOIN BILLS b
        ON o.ORDER_ID = b.ORDER_ID

    GROUP BY
        r.RESTAURANT_ID,
        r.RESTAURANT_NAME
)

SELECT
    RESTAURANT_ID,
    RESTAURANT_NAME,
    TOTAL_REVENUE,

    ROUND(
        TOTAL_REVENUE * 100.0 /
        SUM(TOTAL_REVENUE) OVER(),
        2
    ) AS REVENUE_CONTRIBUTION_PERCENTAGE

FROM RESTAURANT_SALES

ORDER BY TOTAL_REVENUE DESC;


-- Customers Who Never Ordered – LEFT JOIN Analysis:

SELECT
    c.CUSTOMER_ID,
    c.CUSTOMER_NAME,
    c.CITY,
    c.PHONE_NUMBER
FROM CUSTOMERS c
LEFT JOIN ORDERS o
    ON c.CUSTOMER_ID = o.CUSTOMER_ID
WHERE o.ORDER_ID IS NULL
ORDER BY c.CUSTOMER_ID;

-- High, Medium & Low Value Orders Analysis:

SELECT
    b.ORDER_ID,
    o.CUSTOMER_ID,
    b.GRAND_TOTAL,

    CASE
        WHEN b.GRAND_TOTAL >= 1000
            THEN 'High Value Order'

        WHEN b.GRAND_TOTAL >= 500
            THEN 'Medium Value Order'

        ELSE 'Low Value Order'
    END AS ORDER_CATEGORY

FROM BILLS b

JOIN ORDERS o
    ON b.ORDER_ID = o.ORDER_ID

ORDER BY b.GRAND_TOTAL DESC;

use restaurant_analytics;
-- Customer Lifetime Value (CLV):

SELECT
    c.CUSTOMER_ID,
    c.CUSTOMER_NAME,
    c.CITY,

    COUNT(b.BILL_ID) AS TOTAL_ORDERS,

    ROUND(SUM(b.GRAND_TOTAL), 2) AS CUSTOMER_LIFETIME_VALUE,

    ROUND(AVG(b.GRAND_TOTAL), 2) AS AVERAGE_ORDER_VALUE

FROM CUSTOMERS c

JOIN ORDERS o
    ON c.CUSTOMER_ID = o.CUSTOMER_ID

JOIN BILLS b
    ON o.ORDER_ID = b.ORDER_ID

GROUP BY
    c.CUSTOMER_ID,
    c.CUSTOMER_NAME,
    c.CITY

ORDER BY CUSTOMER_LIFETIME_VALUE DESC;

-- Monthly Active Customers:

SELECT
    YEAR(o.ORDER_DATE) AS SALES_YEAR,
    MONTH(o.ORDER_DATE) AS SALES_MONTH,
    MONTHNAME(o.ORDER_DATE) AS MONTH_NAME,
    COUNT(DISTINCT o.CUSTOMER_ID) AS ACTIVE_CUSTOMERS
FROM ORDERS o
JOIN BILLS b
    ON o.ORDER_ID = b.ORDER_ID
GROUP BY
    YEAR(o.ORDER_DATE),
    MONTH(o.ORDER_DATE),
    MONTHNAME(o.ORDER_DATE)
ORDER BY SALES_YEAR, SALES_MONTH;

-- Customer Retention Analysis:

WITH CUSTOMER_MONTHS AS
(
    SELECT DISTINCT
        CUSTOMER_ID,
        YEAR(ORDER_DATE) AS SALES_YEAR,
        MONTH(ORDER_DATE) AS SALES_MONTH
    FROM ORDERS o
    JOIN BILLS b
        ON o.ORDER_ID = b.ORDER_ID
),
MONTHLY_RETENTION AS
(
    SELECT
        CUSTOMER_ID,
        SALES_YEAR,
        SALES_MONTH,
        LAG(SALES_YEAR * 12 + SALES_MONTH)
        OVER (
            PARTITION BY CUSTOMER_ID
            ORDER BY SALES_YEAR, SALES_MONTH
        ) AS PREVIOUS_MONTH
    FROM CUSTOMER_MONTHS
)
SELECT
    SALES_YEAR,
    SALES_MONTH,
    COUNT(*) AS ACTIVE_CUSTOMERS,
    SUM(
        CASE
            WHEN PREVIOUS_MONTH = SALES_YEAR * 12 + SALES_MONTH - 1
            THEN 1 ELSE 0
        END
    ) AS RETAINED_CUSTOMERS
FROM MONTHLY_RETENTION
GROUP BY SALES_YEAR, SALES_MONTH
ORDER BY SALES_YEAR, SALES_MONTH;

-- New vs Returning Customers:

WITH CUSTOMER_FIRST_ORDER AS
(
    SELECT
        CUSTOMER_ID,
        MIN(DATE(ORDER_DATE)) AS FIRST_ORDER_DATE
    FROM ORDERS o
    JOIN BILLS b
        ON o.ORDER_ID = b.ORDER_ID
    GROUP BY CUSTOMER_ID
)
SELECT
    YEAR(o.ORDER_DATE) AS SALES_YEAR,
    MONTH(o.ORDER_DATE) AS SALES_MONTH,
    MONTHNAME(o.ORDER_DATE) AS MONTH_NAME,

    COUNT(DISTINCT
        CASE
            WHEN YEAR(cfo.FIRST_ORDER_DATE) = YEAR(o.ORDER_DATE)
             AND MONTH(cfo.FIRST_ORDER_DATE) = MONTH(o.ORDER_DATE)
            THEN o.CUSTOMER_ID
        END
    ) AS NEW_CUSTOMERS,

    COUNT(DISTINCT
        CASE
            WHEN YEAR(cfo.FIRST_ORDER_DATE) < YEAR(o.ORDER_DATE)
              OR (
                  YEAR(cfo.FIRST_ORDER_DATE) = YEAR(o.ORDER_DATE)
                  AND MONTH(cfo.FIRST_ORDER_DATE) < MONTH(o.ORDER_DATE)
              )
            THEN o.CUSTOMER_ID
        END
    ) AS RETURNING_CUSTOMERS

FROM ORDERS o
JOIN BILLS b
    ON o.ORDER_ID = b.ORDER_ID
JOIN CUSTOMER_FIRST_ORDER cfo
    ON o.CUSTOMER_ID = cfo.CUSTOMER_ID
GROUP BY
    YEAR(o.ORDER_DATE),
    MONTH(o.ORDER_DATE),
    MONTHNAME(o.ORDER_DATE)
ORDER BY SALES_YEAR, SALES_MONTH;

-- Restaurant Monthly Revenue Growth:

WITH MONTHLY_REVENUE AS
(
    SELECT
        r.RESTAURANT_ID,
        r.RESTAURANT_NAME,
        YEAR(b.BILL_DATE) AS SALES_YEAR,
        MONTH(b.BILL_DATE) AS SALES_MONTH,
        SUM(b.GRAND_TOTAL) AS TOTAL_REVENUE
    FROM RESTAURANTS r
    JOIN ORDERS o
        ON r.RESTAURANT_ID = o.RESTAURANT_ID
    JOIN BILLS b
        ON o.ORDER_ID = b.ORDER_ID
    GROUP BY
        r.RESTAURANT_ID,
        r.RESTAURANT_NAME,
        YEAR(b.BILL_DATE),
        MONTH(b.BILL_DATE)
)
SELECT
    *,
    LAG(TOTAL_REVENUE) OVER
    (
        PARTITION BY RESTAURANT_ID
        ORDER BY SALES_YEAR, SALES_MONTH
    ) AS PREVIOUS_MONTH_REVENUE
FROM MONTHLY_REVENUE
ORDER BY RESTAURANT_ID, SALES_YEAR, SALES_MONTH;

-- Peak Ordering Hours:

SELECT
    HOUR(ORDER_DATE) AS ORDER_HOUR,
    COUNT(*) AS TOTAL_ORDERS,
    ROUND(SUM(b.GRAND_TOTAL), 2) AS TOTAL_REVENUE
FROM ORDERS o
JOIN BILLS b
    ON o.ORDER_ID = b.ORDER_ID
GROUP BY HOUR(ORDER_DATE)
ORDER BY TOTAL_ORDERS DESC;

-- Weekday vs Weekend Sales:

SELECT
    CASE
        WHEN DAYOFWEEK(o.ORDER_DATE) IN (1, 7)
        THEN 'Weekend'
        ELSE 'Weekday'
    END AS DAY_TYPE,

    COUNT(*) AS TOTAL_ORDERS,
    ROUND(SUM(b.GRAND_TOTAL), 2) AS TOTAL_REVENUE,
    ROUND(AVG(b.GRAND_TOTAL), 2) AS AVERAGE_ORDER_VALUE

FROM ORDERS o
JOIN BILLS b
    ON o.ORDER_ID = b.ORDER_ID
GROUP BY DAY_TYPE
ORDER BY TOTAL_REVENUE DESC;

-- Food Item Profitability Analysis:

ALTER TABLE FOOD_ITEMS
ADD COLUMN COST_PRICE DECIMAL(10,2);

SELECT
    f.FOOD_ID,
    f.FOOD_NAME,

    SUM(oi.QUANTITY) AS TOTAL_QUANTITY_SOLD,

    ROUND(SUM(oi.QUANTITY * oi.UNIT_PRICE), 2)
        AS TOTAL_REVENUE,

    ROUND(SUM(oi.QUANTITY * f.COST_PRICE), 2)
        AS TOTAL_COST,

    ROUND(
        SUM(oi.QUANTITY * (oi.UNIT_PRICE - f.COST_PRICE)),
        2
    ) AS TOTAL_PROFIT

FROM FOOD_ITEMS f
JOIN ORDER_ITEMS oi
    ON f.FOOD_ID = oi.FOOD_ID
JOIN ORDERS o
    ON oi.ORDER_ID = o.ORDER_ID

WHERE o.ORDER_STATUS <> 'Cancelled'
GROUP BY f.FOOD_ID, f.FOOD_NAME
ORDER BY TOTAL_PROFIT DESC;

-- add cost_price data..

UPDATE FOOD_ITEMS
SET COST_PRICE = CASE FOOD_ID

    WHEN 1 THEN 80.00
    WHEN 2 THEN 120.00
    WHEN 3 THEN 150.00
    WHEN 4 THEN 90.00
    WHEN 5 THEN 110.00
    WHEN 6 THEN 70.00
    WHEN 7 THEN 100.00
    WHEN 8 THEN 130.00
    WHEN 9 THEN 160.00
    WHEN 10 THEN 140.00

    WHEN 11 THEN 90.00
    WHEN 12 THEN 110.00
    WHEN 13 THEN 130.00
    WHEN 14 THEN 150.00
    WHEN 15 THEN 180.00
    WHEN 16 THEN 100.00
    WHEN 17 THEN 120.00
    WHEN 18 THEN 140.00
    WHEN 19 THEN 160.00
    WHEN 20 THEN 200.00

    WHEN 21 THEN 60.00
    WHEN 22 THEN 80.00
    WHEN 23 THEN 100.00
    WHEN 24 THEN 120.00
    WHEN 25 THEN 140.00
    WHEN 26 THEN 70.00
    WHEN 27 THEN 90.00
    WHEN 28 THEN 110.00
    WHEN 29 THEN 130.00
    WHEN 30 THEN 150.00

    WHEN 31 THEN 100.00
    WHEN 32 THEN 120.00
    WHEN 33 THEN 140.00
    WHEN 34 THEN 160.00
    WHEN 35 THEN 180.00
    WHEN 36 THEN 110.00
    WHEN 37 THEN 130.00
    WHEN 38 THEN 150.00
    WHEN 39 THEN 170.00
    WHEN 40 THEN 190.00

    WHEN 41 THEN 50.00
    WHEN 42 THEN 70.00
    WHEN 43 THEN 90.00
    WHEN 44 THEN 110.00
    WHEN 45 THEN 130.00
    WHEN 46 THEN 60.00
    WHEN 47 THEN 80.00
    WHEN 48 THEN 100.00
    WHEN 49 THEN 120.00
    WHEN 50 THEN 140.00

    WHEN 51 THEN 40.00
    WHEN 52 THEN 60.00
    WHEN 53 THEN 80.00
    WHEN 54 THEN 100.00
    WHEN 55 THEN 120.00
    WHEN 56 THEN 50.00
    WHEN 57 THEN 70.00
    WHEN 58 THEN 90.00
    WHEN 59 THEN 110.00
    WHEN 60 THEN 130.00

END
WHERE FOOD_ID BETWEEN 1 AND 60;

SELECT
    FOOD_ID,
    FOOD_NAME,
    COST_PRICE
FROM FOOD_ITEMS
ORDER BY FOOD_ID;
-- Check Missing Cost Prices:
SELECT *
FROM FOOD_ITEMS
WHERE COST_PRICE IS NULL;

 -- Order Cancellation Analysis:
 
 SELECT
    COUNT(*) AS TOTAL_ORDERS,

    SUM(
        CASE
            WHEN ORDER_STATUS = 'Cancelled'
            THEN 1 ELSE 0
        END
    ) AS CANCELLED_ORDERS,

    ROUND(
        SUM(
            CASE
                WHEN ORDER_STATUS = 'Cancelled'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS CANCELLATION_PERCENTAGE

FROM ORDERS;

-- Discount Impact Analysis:

SELECT
    COUNT(*) AS TOTAL_BILLS,

    ROUND(SUM(SUBTOTAL), 2) AS TOTAL_SUBTOTAL,

    ROUND(SUM(DISCOUNT_AMOUNT), 2) AS TOTAL_DISCOUNT,

    ROUND(SUM(GRAND_TOTAL), 2) AS FINAL_REVENUE,

    ROUND(
        SUM(DISCOUNT_AMOUNT) * 100.0 /
        NULLIF(SUM(SUBTOTAL), 0),
        2
    ) AS DISCOUNT_PERCENTAGE

FROM BILLS;

-- Restaurant Performance Ranking:

WITH RESTAURANT_PERFORMANCE AS
(
    SELECT
        r.RESTAURANT_ID,
        r.RESTAURANT_NAME,

        COUNT(b.BILL_ID) AS TOTAL_ORDERS,

        ROUND(SUM(b.GRAND_TOTAL), 2) AS TOTAL_REVENUE,

        ROUND(AVG(b.GRAND_TOTAL), 2) AS AVERAGE_ORDER_VALUE

    FROM RESTAURANTS r
    JOIN ORDERS o
        ON r.RESTAURANT_ID = o.RESTAURANT_ID
    JOIN BILLS b
        ON o.ORDER_ID = b.ORDER_ID

    GROUP BY r.RESTAURANT_ID, r.RESTAURANT_NAME
)
SELECT
    *,
    DENSE_RANK() OVER
    (
        ORDER BY TOTAL_REVENUE DESC
    ) AS RESTAURANT_RANK
FROM RESTAURANT_PERFORMANCE
ORDER BY RESTAURANT_RANK;

-- views......
-- Restaurant Sales View:

CREATE VIEW RESTAURANT_SALES_VIEW AS

SELECT
    r.RESTAURANT_ID,
    r.RESTAURANT_NAME,

    COUNT(b.BILL_ID) AS TOTAL_ORDERS,

    ROUND(SUM(b.GRAND_TOTAL), 2) AS TOTAL_REVENUE,

    ROUND(AVG(b.GRAND_TOTAL), 2) AS AVERAGE_ORDER_VALUE

FROM RESTAURANTS r

JOIN ORDERS o
    ON r.RESTAURANT_ID = o.RESTAURANT_ID

JOIN BILLS b
    ON o.ORDER_ID = b.ORDER_ID

GROUP BY
    r.RESTAURANT_ID,
    r.RESTAURANT_NAME;
    
    SELECT *
FROM RESTAURANT_SALES_VIEW;

SHOW CREATE VIEW RESTAURANT_SALES_VIEW;

-- Customer Spending View:

CREATE VIEW CUSTOMER_SPENDING_VIEW AS

SELECT
    c.CUSTOMER_ID,
    c.CUSTOMER_NAME,
    c.CITY,

    COUNT(b.BILL_ID) AS TOTAL_ORDERS,

    ROUND(SUM(b.GRAND_TOTAL), 2) AS TOTAL_SPENDING,

    ROUND(AVG(b.GRAND_TOTAL), 2) AS AVERAGE_ORDER_VALUE

FROM CUSTOMERS c

JOIN ORDERS o
    ON c.CUSTOMER_ID = o.CUSTOMER_ID

JOIN BILLS b
    ON o.ORDER_ID = b.ORDER_ID

GROUP BY
    c.CUSTOMER_ID,
    c.CUSTOMER_NAME,
    c.CITY;
    
    SELECT *
FROM CUSTOMER_SPENDING_VIEW
ORDER BY TOTAL_SPENDING DESC;

-- Monthly Revenue View:

CREATE VIEW MONTHLY_REVENUE_VIEW AS

SELECT
    YEAR(BILL_DATE) AS SALES_YEAR,
    MONTH(BILL_DATE) AS SALES_MONTH,
    MONTHNAME(BILL_DATE) AS MONTH_NAME,

    COUNT(*) AS TOTAL_BILLS,

    ROUND(SUM(GRAND_TOTAL), 2) AS MONTHLY_REVENUE

FROM BILLS

GROUP BY
    YEAR(BILL_DATE),
    MONTH(BILL_DATE),
    MONTHNAME(BILL_DATE);
    
    SELECT *
FROM MONTHLY_REVENUE_VIEW
ORDER BY SALES_YEAR, SALES_MONTH;

-- check all creating views:

SHOW FULL TABLES
WHERE TABLE_TYPE = 'VIEW';

-- Stored Procedure:

-- First Stored Procedure – Get All Orders:

DELIMITER //

CREATE PROCEDURE GET_ALL_ORDERS()
BEGIN

    SELECT *
    FROM ORDERS;

END //

DELIMITER ;

CALL GET_ALL_ORDERS();

-- Restaurant-wise Revenue Procedure:

DELIMITER //

CREATE PROCEDURE GET_RESTAURANT_REVENUE()
BEGIN

    SELECT
        r.RESTAURANT_ID,
        r.RESTAURANT_NAME,

        COUNT(b.BILL_ID) AS TOTAL_ORDERS,

        ROUND(SUM(b.GRAND_TOTAL), 2) AS TOTAL_REVENUE

    FROM RESTAURANTS r

    JOIN ORDERS o
        ON r.RESTAURANT_ID = o.RESTAURANT_ID

    JOIN BILLS b
        ON o.ORDER_ID = b.ORDER_ID

    GROUP BY
        r.RESTAURANT_ID,
        r.RESTAURANT_NAME

    ORDER BY TOTAL_REVENUE DESC;

END //

DELIMITER ;

CALL GET_RESTAURANT_REVENUE();

-- Customer Spending Procedure:

DELIMITER //

CREATE PROCEDURE GET_CUSTOMER_SPENDING()
BEGIN

    SELECT
        c.CUSTOMER_ID,
        c.CUSTOMER_NAME,
        c.CITY,

        COUNT(b.BILL_ID) AS TOTAL_ORDERS,

        ROUND(SUM(b.GRAND_TOTAL), 2) AS TOTAL_SPENDING

    FROM CUSTOMERS c

    JOIN ORDERS o
        ON c.CUSTOMER_ID = o.CUSTOMER_ID

    JOIN BILLS b
        ON o.ORDER_ID = b.ORDER_ID

    GROUP BY
        c.CUSTOMER_ID,
        c.CUSTOMER_NAME,
        c.CITY

    ORDER BY TOTAL_SPENDING DESC;

END //

DELIMITER ;

CALL GET_CUSTOMER_SPENDING();

-- check all stored procedure..

SHOW PROCEDURE STATUS
WHERE DB = 'RESTAURANT_ANALYTICS';

-- Stored Procedures with IN Parameters:

-- Restaurant-wise Revenue using IN Parameter:

DELIMITER //

CREATE PROCEDURE GET_RESTAURANT_BY_ID(
    IN P_RESTAURANT_ID INT
)
BEGIN

    SELECT
        r.RESTAURANT_ID,
        r.RESTAURANT_NAME,
        COUNT(b.BILL_ID) AS TOTAL_ORDERS,
        ROUND(SUM(b.GRAND_TOTAL), 2) AS TOTAL_REVENUE,
        ROUND(AVG(b.GRAND_TOTAL), 2) AS AVERAGE_ORDER_VALUE

    FROM RESTAURANTS r

    JOIN ORDERS o
        ON r.RESTAURANT_ID = o.RESTAURANT_ID

    JOIN BILLS b
        ON o.ORDER_ID = b.ORDER_ID

    WHERE r.RESTAURANT_ID = P_RESTAURANT_ID

    GROUP BY
        r.RESTAURANT_ID,
        r.RESTAURANT_NAME;

END //

DELIMITER ;


CALL GET_RESTAURANT_BY_ID(1);

CALL GET_RESTAURANT_BY_ID(2);

CALL GET_RESTAURANT_BY_ID(3);

-- Customer Spending using IN Parameter:

DELIMITER //

CREATE PROCEDURE GET_CUSTOMER_BY_ID(
    IN P_CUSTOMER_ID INT
)
BEGIN

    SELECT
        c.CUSTOMER_ID,
        c.CUSTOMER_NAME,
        c.CITY,

        COUNT(b.BILL_ID) AS TOTAL_ORDERS,

        ROUND(SUM(b.GRAND_TOTAL), 2) AS TOTAL_SPENDING

    FROM CUSTOMERS c

    JOIN ORDERS o
        ON c.CUSTOMER_ID = o.CUSTOMER_ID

    JOIN BILLS b
        ON o.ORDER_ID = b.ORDER_ID

    WHERE c.CUSTOMER_ID = P_CUSTOMER_ID

    GROUP BY
        c.CUSTOMER_ID,
        c.CUSTOMER_NAME,
        c.CITY;

END //

DELIMITER ;

CALL GET_CUSTOMER_BY_ID(10);

CALL GET_RESTAURANT_BY_ID(1);

CALL GET_RESTAURANT_BY_ID(2);

CALL GET_CUSTOMER_BY_ID(10);

CALL GET_CUSTOMER_BY_ID(20);  # this stored procedure don't show anything 


SELECT *
FROM CUSTOMERS
WHERE CUSTOMER_ID IN (10, 20);

SELECT
    c.CUSTOMER_ID,
    c.CUSTOMER_NAME,
    o.ORDER_ID,
    o.ORDER_STATUS,
    b.BILL_ID,
    b.GRAND_TOTAL

FROM CUSTOMERS c

LEFT JOIN ORDERS o
    ON c.CUSTOMER_ID = o.CUSTOMER_ID

LEFT JOIN BILLS b
    ON o.ORDER_ID = b.ORDER_ID

WHERE c.CUSTOMER_ID IN (10, 20);

DROP PROCEDURE IF EXISTS GET_CUSTOMER_BY_ID;

DELIMITER //

CREATE PROCEDURE GET_CUSTOMER_BY_ID(
    IN P_CUSTOMER_ID INT
)
BEGIN

    SELECT
        c.CUSTOMER_ID,
        c.CUSTOMER_NAME,
        c.CITY,

        COUNT(DISTINCT o.ORDER_ID) AS TOTAL_ORDERS,

        COUNT(DISTINCT b.BILL_ID) AS TOTAL_BILLED_ORDERS,

        COALESCE(
            ROUND(SUM(b.GRAND_TOTAL), 2), 0
        ) AS TOTAL_SPENDING

    FROM CUSTOMERS c

    LEFT JOIN ORDERS o
        ON c.CUSTOMER_ID = o.CUSTOMER_ID

    LEFT JOIN BILLS b
        ON o.ORDER_ID = b.ORDER_ID

    WHERE c.CUSTOMER_ID = P_CUSTOMER_ID

    GROUP BY
        c.CUSTOMER_ID,
        c.CUSTOMER_NAME,
        c.CITY;

END //

DELIMITER ;

CALL GET_CUSTOMER_BY_ID(10);

CALL GET_CUSTOMER_BY_ID(20);  # i will fixed this ..

-- OUT Parameter in MySQL:

-- Create Procedure – Total Revenue:

DELIMITER //

CREATE PROCEDURE GET_TOTAL_REVENUE(
    OUT P_TOTAL_REVENUE DECIMAL(12,2)
)
BEGIN

    SELECT
        COALESCE(SUM(GRAND_TOTAL), 0)
    INTO P_TOTAL_REVENUE
    FROM BILLS;

END //

DELIMITER ;

CALL GET_TOTAL_REVENUE(@TOTAL);

SELECT @TOTAL AS TOTAL_REVENUE;


-- Create Procedure – Total Customers:

DELIMITER //

CREATE PROCEDURE GET_TOTAL_CUSTOMERS(
    OUT P_CUSTOMER_COUNT INT
)
BEGIN

    SELECT COUNT(*)
    INTO P_CUSTOMER_COUNT
    FROM CUSTOMERS;

END //

DELIMITER ;

CALL GET_TOTAL_CUSTOMERS(@CUSTOMER_COUNT);

SELECT @CUSTOMER_COUNT AS TOTAL_CUSTOMERS;

SHOW PROCEDURE STATUS
WHERE DB = 'RESTAURANT_ANALYTICS';

-- INOUT Parameter in MySQL:

-- Add Tax to Bill Amount:

DELIMITER //

CREATE PROCEDURE CALCULATE_TAX(
    INOUT P_AMOUNT DECIMAL(10,2)
)
BEGIN

    SET P_AMOUNT = P_AMOUNT + (P_AMOUNT * 0.05);

END //

DELIMITER ;

SET @AMOUNT = 1000;

CALL CALCULATE_TAX(@AMOUNT);

SELECT @AMOUNT AS FINAL_AMOUNT;

-- User-Defined Functions (UDF) in MySQL:

-- Function – Calculate Food Profit:

DELIMITER //

CREATE FUNCTION CALCULATE_PROFIT(
    P_SELLING_PRICE DECIMAL(10,2),
    P_COST_PRICE DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN

    DECLARE V_PROFIT DECIMAL(10,2);

    SET V_PROFIT = P_SELLING_PRICE - P_COST_PRICE;

    RETURN V_PROFIT;

END //

DELIMITER ;

SELECT CALCULATE_PROFIT(200, 120) AS FOOD_PROFIT;

-- Function – Calculate Tax:

DELIMITER //

CREATE FUNCTION CALCULATE_TAX_AMOUNT(
    P_AMOUNT DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN

    RETURN P_AMOUNT * 0.05;

END //

DELIMITER ;

SELECT CALCULATE_TAX_AMOUNT(1000) AS TAX_AMOUNT;

-- this function use in table..

SELECT
    f.FOOD_ID,
    f.FOOD_NAME,
    f.COST_PRICE,

    oi.UNIT_PRICE AS SELLING_PRICE,

    CALCULATE_PROFIT(
        oi.UNIT_PRICE,
        f.COST_PRICE
    ) AS PROFIT_PER_ITEM

FROM FOOD_ITEMS f

JOIN ORDER_ITEMS oi
    ON f.FOOD_ID = oi.FOOD_ID

LIMIT 1000;

-- Function Create - CALCULATE_DISCOUNT:

DELIMITER //

CREATE FUNCTION CALCULATE_DISCOUNT(P_AMOUNT DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN P_AMOUNT * 0.10;
END //

DELIMITER ;

SHOW FUNCTION STATUS
WHERE Db = 'restaurant_analytics'
AND Name = 'CALCULATE_DISCOUNT';

SELECT CALCULATE_DISCOUNT(1000) AS DISCOUNT_AMOUNT;

-- Calculate Total Profit Using Function:

SELECT
    f.FOOD_ID,
    f.FOOD_NAME,

    SUM(oi.QUANTITY) AS TOTAL_QUANTITY,

    ROUND(
        SUM(
            CALCULATE_PROFIT(oi.UNIT_PRICE, f.COST_PRICE)
            * oi.QUANTITY
        ), 2
    ) AS TOTAL_PROFIT

FROM FOOD_ITEMS f

JOIN ORDER_ITEMS oi
    ON f.FOOD_ID = oi.FOOD_ID

JOIN ORDERS o
    ON oi.ORDER_ID = o.ORDER_ID

WHERE o.ORDER_STATUS <> 'Cancelled'

GROUP BY
    f.FOOD_ID,
    f.FOOD_NAME

ORDER BY TOTAL_PROFIT DESC;

-- Create Profit Margin Function:
DELIMITER //

CREATE FUNCTION CALCULATE_PROFIT_MARGIN(
    P_SELLING_PRICE DECIMAL(10,2),
    P_COST_PRICE DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN (
        (P_SELLING_PRICE - P_COST_PRICE)
        / P_SELLING_PRICE
    ) * 100;
END //

DELIMITER ;

SELECT CALCULATE_PROFIT_MARGIN(100, 60) AS PROFIT_MARGIN;

-- Apply Profit Margin on Restaurant Data:

SELECT
    f.FOOD_ID,
    f.FOOD_NAME,
    f.COST_PRICE,

    oi.UNIT_PRICE AS SELLING_PRICE,

    CALCULATE_PROFIT(
        oi.UNIT_PRICE,
        f.COST_PRICE
    ) AS PROFIT,

    CALCULATE_PROFIT_MARGIN(
        oi.UNIT_PRICE,
        f.COST_PRICE
    ) AS PROFIT_MARGIN

FROM FOOD_ITEMS f

JOIN ORDER_ITEMS oi
    ON f.FOOD_ID = oi.FOOD_ID

JOIN ORDERS o
    ON oi.ORDER_ID = o.ORDER_ID

WHERE o.ORDER_STATUS <> 'Cancelled'

ORDER BY PROFIT_MARGIN DESC; # Profit margin ke basis par food items ranking...

use restaurant_analytics;
-- SQL Triggers:

-- First Trigger – BEFORE INSERT:

DELIMITER //

CREATE TRIGGER BEFORE_ORDER_INSERT
BEFORE INSERT ON ORDERS
FOR EACH ROW
BEGIN
    IF NEW.ORDER_STATUS IS NULL THEN
        SET NEW.ORDER_STATUS = 'Pending';
    END IF;
END //

DELIMITER ;

-- checking trigger is running  or not  :

SHOW TRIGGERS
FROM RESTAURANT_ANALYTICS;

-- AFTER INSERT Trigger:

-- Audit Table Create:

CREATE TABLE ORDER_AUDIT_LOG (
    LOG_ID INT PRIMARY KEY AUTO_INCREMENT,
    ORDER_ID INT,
    ACTION_TYPE VARCHAR(50),
    ACTION_DATE DATETIME DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE TRIGGER AFTER_ORDER_INSERT
AFTER INSERT ON ORDERS
FOR EACH ROW
BEGIN
    INSERT INTO ORDER_AUDIT_LOG (
        ORDER_ID,
        ACTION_TYPE
    )
    VALUES (
        NEW.ORDER_ID,
        'NEW ORDER CREATED'
    );
END //

DELIMITER ;

-- checking trigger :

SHOW TRIGGERS
FROM RESTAURANT_ANALYTICS;

-- Trigger Testing:

SELECT CUSTOMER_ID
FROM CUSTOMERS
LIMIT 5;

SELECT RESTAURANT_ID
FROM RESTAURANTS
LIMIT 5;

SELECT EMPLOYEE_ID
FROM EMPLOYEES
LIMIT 5;

INSERT INTO ORDERS
(
    CUSTOMER_ID,
    RESTAURANT_ID,
    EMPLOYEE_ID,
    ORDER_TYPE,
    ORDER_STATUS
)
VALUES
(
    1,
    1,
    1,
    'Takeaway',
    'Pending'
);

SELECT *
FROM ORDER_AUDIT_LOG;


-- BEFORE UPDATE Trigger:

DELIMITER //

CREATE TRIGGER BEFORE_ORDER_UPDATE
BEFORE UPDATE ON ORDERS
FOR EACH ROW
BEGIN
    IF NEW.ORDER_STATUS IS NULL THEN
        SET NEW.ORDER_STATUS = OLD.ORDER_STATUS;
    END IF;
END //

DELIMITER ;

SHOW TRIGGERS
FROM RESTAURANT_ANALYTICS;

-- AFTER UPDATE Trigger:

-- Audit Table Update:

ALTER TABLE ORDER_AUDIT_LOG
ADD COLUMN OLD_STATUS VARCHAR(30),
ADD COLUMN NEW_STATUS VARCHAR(30);

DELIMITER //

CREATE TRIGGER AFTER_ORDER_UPDATE
AFTER UPDATE ON ORDERS
FOR EACH ROW
BEGIN
    IF OLD.ORDER_STATUS <> NEW.ORDER_STATUS THEN

        INSERT INTO ORDER_AUDIT_LOG
        (
            ORDER_ID,
            ACTION_TYPE,
            OLD_STATUS,
            NEW_STATUS
        )
        VALUES
        (
            NEW.ORDER_ID,
            'ORDER STATUS UPDATED',
            OLD.ORDER_STATUS,
            NEW.ORDER_STATUS
        );

    END IF;
END //

DELIMITER ;

-- BEFORE DELETE Trigger:

DELIMITER //

CREATE TRIGGER BEFORE_ORDER_DELETE
BEFORE DELETE ON ORDERS
FOR EACH ROW
BEGIN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Order deletion is not allowed!';
END //

DELIMITER ;

SHOW TRIGGERS
FROM RESTAURANT_ANALYTICS;


-- AFTER DELETE Trigger:

-- Test Table Create:

CREATE TABLE ORDER_DELETE_LOG (
    LOG_ID INT PRIMARY KEY AUTO_INCREMENT,
    ORDER_ID INT,
    DELETED_DATE DATETIME DEFAULT CURRENT_TIMESTAMP,
    ACTION_TYPE VARCHAR(50)
);


DELIMITER //

CREATE TRIGGER AFTER_ORDER_DELETE
AFTER DELETE ON ORDERS
FOR EACH ROW
BEGIN
    INSERT INTO ORDER_DELETE_LOG
    (
        ORDER_ID,
        ACTION_TYPE
    )
    VALUES
    (
        OLD.ORDER_ID,
        'ORDER DELETED'
    );
END //

DELIMITER ;

-- checking all trigger :

SHOW TRIGGERS
FROM RESTAURANT_ANALYTICS;

-- Trigger Definition:

SHOW CREATE TRIGGER AFTER_ORDER_UPDATE;

-- CTE :

/*WITH CTE_NAME AS
(
    SELECT column1, column2
    FROM TABLE_NAME
)
SELECT *
FROM CTE_NAME;*/

WITH HIGH_VALUE_BILLS AS
(
    SELECT
        BILL_DATE,
        GRAND_TOTAL
    FROM BILLS
    WHERE GRAND_TOTAL >= 1000
)

SELECT *
FROM HIGH_VALUE_BILLS;

-- Multiple CTEs:

WITH BILL_DETAILS AS
(
    SELECT
        YEAR(BILL_DATE) AS BILL_YEAR,
        MONTH(BILL_DATE) AS BILL_MONTH,
        GRAND_TOTAL
    FROM BILLS
),

MONTHLY_REVENUE AS
(
    SELECT
        BILL_YEAR,
        BILL_MONTH,
        COUNT(*) AS TOTAL_BILLS,
        SUM(GRAND_TOTAL) AS TOTAL_REVENUE
    FROM BILL_DETAILS
    GROUP BY BILL_YEAR, BILL_MONTH
)

SELECT
    BILL_YEAR,
    BILL_MONTH,
    TOTAL_BILLS,
    TOTAL_REVENUE
FROM MONTHLY_REVENUE
ORDER BY BILL_YEAR, BILL_MONTH;

-- CTE with JOIN:

WITH CUSTOMER_SPENDING AS
(
    SELECT
        o.CUSTOMER_ID,
        COUNT(b.BILL_ID) AS TOTAL_BILLS,
        SUM(b.GRAND_TOTAL) AS TOTAL_SPENDING

    FROM ORDERS o

    INNER JOIN BILLS b
        ON o.ORDER_ID = b.ORDER_ID

    GROUP BY o.CUSTOMER_ID
)

SELECT
    c.CUSTOMER_ID,
    c.CUSTOMER_NAME,
    c.CITY,
    cs.TOTAL_BILLS,
    cs.TOTAL_SPENDING

FROM CUSTOMERS c

INNER JOIN CUSTOMER_SPENDING cs
    ON c.CUSTOMER_ID = cs.CUSTOMER_ID

ORDER BY cs.TOTAL_SPENDING DESC;

-- CTE with GROUP BY and HAVING:

WITH CUSTOMER_REVENUE AS
(
    SELECT
        o.CUSTOMER_ID,
        SUM(b.GRAND_TOTAL) AS TOTAL_SPENDING,
        COUNT(b.BILL_ID) AS TOTAL_BILLS

    FROM ORDERS o

    INNER JOIN BILLS b
        ON o.ORDER_ID = b.ORDER_ID

    GROUP BY o.CUSTOMER_ID

    HAVING SUM(b.GRAND_TOTAL) > 5000
)

SELECT
    c.CUSTOMER_ID,
    c.CUSTOMER_NAME,
    c.CITY,
    cr.TOTAL_BILLS,
    cr.TOTAL_SPENDING

FROM CUSTOMERS c

INNER JOIN CUSTOMER_REVENUE cr
    ON c.CUSTOMER_ID = cr.CUSTOMER_ID

ORDER BY cr.TOTAL_SPENDING DESC;

-- Recursive CTE:

WITH RECURSIVE NUMBER_SEQUENCE AS
(
    SELECT 1 AS NUM

    UNION ALL

    SELECT NUM + 1
    FROM NUMBER_SEQUENCE
    WHERE NUM < 10
)

SELECT *
FROM NUMBER_SEQUENCE;
