-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 19, 2026 at 06:05 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dassystem`
--

-- --------------------------------------------------------

--
-- Table structure for table `barista`
--

CREATE TABLE `barista` (
  `userID` int(11) NOT NULL,
  `username` varchar(15) DEFAULT NULL,
  `password` varchar(8) DEFAULT NULL,
  `shift` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `barista`
--

INSERT INTO `barista` (`userID`, `username`, `password`, `shift`) VALUES
(201, 'barista1', 'barista4', 'Morning');

-- --------------------------------------------------------

--
-- Table structure for table `cashier`
--

CREATE TABLE `cashier` (
  `userID` int(11) NOT NULL,
  `username` varchar(15) DEFAULT NULL,
  `password` varchar(8) DEFAULT NULL,
  `shift` varchar(15) DEFAULT NULL,
  `phoneNumber` varchar(12) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cashier`
--

INSERT INTO `cashier` (`userID`, `username`, `password`, `shift`, `phoneNumber`) VALUES
(300, 'cashier1', 'cashier1', 'Evening', '011-2345678'),
(301, 'cashier2', 'cashier4', 'Evening', '011-8765432');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `userID` int(11) NOT NULL,
  `username` varchar(15) DEFAULT NULL,
  `password` varchar(8) DEFAULT NULL,
  `email` varchar(30) DEFAULT NULL,
  `phoneNumber` varchar(12) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`userID`, `username`, `password`, `email`, `phoneNumber`) VALUES
(100, 'aidan', '@1sampai', 'aidan@gmail.com', '012-3456765'),
(101, 'lunara', '@Lun@ra', 'lunara@gmail.com', '013-4567342'),
(102, 'Epol', '@Epol131', 'saipulbahari81@gmail.com', '01138981311'),
(103, 'molly', 'molly2', 'molly@gmail.com', '011-34679876'),
(104, 'yuna', 'Yunaa', 'yunacomellotey@gmail.com', '011-78654890'),
(105, 'talia', 'talia12', 'taliakiyuts@gmail.com', '011-76549087'),
(106, 'dee', '123dee', 'aishadayini@gmail.com', '0123456789'),
(107, 'aisha', '123dee', 'aishadayini@gmail.com', '0123456789'),
(108, 'wawa', 'wawa12', 'wawa@gmail.com', '011-78654890'),
(109, 'dayini', '123dee', 'aishadayini@gmail.com', '0123456789'),
(110, 'sherrys', '@12345', 'sherry@gmail.com', '011-56784534');

-- --------------------------------------------------------

--
-- Table structure for table `orderitem`
--

CREATE TABLE `orderitem` (
  `orderItemID` int(11) NOT NULL,
  `orderID` int(11) DEFAULT NULL,
  `productID` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `subtotal` decimal(9,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orderitem`
--

INSERT INTO `orderitem` (`orderItemID`, `orderID`, `productID`, `quantity`, `subtotal`) VALUES
(1, 1000, 1000, 2, 25.00),
(2, 1000, 1001, 1, 10.00),
(3, 1001, 1002, 1, 11.00),
(4, 1002, 1002, 1, 11.00),
(5, 1002, 1000, 1, 12.50),
(6, 1003, 1003, 1, 13.50),
(7, 1004, 1002, 1, 12.50),
(8, 1005, 1002, 1, 11.00),
(9, 1006, 1002, 1, 11.00),
(10, 1007, 1003, 1, 11.50),
(11, 1008, 1000, 1, 12.50),
(12, 1009, 1002, 1, 12.50),
(13, 1009, 1002, 1, 12.50),
(14, 1010, 1002, 1, 12.50),
(15, 1010, 1000, 1, 12.50),
(16, 1011, 1002, 1, 12.50),
(17, 1012, 1002, 1, 11.00),
(18, 1013, 1000, 1, 14.50),
(19, 1014, 1000, 1, 12.50),
(20, 1015, 1002, 1, 11.00),
(21, 1016, 1004, 1, 9.50),
(22, 1017, 1003, 1, 11.50),
(23, 1018, 1000, 1, 12.50),
(24, 1019, 1002, 1, 11.00),
(25, 1020, 1001, 1, 10.00),
(26, 1021, 1002, 1, 12.50),
(27, 1022, 1000, 1, 12.50),
(28, 1023, 1002, 1, 12.50),
(29, 1024, 1002, 1, 12.50),
(30, 1025, 1002, 1, 11.00),
(31, 1026, 1002, 1, 11.00),
(32, 1026, 1000, 1, 12.50),
(33, 1027, 1000, 1, 12.50),
(34, 1028, 1000, 1, 12.50),
(35, 1029, 1000, 1, 12.50),
(36, 1030, 1003, 1, 11.50),
(37, 1031, 1000, 1, 12.50),
(38, 1031, 1003, 1, 11.50),
(39, 1032, 1003, 1, 11.50),
(40, 1033, 1003, 1, 11.50),
(41, 1034, 1000, 1, 12.50),
(42, 1035, 1000, 1, 12.50),
(43, 1036, 1003, 1, 11.50),
(44, 1037, 1003, 1, 11.50),
(45, 1038, 1001, 1, 10.00),
(46, 1039, 1003, 1, 11.50),
(47, 1040, 1001, 1, 11.50),
(48, 1041, 1002, 1, 11.00),
(49, 1042, 1003, 1, 11.50),
(50, 1043, 1002, 1, 11.00),
(51, 1044, 1003, 1, 11.50),
(52, 1045, 1002, 1, 11.00),
(53, 1046, 1004, 1, 9.50),
(54, 1047, 1003, 1, 11.50),
(55, 1047, 1004, 1, 9.50),
(56, 1048, 1002, 1, 11.00),
(57, 1049, 1003, 1, 11.50),
(58, 1050, 1002, 1, 11.00),
(59, 1051, 1001, 1, 13.50),
(60, 1052, 1001, 1, 13.50),
(61, 1053, 1002, 1, 11.00),
(62, 1054, 1000, 1, 12.50),
(63, 1055, 1002, 1, 11.00),
(64, 1056, 1000, 1, 12.50),
(65, 1057, 1002, 1, 11.00),
(66, 1058, 1003, 1, 11.50),
(67, 1059, 1003, 1, 11.50),
(68, 1060, 1003, 1, 11.50),
(69, 1061, 1004, 1, 9.50),
(70, 1062, 1007, 1, 6.00),
(71, 1063, 1000, 1, 12.50),
(72, 1064, 1003, 1, 11.50),
(73, 1065, 1003, 1, 11.50),
(74, 1065, 1000, 1, 12.50),
(76, 1067, 1003, 1, 11.50),
(77, 1068, 1002, 1, 11.00),
(78, 1069, 1000, 1, 12.50),
(79, 1070, 1000, 1, 12.50),
(80, 1071, 1002, 1, 11.00),
(81, 1072, 1003, 2, 23.00),
(82, 1073, 1002, 1, 11.00),
(83, 1073, 1002, 1, 11.00),
(84, 1074, 1000, 1, 14.50),
(85, 1075, 1003, 1, 11.50),
(86, 1076, 1008, 1, 7.00),
(87, 1077, 1007, 1, 7.00),
(88, 1078, 1002, 1, 12.00),
(89, 1079, 1004, 1, 9.50),
(90, 1080, 1004, 1, 10.50),
(91, 1081, 1000, 1, 12.50),
(92, 1082, 1003, 1, 11.50),
(93, 1083, 1000, 1, 12.50),
(94, 1084, 1004, 1, 9.50),
(95, 1085, 1008, 1, 6.00),
(96, 1086, 1000, 1, 12.50),
(97, 1087, 1003, 1, 11.50),
(98, 1088, 1007, 1, 6.00),
(99, 1089, 1007, 1, 9.00),
(100, 1090, 1004, 1, 11.00),
(101, 1091, 1000, 1, 12.50),
(102, 1092, 1000, 1, 12.50),
(103, 1093, 1002, 1, 11.00),
(104, 1094, 1002, 1, 11.00),
(105, 1095, 1000, 1, 12.50),
(106, 1096, 1000, 1, 12.50),
(107, 1097, 1000, 1, 12.50),
(108, 1098, 1000, 1, 12.50),
(109, 1099, 1000, 1, 12.50),
(110, 1100, 1007, 1, 6.00),
(111, 1101, 1000, 1, 12.50),
(112, 1102, 1000, 1, 12.50),
(113, 1103, 1003, 1, 11.50),
(114, 1104, 1000, 1, 12.50),
(115, 1105, 1000, 1, 12.50),
(116, 1106, 1004, 1, 9.50),
(117, 1107, 1003, 1, 11.50),
(118, 1108, 1008, 1, 6.00),
(119, 1109, 1000, 1, 12.50);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `orderID` int(11) NOT NULL,
  `userID` int(11) DEFAULT NULL,
  `orderDate` date DEFAULT NULL,
  `orderStatus` varchar(15) DEFAULT NULL,
  `orderTime` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`orderID`, `userID`, `orderDate`, `orderStatus`, `orderTime`) VALUES
(1000, 100, '2026-05-07', 'Completed', '07:45:42'),
(1001, 101, '2026-05-07', 'Completed', '07:45:42'),
(1002, 100, '2026-05-07', 'Pending', '07:58:32'),
(1003, 100, '2026-05-07', 'Pending', '08:04:41'),
(1004, 100, '2026-05-07', 'Completed', '08:20:31'),
(1005, 100, '2026-05-07', 'Completed', '08:26:14'),
(1006, 100, '2026-05-07', 'Pending', '08:43:48'),
(1007, 101, '2026-05-07', 'Pending', '08:47:35'),
(1008, 101, '2026-05-07', 'Completed', '08:51:10'),
(1009, 102, '2026-05-09', 'Pending', '07:12:29'),
(1010, 103, '2026-05-12', 'Completed', '14:10:38'),
(1011, 104, '2026-05-16', 'Pending', '21:49:06'),
(1012, 105, '2026-05-16', 'Completed', '21:55:39'),
(1013, 103, '2026-05-16', 'Pending', '22:02:01'),
(1014, 103, '2026-05-16', 'Completed', '22:04:39'),
(1015, 103, '2026-05-16', 'Completed', '22:25:08'),
(1016, 103, '2026-05-16', 'Completed', '22:31:04'),
(1017, 103, '2026-05-16', 'Completed', '22:44:10'),
(1018, 103, '2026-05-16', 'Completed', '22:46:50'),
(1019, 103, '2026-05-16', 'Completed', '23:14:08'),
(1020, 104, '2026-05-17', 'Completed', '00:03:12'),
(1021, 106, '2026-05-17', 'Completed', '08:50:25'),
(1022, 103, '2026-05-17', 'Rejected', '08:56:07'),
(1023, 106, '2026-05-17', 'Pending', '09:07:53'),
(1024, 106, '2026-05-17', 'Pending', '09:09:43'),
(1025, 106, '2026-05-17', 'Pending', '09:10:18'),
(1026, 106, '2026-05-17', 'Processing', '09:11:54'),
(1027, 103, '2026-05-17', 'Pending', '09:23:42'),
(1028, 103, '2026-05-17', 'Completed', '09:26:42'),
(1029, 103, '2026-05-17', 'Completed', '09:27:52'),
(1030, 103, '2026-06-06', 'Completed', '16:45:31'),
(1031, 103, '2026-06-06', 'Processing', '16:47:52'),
(1032, 103, '2026-06-06', 'Completed', '17:02:36'),
(1033, 103, '2026-06-06', 'Processing', '17:02:52'),
(1034, 103, '2026-06-06', 'Processing', '17:12:19'),
(1035, 102, '2026-06-06', 'Processing', '17:13:46'),
(1036, 102, '2026-06-06', 'Completed', '17:17:33'),
(1037, 105, '2026-06-07', 'Processing', '07:48:10'),
(1038, 107, '2026-06-07', 'Pending', '08:31:53'),
(1039, 107, '2026-06-07', 'Completed', '08:32:36'),
(1040, 107, '2026-06-07', 'Processing', '08:34:32'),
(1041, 101, '2026-06-07', 'Pending', '08:53:11'),
(1042, 101, '2026-06-07', 'Pending', '08:59:00'),
(1043, 101, '2026-06-07', 'Pending', '08:59:26'),
(1044, 101, '2026-06-07', 'Completed', '09:01:48'),
(1045, 106, '2026-06-07', 'Completed', '09:09:57'),
(1046, 106, '2026-06-07', 'Completed', '09:16:26'),
(1047, 103, '2026-06-07', 'Pending', '09:50:51'),
(1048, 103, '2026-06-07', 'Pending', '10:52:36'),
(1049, 103, '2026-06-07', 'Pending', '11:04:47'),
(1050, 103, '2026-06-08', 'Pending', '11:54:28'),
(1051, 103, '2026-06-08', 'Pending', '12:32:01'),
(1052, 103, '2026-06-08', 'Pending', '12:32:09'),
(1053, 103, '2026-06-08', 'Completed', '12:42:25'),
(1054, 103, '2026-06-08', 'Completed', '12:47:57'),
(1055, 103, '2026-06-08', 'Pending', '12:48:24'),
(1056, 103, '2026-06-08', 'Completed', '12:52:21'),
(1057, 103, '2026-06-08', 'Rejected', '12:52:39'),
(1058, 104, '2026-06-08', 'Pending', '13:08:48'),
(1059, 104, '2026-06-08', 'Completed', '13:09:03'),
(1060, 104, '2026-06-08', 'Completed', '13:14:48'),
(1061, 104, '2026-06-08', 'Completed', '13:16:31'),
(1062, 104, '2026-06-08', 'Completed', '13:24:49'),
(1063, 104, '2026-06-08', 'Completed', '13:32:16'),
(1064, 104, '2026-06-08', 'Pending', '13:36:30'),
(1065, 104, '2026-06-08', 'Pending', '13:42:25'),
(1066, 104, '2026-06-08', 'Completed', '13:42:57'),
(1067, 104, '2026-06-08', 'Completed', '13:48:12'),
(1068, 104, '2026-06-08', 'Completed', '13:51:17'),
(1069, 103, '2026-06-08', 'Completed', '13:58:35'),
(1070, 103, '2026-06-08', 'Completed', '14:03:40'),
(1071, 103, '2026-06-08', 'Completed', '14:06:28'),
(1072, 103, '2026-06-08', 'Completed', '14:08:28'),
(1073, 103, '2026-06-08', 'Pending', '16:33:11'),
(1074, 103, '2026-06-10', 'Processing', '13:50:30'),
(1075, 103, '2026-06-10', 'Completed', '13:50:52'),
(1076, 107, '2026-06-10', 'Processing', '13:55:20'),
(1077, 107, '2026-06-10', 'Processing', '13:57:06'),
(1078, 107, '2026-06-10', 'Completed', '13:57:24'),
(1079, 103, '2026-06-10', 'Processing', '13:59:19'),
(1080, 109, '2026-06-10', 'Completed', '15:19:21'),
(1081, 109, '2026-06-10', 'Completed', '15:19:54'),
(1082, 103, '2026-06-10', 'Processing', '15:29:39'),
(1083, 103, '2026-06-10', 'Pending', '15:45:57'),
(1084, 109, '2026-06-10', 'Pending', '16:07:58'),
(1085, 103, '2026-06-15', 'Pending', '07:06:44'),
(1086, 103, '2026-06-15', 'Pending', '07:13:14'),
(1087, 103, '2026-06-15', 'Pending', '07:42:15'),
(1088, 103, '2026-06-18', 'Completed', '09:31:20'),
(1089, 110, '2026-06-18', 'Pending', '09:35:42'),
(1090, 103, '2026-06-18', 'Pending', '15:40:46'),
(1091, 103, '2026-06-18', 'Pending', '15:41:41'),
(1092, 103, '2026-06-18', 'Pending', '15:44:49'),
(1093, 103, '2026-06-18', 'Pending', '15:45:10'),
(1094, 103, '2026-06-18', 'Pending', '15:49:42'),
(1095, 103, '2026-06-18', 'Pending', '15:50:02'),
(1096, 103, '2026-06-18', 'Pending', '15:52:12'),
(1097, 103, '2026-06-18', 'Pending', '15:52:36'),
(1098, 103, '2026-06-18', 'Pending', '15:53:32'),
(1099, 103, '2026-06-18', 'Pending', '15:54:45'),
(1100, 103, '2026-06-18', 'Pending', '15:57:51'),
(1101, 103, '2026-06-18', 'Pending', '15:58:11'),
(1102, 103, '2026-06-18', 'Pending', '16:02:38'),
(1103, 103, '2026-06-18', 'Processing', '16:02:54'),
(1104, 103, '2026-06-18', 'Processing', '16:05:18'),
(1105, 103, '2026-06-18', 'Pending', '16:06:28'),
(1106, 103, '2026-06-18', 'Pending', '16:07:47'),
(1107, 103, '2026-06-19', 'Completed', '11:04:48'),
(1108, 103, '2026-06-19', 'Processing', '11:44:12'),
(1109, 103, '2026-06-19', 'Completed', '11:50:04');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `resetID` int(11) NOT NULL,
  `userID` int(11) NOT NULL,
  `token` varchar(255) NOT NULL,
  `expiry_time` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `password_resets`
--

INSERT INTO `password_resets` (`resetID`, `userID`, `token`, `expiry_time`, `created_at`) VALUES
(7, 103, 'c54761b8-3835-4779-ad04-a580094ccda01778949952251', '2026-05-17 01:45:52', '2026-05-16 16:45:52');

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `paymentID` int(11) NOT NULL,
  `orderID` int(11) DEFAULT NULL,
  `userID` int(11) DEFAULT NULL,
  `paymentType` varchar(30) DEFAULT NULL,
  `paymentStatus` varchar(15) DEFAULT NULL,
  `paymentDate` date DEFAULT NULL,
  `paymentAmount` decimal(9,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`paymentID`, `orderID`, `userID`, `paymentType`, `paymentStatus`, `paymentDate`, `paymentAmount`) VALUES
(1000, 1031, 103, 'Debit/Credit Card', 'Pending', '2026-06-06', 24.00),
(1001, 1032, 103, 'Cash', 'Completed', '2026-06-06', 11.50),
(1002, 1033, 103, 'Debit/Credit Card', 'Pending', '2026-06-06', 11.50),
(1003, 1034, 103, 'Debit/Credit Card', 'Pending', '2026-06-06', 12.50),
(1004, 1035, 102, 'Debit/Credit Card', 'Pending', '2026-06-06', 12.50),
(1005, 1036, 102, 'Debit/Credit Card', 'Completed', '2026-06-06', 11.50),
(1006, 1037, 105, 'Debit/Credit Card', 'Pending', '2026-06-07', 11.50),
(1007, 1040, 107, 'Cash', 'Pending', '2026-06-07', 11.50),
(1008, 1041, 101, NULL, 'Pending', '2026-06-07', 11.00),
(1009, 1042, 101, NULL, 'Pending', '2026-06-07', 11.50),
(1010, 1043, 101, NULL, 'Pending', '2026-06-07', 11.00),
(1011, 1044, 101, 'Cash', 'Completed', '2026-06-07', 11.50),
(1012, 1045, 106, 'Cash', 'Completed', '2026-06-07', 11.00),
(1013, 1046, 106, 'Debit/Credit Card', 'Completed', '2026-06-07', 9.50),
(1014, 1047, 103, 'Cash', 'Pending', '2026-06-07', 21.00),
(1015, 1048, 103, NULL, 'Pending', '2026-06-07', 11.00),
(1016, 1048, 103, 'QR Pay', 'Pending', '2026-06-07', 11.00),
(1017, 1048, 103, 'QR Pay', 'Pending', '2026-06-07', 11.00),
(1018, 1048, 103, 'QR Pay', 'Pending', '2026-06-07', 11.00),
(1019, 1049, 103, NULL, 'Pending', '2026-06-07', 11.50),
(1020, 1049, 103, 'QR Pay', 'Pending', '2026-06-07', 11.50),
(1022, 1050, 103, NULL, 'Pending', '2026-06-08', 11.00),
(1023, 1050, 103, 'QR Pay', 'Pending', '2026-06-08', 11.00),
(1024, 1051, 103, NULL, 'Pending', '2026-06-08', 13.50),
(1025, 1052, 103, NULL, 'Pending', '2026-06-08', 13.50),
(1026, 1053, 103, NULL, 'Pending', '2026-06-08', 11.00),
(1027, 1053, 103, 'QR Pay', 'Pending', '2026-06-08', 11.00),
(1028, 1054, 103, NULL, 'Pending', '2026-06-08', 12.50),
(1029, 1054, 103, 'QR Pay', 'Pending', '2026-06-08', 12.50),
(1030, 1055, 103, NULL, 'Pending', '2026-06-08', 11.00),
(1031, 1055, 103, 'Cash', 'Pending', '2026-06-08', 11.00),
(1032, 1056, 103, NULL, 'Pending', '2026-06-08', 12.50),
(1033, 1056, 103, 'QR Pay', 'Pending', '2026-06-08', 12.50),
(1034, 1057, 103, NULL, 'Pending', '2026-06-08', 11.00),
(1035, 1057, 103, 'Cash', 'Pending', '2026-06-08', 11.00),
(1036, 1058, 104, NULL, 'Pending', '2026-06-08', 11.50),
(1037, 1058, 104, 'Cash', 'Pending', '2026-06-08', 11.50),
(1038, 1059, 104, 'Cash', 'Completed', '2026-06-08', 11.50),
(1039, 1059, 104, 'Cash', 'Completed', '2026-06-08', 11.50),
(1040, 1060, 104, 'Cash', 'Completed', '2026-06-08', 11.50),
(1041, 1060, 104, 'Cash', 'Completed', '2026-06-08', 11.50),
(1042, 1061, 104, NULL, 'Pending', '2026-06-08', 9.50),
(1043, 1061, 104, 'QR Pay', 'Completed', '2026-06-08', 9.50),
(1044, 1062, 104, 'QR Pay', 'Completed', '2026-06-08', 6.00),
(1045, 1062, 104, 'QR Pay', 'Completed', '2026-06-08', 6.00),
(1046, 1063, 104, 'Cash', 'Completed', '2026-06-08', 12.50),
(1047, 1063, 104, 'Cash', 'Completed', '2026-06-08', 12.50),
(1048, 1064, 104, NULL, 'Pending', '2026-06-08', 11.50),
(1049, 1065, 104, NULL, 'Pending', '2026-06-08', 24.00),
(1050, 1066, 104, 'Cash', 'Completed', '2026-06-08', 12.50),
(1051, 1066, 104, 'Cash', 'Completed', '2026-06-08', 12.50),
(1052, 1067, 104, 'Cash', 'Completed', '2026-06-08', 11.50),
(1053, 1067, 104, 'Cash', 'Completed', '2026-06-08', 11.50),
(1054, 1068, 104, NULL, 'Pending', '2026-06-08', 11.00),
(1055, 1068, 104, 'QR Pay', 'Completed', '2026-06-08', 11.00),
(1056, 1069, 103, 'Cash', 'Completed', '2026-06-08', 12.50),
(1057, 1069, 103, 'Cash', 'Completed', '2026-06-08', 12.50),
(1058, 1070, 103, NULL, 'Pending', '2026-06-08', 12.50),
(1059, 1070, 103, 'QR Pay', 'Completed', '2026-06-08', 12.50),
(1060, 1071, 103, 'QR Pay', 'Completed', '2026-06-08', 11.00),
(1061, 1072, 103, 'Cash', 'Completed', '2026-06-08', 23.00),
(1062, 1073, 103, NULL, 'Pending', '2026-06-08', 22.00),
(1063, 1074, 103, 'QR Pay', 'Completed', '2026-06-10', 14.50),
(1064, 1075, 103, 'Cash', 'Completed', '2026-06-10', 11.50),
(1065, 1076, 107, 'Cash', 'Pending', '2026-06-10', 7.00),
(1066, 1077, 107, 'Cash', 'Pending', '2026-06-10', 7.00),
(1067, 1078, 107, 'Cash', 'Completed', '2026-06-10', 12.00),
(1068, 1079, 103, 'QR Pay', 'Completed', '2026-06-10', 9.50),
(1069, 1080, 109, 'Cash', 'Completed', '2026-06-10', 10.50),
(1070, 1081, 109, 'QR Pay', 'Completed', '2026-06-10', 12.50),
(1071, 1082, 103, 'Cash', 'Pending', '2026-06-10', 11.50),
(1072, 1083, 103, NULL, 'Pending', '2026-06-10', 12.50),
(1073, 1083, 103, 'Online Banking (Public Bank)', 'Completed', '2026-06-10', 12.50),
(1074, 1084, 109, NULL, 'Pending', '2026-06-10', 9.50),
(1075, 1084, 109, 'Online Banking (Maybank)', 'Completed', '2026-06-10', 9.50),
(1076, 1085, 103, NULL, 'Pending', '2026-06-15', 6.00),
(1077, 1085, 103, 'Online Banking (Maybank)', 'Pending', '2026-06-15', 6.00),
(1078, 1086, 103, NULL, 'Pending', '2026-06-15', 12.50),
(1079, 1086, 103, 'Online Banking (Maybank2U)', 'Pending', '2026-06-15', 12.50),
(1080, 1086, 103, 'Online Banking', 'Pending', '2026-06-15', 12.50),
(1081, 1087, 103, 'Online Banking', 'Completed', '2026-06-15', 11.50),
(1082, 1087, 103, 'Online Banking', 'Completed', '2026-06-15', 11.50),
(1083, 1088, 103, 'Online Banking', 'Completed', '2026-06-18', 6.00),
(1084, 1088, 103, 'Online Banking', 'Completed', '2026-06-18', 6.00),
(1085, 1089, 110, 'Online Banking', 'Completed', '2026-06-18', 9.00),
(1086, 1089, 110, 'Online Banking', 'Completed', '2026-06-18', 9.00),
(1087, 1090, 103, 'Online Banking', 'Completed', '2026-06-18', 11.00),
(1088, 1090, 103, 'Online Banking', 'Completed', '2026-06-18', 11.00),
(1089, 1091, 103, 'Online Banking', 'Completed', '2026-06-18', 12.50),
(1090, 1091, 103, 'Online Banking', 'Completed', '2026-06-18', 12.50),
(1091, 1092, 103, NULL, 'Pending', '2026-06-18', 12.50),
(1092, 1093, 103, NULL, 'Pending', '2026-06-18', 11.00),
(1093, 1094, 103, NULL, 'Pending', '2026-06-18', 11.00),
(1094, 1095, 103, NULL, 'Pending', '2026-06-18', 12.50),
(1095, 1096, 103, NULL, 'Pending', '2026-06-18', 12.50),
(1096, 1097, 103, NULL, 'Pending', '2026-06-18', 12.50),
(1097, 1098, 103, NULL, 'Pending', '2026-06-18', 12.50),
(1098, 1099, 103, NULL, 'Pending', '2026-06-18', 12.50),
(1099, 1100, 103, NULL, 'Pending', '2026-06-18', 6.00),
(1100, 1101, 103, NULL, 'Pending', '2026-06-18', 12.50),
(1101, 1102, 103, 'Cash', 'Pending', '2026-06-18', 12.50),
(1102, 1103, 103, 'Online Banking', 'Paid', '2026-06-18', 11.50),
(1103, 1104, 103, 'Online Banking', 'Paid', '2026-06-18', 12.50),
(1104, 1105, 103, NULL, 'Pending', '2026-06-18', 12.50),
(1105, 1106, 103, 'Cash', 'Pending', '2026-06-18', 9.50),
(1106, 1107, 103, 'Cash', 'Completed', '2026-06-19', 11.50),
(1107, 1108, 103, 'Online Banking', 'Paid', '2026-06-19', 6.00),
(1108, 1109, 103, 'Cash', 'Completed', '2026-06-19', 12.50);

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `productID` int(11) NOT NULL,
  `productName` varchar(30) DEFAULT NULL,
  `price` decimal(9,2) DEFAULT NULL,
  `size` varchar(15) DEFAULT NULL,
  `availability_status` varchar(15) DEFAULT NULL,
  `image_url` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`productID`, `productName`, `price`, `size`, `availability_status`, `image_url`) VALUES
(1000, 'Caramel Latte', 12.50, 'Regular', 'Available', 'data:image/jpeg;base64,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'),
(1001, 'Latte', 10.00, 'Regular', 'Available', 'data:image/webp;base64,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'),
(1002, 'Cappuccino', 11.00, 'Regular', 'Available', 'data:image/jpeg;base64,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'),
(1003, 'Green Tea Latte', 11.50, 'Regular', 'Available', 'data:image/jpeg;base64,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'),
(1004, ' Chocolate', 9.50, 'Regular', 'Available', 'data:image/jpeg;base64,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');
INSERT INTO `product` (`productID`, `productName`, `price`, `size`, `availability_status`, `image_url`) VALUES
(1007, 'Strawberry Matcha', 6.00, 'Regular', 'Available', 'data:image/jpeg;base64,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'),
(1008, 'Spanish Latte', 6.00, 'Regular', 'Available', 'data:image/jpeg;base64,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');

-- --------------------------------------------------------

--
-- Table structure for table `storemanager`
--

CREATE TABLE `storemanager` (
  `userID` int(11) NOT NULL,
  `username` varchar(15) DEFAULT NULL,
  `password` varchar(8) DEFAULT NULL,
  `email` varchar(30) DEFAULT NULL,
  `phoneNumber` varchar(12) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `storemanager`
--

INSERT INTO `storemanager` (`userID`, `username`, `password`, `email`, `phoneNumber`) VALUES
(400, 'admin', 'manager1', 'manager@coffee.com', '019-1234567');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `barista`
--
ALTER TABLE `barista`
  ADD PRIMARY KEY (`userID`);

--
-- Indexes for table `cashier`
--
ALTER TABLE `cashier`
  ADD PRIMARY KEY (`userID`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`userID`);

--
-- Indexes for table `orderitem`
--
ALTER TABLE `orderitem`
  ADD PRIMARY KEY (`orderItemID`),
  ADD KEY `orderID` (`orderID`),
  ADD KEY `productID` (`productID`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`orderID`),
  ADD KEY `userID` (`userID`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`resetID`),
  ADD KEY `idx_token` (`token`),
  ADD KEY `idx_userID` (`userID`),
  ADD KEY `idx_expiry_time` (`expiry_time`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`paymentID`),
  ADD KEY `orderID` (`orderID`),
  ADD KEY `userID` (`userID`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`productID`);

--
-- Indexes for table `storemanager`
--
ALTER TABLE `storemanager`
  ADD PRIMARY KEY (`userID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `barista`
--
ALTER TABLE `barista`
  MODIFY `userID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=202;

--
-- AUTO_INCREMENT for table `cashier`
--
ALTER TABLE `cashier`
  MODIFY `userID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=302;

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `userID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=111;

--
-- AUTO_INCREMENT for table `orderitem`
--
ALTER TABLE `orderitem`
  MODIFY `orderItemID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=120;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `orderID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1110;

--
-- AUTO_INCREMENT for table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `resetID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `payment`
--
ALTER TABLE `payment`
  MODIFY `paymentID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1109;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `productID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1009;

--
-- AUTO_INCREMENT for table `storemanager`
--
ALTER TABLE `storemanager`
  MODIFY `userID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=401;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orderitem`
--
ALTER TABLE `orderitem`
  ADD CONSTRAINT `orderitem_ibfk_1` FOREIGN KEY (`orderID`) REFERENCES `orders` (`orderID`),
  ADD CONSTRAINT `orderitem_ibfk_2` FOREIGN KEY (`productID`) REFERENCES `product` (`productID`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`userID`) REFERENCES `customer` (`userID`);

--
-- Constraints for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD CONSTRAINT `password_resets_ibfk_1` FOREIGN KEY (`userID`) REFERENCES `customer` (`userID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `payment`
--
ALTER TABLE `payment`
  ADD CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`orderID`) REFERENCES `orders` (`orderID`),
  ADD CONSTRAINT `payment_ibfk_2` FOREIGN KEY (`userID`) REFERENCES `customer` (`userID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
