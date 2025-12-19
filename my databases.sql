-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 19, 2025 at 08:14 AM
-- Server version: 8.3.0
-- PHP Version: 8.2.18

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `client_master`
--
CREATE DATABASE IF NOT EXISTS `client_master` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `client_master`;
--
-- Database: `company`
--
CREATE DATABASE IF NOT EXISTS `company` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `company`;

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
CREATE TABLE IF NOT EXISTS `department` (
  `depaetment_id` int DEFAULT NULL,
  `department_name` varchar(30) DEFAULT NULL,
  `manager_id` int DEFAULT NULL,
  `location_id` int DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`depaetment_id`, `department_name`, `manager_id`, `location_id`) VALUES
(10, 'administration', 200, 1700),
(20, 'marketing', 201, 1800),
(50, 'shippng', 124, 1500);

-- --------------------------------------------------------

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
CREATE TABLE IF NOT EXISTS `employee` (
  `employee_id` int DEFAULT NULL,
  `last_name` varchar(25) DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `hire_date` varchar(40) DEFAULT NULL,
  `job_id` varchar(30) DEFAULT NULL,
  `salary` float DEFAULT NULL,
  `commision_percent` float DEFAULT NULL,
  `manager_id` int DEFAULT NULL,
  `department_id` int DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `employee`
--

INSERT INTO `employee` (`employee_id`, `last_name`, `phone_number`, `hire_date`, `job_id`, `salary`, `commision_percent`, `manager_id`, `department_id`) VALUES
(100, 'balgeri', '515.123.1421', '2017-02-11', 'ad_pres', 24000, 0.9, 0, 90),
(101, 'atmuri', '515.124.1431', '2017-03-02', 'ad_vp', 17000, 0.9, 100, 90),
(102, 'agarwal', '514.123.1543', '2017-03-02', 'ad_vp', 17000, 0.9, 100, 90),
(103, 'rathore', '515.124.1421', '2017-03-02', 'it_prog', 9000, 0.6, 102, 60),
(104, 'devunuri', '514.152.1278', '2017-03-02', 'it_prog', 6000, 0.6, 103, 60),
(107, ' ', '512.123.1234', '2017-03-02', 'it_prog', 4200, 0.6, 103, 60),
(124, ' ', '513.235', '2016-11-09', 'st_m', 5800, 0.5, 100, 50),
(142, ' ', '512.124.2345', '2017-03-02', 'st_clerk', 3100, 0.5, 124, 50),
(143, 'g', '512.123.1245', '2017-03-02', 'st_clerk', 2600, 0.5, 124, 50),
(144, 'singh', ' ', '2017-03-02', 'st_clerk', 2500, 0.5, 124, 50);
--
-- Database: `customer`
--
CREATE DATABASE IF NOT EXISTS `customer` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `customer`;

-- --------------------------------------------------------

--
-- Table structure for table `client12`
--

DROP TABLE IF EXISTS `client12`;
CREATE TABLE IF NOT EXISTS `client12` (
  `clientNO` int DEFAULT NULL,
  `name` varchar(7) DEFAULT NULL,
  `address` varchar(11) DEFAULT NULL,
  `city` varchar(8) DEFAULT NULL,
  `state` varchar(4) DEFAULT NULL,
  `balance` varchar(12) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `client12`
--

INSERT INTO `client12` (`clientNO`, `name`, `address`, `city`, `state`, `balance`) VALUES
(1, 'jolly', 'jolli12@gma', 'kigali', 'rwan', '12000'),
(12, 'ruth', 'rutha@gmail', 'nyagatar', 'rwan', '15000'),
(13, 'vicky', 'vick@gmail.', 'huye', 'rwan', '20000'),
(14, 'emma', 'emma@gmail.', 'nyamata', 'rwan', '2000'),
(14, 'anna', 'anna@gmail.', 'gatsibo', 'rwan', '1000');

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
CREATE TABLE IF NOT EXISTS `departments` (
  `dept_id` int DEFAULT NULL,
  `deptname` varchar(17) DEFAULT NULL,
  `deptlocation` varchar(9) DEFAULT NULL,
  `tel` int DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`dept_id`, `deptname`, `deptlocation`, `tel`) VALUES
(111, 'bit', 'huye', 79997345),
(112, 'finance', 'gikondo', 78897345),
(113, 'banking', 'gikondo', 788976545),
(114, 'vet', 'busogo', 788976665),
(115, 'mcr', 'nyagatare', 78897666);

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
CREATE TABLE IF NOT EXISTS `employees` (
  `employ_id` int DEFAULT NULL,
  `employname` varchar(11) DEFAULT NULL,
  `salary` varchar(14) DEFAULT NULL,
  `tel` int DEFAULT NULL,
  `deptname` varchar(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`employ_id`, `employname`, `salary`, `tel`, `deptname`) VALUES
(121, 'kiiza', '120000', 789923421, 'finance'),
(122, 'mukasa', '20000', 789923434, 'bit'),
(123, 'musa', '1000', 2147483647, 'banking'),
(124, 'maya', '11000', 2147483647, 'mcr'),
(125, 'mya', '15000', 788923434, 'vet');

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `student`;
CREATE TABLE IF NOT EXISTS `student` (
  `studentId` int DEFAULT NULL,
  `fullnames` varchar(25) DEFAULT NULL,
  `gender` varchar(6) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `department` varchar(30) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`studentId`, `fullnames`, `gender`, `age`, `department`) VALUES
(11, 'nana uwase', 'f', 20, 'accounting');
--
-- Database: `energyplafom`
--
CREATE DATABASE IF NOT EXISTS `energyplafom` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `energyplafom`;

-- --------------------------------------------------------

--
-- Table structure for table `cusomers`
--

DROP TABLE IF EXISTS `cusomers`;
CREATE TABLE IF NOT EXISTS `cusomers` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(250) DEFAULT NULL,
  `email` varchar(250) DEFAULT NULL,
  `phone` varchar(250) DEFAULT NULL,
  `address` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `energyrecord`
--

DROP TABLE IF EXISTS `energyrecord`;
CREATE TABLE IF NOT EXISTS `energyrecord` (
  `record_id` int NOT NULL AUTO_INCREMENT,
  `meter_id` int DEFAULT NULL,
  `timestamp` varchar(250) DEFAULT NULL,
  `energy_generated` varchar(250) DEFAULT NULL,
  `energy_consumed` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`record_id`),
  KEY `meter_id` (`meter_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `energysource`
--

DROP TABLE IF EXISTS `energysource`;
CREATE TABLE IF NOT EXISTS `energysource` (
  `source_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(250) DEFAULT NULL,
  `type` varchar(250) DEFAULT NULL,
  `capacity_kw` varchar(250) DEFAULT NULL,
  `location` varchar(250) DEFAULT NULL,
  `status` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`source_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `meter`
--

DROP TABLE IF EXISTS `meter`;
CREATE TABLE IF NOT EXISTS `meter` (
  `meter_id` int NOT NULL AUTO_INCREMENT,
  `meter_number` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `source_id` int DEFAULT NULL,
  `installation_date` varchar(250) DEFAULT NULL,
  `status` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`meter_id`),
  KEY `user_id` (`user_id`),
  KEY `source_id` (`source_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
CREATE TABLE IF NOT EXISTS `user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `name`, `email`, `password`, `role`, `phone`) VALUES
(1, 'admin', 'admin@gmail.com', '123', 'admin', '0000000000'),
(4, 'Esperance', 'espe@gmail.com', '1111', 'Employee', '0780999999'),
(3, 'GIANT', 'olaa@gmail.com', '12121', 'Customer', '0780000000');
--
-- Database: `jonathandavid`
--
CREATE DATABASE IF NOT EXISTS `jonathandavid` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `jonathandavid`;

-- --------------------------------------------------------

--
-- Table structure for table `peace`
--

DROP TABLE IF EXISTS `peace`;
CREATE TABLE IF NOT EXISTS `peace` (
  `Id` int DEFAULT NULL,
  `name` varchar(4) DEFAULT NULL,
  `email` varchar(6) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
--
-- Database: `ruhande`
--
CREATE DATABASE IF NOT EXISTS `ruhande` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `ruhande`;

-- --------------------------------------------------------

--
-- Table structure for table `karangazi`
--

DROP TABLE IF EXISTS `karangazi`;
CREATE TABLE IF NOT EXISTS `karangazi` (
  `ID` int DEFAULT NULL,
  `FNAME` char(10) DEFAULT NULL,
  `LNAME` char(11) DEFAULT NULL,
  `GENDER` char(13) DEFAULT NULL,
  `PROV` char(11) DEFAULT NULL,
  `DISTRIC` char(14) DEFAULT NULL,
  `SECT` char(15) DEFAULT NULL,
  `CELL` char(16) DEFAULT NULL,
  `EMAIL` varchar(17) DEFAULT NULL,
  `TEL` int DEFAULT NULL,
  `SCHOOLNAME` char(11) DEFAULT NULL,
  `RATIO` float DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `karangazi`
--

INSERT INTO `karangazi` (`ID`, `FNAME`, `LNAME`, `GENDER`, `PROV`, `DISTRIC`, `SECT`, `CELL`, `EMAIL`, `TEL`, `SCHOOLNAME`, `RATIO`) VALUES
(12, 'KANA', 'EMMY', 'M', 'WEST', 'NYABIHU', 'MUKAMIRA', 'MUKAMIRAII', 'EMMY12@GMAIL.COM', 2147483647, ' GS RAMBURA', 0.19),
(15, 'MUHOZA', 'JUD', 'M', 'NORTH', 'RULINDO', 'NYIRANGARAMA', 'GATEBE', 'MHZA@GMAIL.COM', 799876545, 'TVET TUMBA', 22),
(16, 'NAMARA', 'JOO', 'F', 'EAST', 'BUGESERA', 'NYAMATA', 'NYAMATA', 'JOONMA@GMAIL.COM', 785445342, 'UPN', 3.09),
(17, 'MIMI', 'YVE', 'M', ' NORTH', 'MUSANZE', 'NKOMA', 'MUKOTO', 'MIMI@GMAIL.COM', 72334455, 'GS RANGO', 9.09);

-- --------------------------------------------------------

--
-- Table structure for table `ngoma`
--

DROP TABLE IF EXISTS `ngoma`;
CREATE TABLE IF NOT EXISTS `ngoma` (
  `id` int NOT NULL,
  `f_name` char(250) DEFAULT NULL,
  `l_name` char(250) DEFAULT NULL,
  `gender` char(250) DEFAULT NULL,
  `province` char(250) DEFAULT NULL,
  `district` char(250) DEFAULT NULL,
  `sector` char(250) DEFAULT NULL,
  `cell` char(250) DEFAULT NULL,
  `email` char(250) DEFAULT NULL,
  `tel` int DEFAULT NULL,
  `MARKS` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `ngoma`
--

INSERT INTO `ngoma` (`id`, `f_name`, `l_name`, `gender`, `province`, `district`, `sector`, `cell`, `email`, `tel`, `MARKS`) VALUES
(2, 'musabika', 'fidele', 'm', 'north', 'burera', 'cyanika', 'kabyiniro', 'musabika@gmail.com', 787483647, 78),
(3, 'shukuru', 'eric', 'm', 'north', 'rulindo', 'kinihira', 'nyirangarama', 'shukuru@gmail.com', 789123456, 68),
(4, 'iranzi', 'claude', 'm', 'west', 'rusizi', 'rusizi', 'ruri', 'iranziclaude@gmail.com', 781234569, 80),
(6, 'kayitesi', 'belyse', 'f', 'east', 'rukomo', 'rukomo', 'mwombo', 'kayitesibelyse123@gmail.com', 789123456, 75),
(7, 'Munyarukundo', 'Joseph', 'm', 'westeast', 'karangazi', 'mwiko', 'kanzenze', 'munyarukundojoseph@gmail.com', 789654321, 88),
(8, 'mugisha', 'yves', 'm', 'west', 'kibari', 'muhoza', 'kajevuba', 'mugishayves100@gmail.com', 789123456, 90),
(9, 'rudasingwa', 'Allan', 'm', 'east', 'karangazi', 'rusizi', 'mwumba', 'allanrudasingwa@gmail.com', 789012345, 67),
(10, 'Rwigamba', 'Kenny', 'm', 'south', 'butare', 'tumba', 'kabatwa', 'kennylounge@gmail.com', 789065432, 72);

-- --------------------------------------------------------

--
-- Table structure for table `tumba`
--

DROP TABLE IF EXISTS `tumba`;
CREATE TABLE IF NOT EXISTS `tumba` (
  `id` int NOT NULL,
  `names` varchar(250) DEFAULT NULL,
  `email` varchar(12) DEFAULT NULL,
  `tel` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tumba`
--

INSERT INTO `tumba` (`id`, `names`, `email`, `tel`) VALUES
(1, 'mpumure', 'mpumure@gmai', 789243430),
(2, 'ella', 'ella@gmail.c', 78333456),
(3, 'onah', 'onah@gmail.c', 78333456);
--
-- Database: `school`
--
CREATE DATABASE IF NOT EXISTS `school` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `school`;

-- --------------------------------------------------------

--
-- Table structure for table `course`
--

DROP TABLE IF EXISTS `course`;
CREATE TABLE IF NOT EXISTS `course` (
  `courseID` int NOT NULL AUTO_INCREMENT,
  `coursename` varchar(8) DEFAULT NULL,
  `courselecture` varchar(9) DEFAULT NULL,
  `REGnbr` int DEFAULT NULL,
  PRIMARY KEY (`courseID`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `course1`
--

DROP TABLE IF EXISTS `course1`;
CREATE TABLE IF NOT EXISTS `course1` (
  `courseID` int NOT NULL AUTO_INCREMENT,
  `coursename` varchar(8) DEFAULT NULL,
  `courselecture` varchar(9) DEFAULT NULL,
  `REGnbr` int DEFAULT NULL,
  PRIMARY KEY (`courseID`),
  KEY `REGnbr` (`REGnbr`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `course1`
--

INSERT INTO `course1` (`courseID`, `coursename`, `courselecture`, `REGnbr`) VALUES
(1, 'finance', 'joseul', 11),
(2, 'POM', 'joel', 121),
(3, 'math', 'John', 232);

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `student`;
CREATE TABLE IF NOT EXISTS `student` (
  `REGnbr` int NOT NULL,
  `Fname` varchar(23) NOT NULL,
  `Lname` varchar(21) DEFAULT NULL,
  `marks` int DEFAULT NULL,
  `age` int DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`REGnbr`, `Fname`, `Lname`, `marks`, `age`) VALUES
(11, 'Espe', 'Mpumure', 70, NULL),
(11, 'Ellie', 'Mpundu', 80, NULL),
(11, 'Edueen', 'Mpore', 60, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `village`
--

DROP TABLE IF EXISTS `village`;
CREATE TABLE IF NOT EXISTS `village` (
  `vllnbr` int DEFAULT NULL,
  `vllname` varchar(7) DEFAULT NULL,
  `children_village` int DEFAULT NULL,
  `age` int DEFAULT NULL,
  UNIQUE KEY `vllname` (`vllname`)
) ;

--
-- Dumping data for table `village`
--

INSERT INTO `village` (`vllnbr`, `vllname`, `children_village`, `age`) VALUES
(12, 'karama', 100, 7),
(2, 'kama', 110, 10);
--
-- Database: `schoolb`
--
CREATE DATABASE IF NOT EXISTS `schoolb` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `schoolb`;
--
-- Database: `schoolb1`
--
CREATE DATABASE IF NOT EXISTS `schoolb1` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `schoolb1`;

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

DROP TABLE IF EXISTS `courses`;
CREATE TABLE IF NOT EXISTS `courses` (
  `courseid` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `teacherid` int DEFAULT NULL,
  PRIMARY KEY (`courseid`),
  KEY `teacherid` (`teacherid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `marks`
--

DROP TABLE IF EXISTS `marks`;
CREATE TABLE IF NOT EXISTS `marks` (
  `markid` int NOT NULL AUTO_INCREMENT,
  `studentid` int DEFAULT NULL,
  `courseid` int DEFAULT NULL,
  `mark` double DEFAULT NULL,
  PRIMARY KEY (`markid`),
  KEY `studentid` (`studentid`),
  KEY `courseid` (`courseid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `student`;
CREATE TABLE IF NOT EXISTS `student` (
  `studentid` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`studentid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `teacher`
--

DROP TABLE IF EXISTS `teacher`;
CREATE TABLE IF NOT EXISTS `teacher` (
  `teacherid` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`teacherid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
CREATE TABLE IF NOT EXISTS `user` (
  `userid` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `role` enum('admin','teacher','student') NOT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `username` (`username`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`userid`, `username`, `password`, `phone`, `email`, `role`) VALUES
(1, 'admin', 'admin123', '0780000000', 'admin@school.com', 'admin'),
(2, 'teacher1', 'teach123', '0781111111', 'teacher1@school.com', 'teacher'),
(3, 'student1', 'stud123', '0782222222', 'student1@school.com', 'student');
--
-- Database: `try`
--
CREATE DATABASE IF NOT EXISTS `try` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `try`;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
