-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 17, 2025 at 10:42 PM
-- Server version: 10.11.14-MariaDB
-- PHP Version: 8.4.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `phindbooks_canteen`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `categories_id` int(11) NOT NULL,
  `categories_name` varchar(255) NOT NULL,
  `categories_active` int(11) NOT NULL DEFAULT 0,
  `categories_status` int(11) NOT NULL DEFAULT 0,
  `create_date` datetime DEFAULT NULL,
  `modify_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`categories_id`, `categories_name`, `categories_active`, `categories_status`, `create_date`, `modify_date`) VALUES
(1, 'VEG', 1, 1, '2025-06-03 12:14:32', '2025-06-03 12:14:32'),
(2, 'NON-VEG', 1, 1, '2025-06-03 12:14:32', '2025-06-03 12:14:32'),
(3, 'DESSERTS', 1, 1, '2025-06-03 12:14:32', '2025-06-03 12:14:32'),
(4, 'LUNCH', 1, 1, '2025-06-03 12:14:32', '2025-06-03 12:14:32'),
(5, 'BEVERAGES', 1, 1, '2025-06-03 12:14:32', '2025-06-03 12:14:32'),
(6, 'Pickles', 1, 2, '2025-06-03 12:14:32', '2025-06-03 12:14:32'),
(7, 'Nashta', 1, 2, '2025-06-03 12:14:32', '2025-06-03 12:14:32');

-- --------------------------------------------------------

--
-- Table structure for table `log_stock`
--

CREATE TABLE `log_stock` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `pid` int(11) NOT NULL,
  `qty` decimal(4,0) NOT NULL,
  `type` enum('0','1') NOT NULL DEFAULT '0' COMMENT '0: Deduct, 1: Add',
  `create_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `log_stock`
--

INSERT INTO `log_stock` (`id`, `order_id`, `pid`, `qty`, `type`, `create_date`) VALUES
(1, 54, 1, 2, '0', '2025-06-26 16:26:44'),
(2, 54, 2, 1, '0', '2025-06-26 16:26:44'),
(3, 53, 22, 1, '0', '2025-07-16 11:20:31'),
(4, 53, 2, 1, '0', '2025-07-16 11:20:31'),
(5, 53, 1, 1, '0', '2025-07-16 11:20:31'),
(6, 54, 1, 6, '0', '2025-07-23 09:02:52'),
(7, 54, 6, 1, '0', '2025-07-23 09:02:52'),
(8, 54, 2, 1, '0', '2025-07-23 09:02:52'),
(9, 55, 27, 1, '0', '2025-08-11 14:11:57'),
(10, 56, 1, 1, '0', '2025-08-28 18:25:03'),
(11, 57, 1, 1, '0', '2025-08-28 18:25:27'),
(12, 58, 6, 1, '0', '2025-08-28 18:26:27'),
(13, 59, 27, 1, '0', '2025-08-28 18:35:49'),
(14, 60, 27, 1, '0', '2025-08-30 09:34:04'),
(15, 61, 23, 1, '0', '2025-08-30 09:34:25'),
(16, 62, 5, 2, '0', '2025-09-02 02:31:17'),
(17, 63, 4, 1, '0', '2025-09-02 14:08:11'),
(18, 64, 2, 1, '0', '2025-09-02 14:14:18'),
(19, 65, 3, 1, '0', '2025-09-02 22:24:06'),
(20, 66, 1, 1, '0', '2025-09-03 00:01:41'),
(21, 67, 5, 1, '0', '2025-09-03 00:02:12'),
(22, 68, 16, 1, '0', '2025-09-03 00:09:18'),
(23, 69, 16, 1, '0', '2025-09-03 00:10:32'),
(24, 70, 18, 1, '0', '2025-09-03 00:11:45'),
(25, 71, 4, 1, '0', '2025-09-03 13:52:22'),
(26, 72, 3, 1, '0', '2025-09-03 13:53:02'),
(27, 73, 3, 1, '0', '2025-09-03 14:01:05'),
(28, 74, 1, 1, '0', '2025-09-03 14:01:19'),
(29, 75, 1, 1, '0', '2025-09-03 14:30:02'),
(30, 76, 3, 1, '0', '2025-09-03 14:30:24'),
(31, 77, 3, 1, '0', '2025-09-03 14:32:24'),
(32, 78, 1, 1, '0', '2025-09-03 15:21:56'),
(33, 79, 3, 1, '0', '2025-09-03 15:22:32'),
(34, 79, 4, 1, '0', '2025-09-03 15:22:32'),
(35, 80, 1, 1, '0', '2025-09-03 19:04:05'),
(36, 81, 4, 1, '0', '2025-09-03 19:06:34'),
(37, 82, 4, 1, '0', '2025-09-03 19:08:01'),
(38, 83, 3, 1, '0', '2025-09-03 19:15:33'),
(39, 84, 4, 1, '0', '2025-09-03 19:26:24'),
(40, 85, 4, 1, '0', '2025-09-03 19:26:49'),
(41, 85, 3, 1, '0', '2025-09-03 19:26:49'),
(42, 86, 3, 2, '0', '2025-09-03 19:33:30'),
(43, 87, 16, 1, '0', '2025-09-03 20:53:28'),
(44, 88, 20, 1, '0', '2025-09-03 20:55:05'),
(45, 89, 24, 1, '0', '2025-09-04 14:45:57'),
(46, 90, 3, 1, '0', '2025-10-01 14:40:21'),
(47, 90, 4, 1, '0', '2025-10-01 14:40:21'),
(48, 91, 1, 1, '0', '2025-10-01 21:09:50'),
(49, 91, 2, 1, '0', '2025-10-01 21:09:50'),
(50, 92, 10, 1, '0', '2025-10-01 21:10:22');

-- --------------------------------------------------------

--
-- Table structure for table `manage_website`
--

CREATE TABLE `manage_website` (
  `id` int(11) NOT NULL,
  `title` varchar(600) NOT NULL,
  `short_title` varchar(600) NOT NULL,
  `logo` text NOT NULL,
  `footer` text NOT NULL,
  `currency_code` varchar(600) NOT NULL,
  `currency_symbol` varchar(600) NOT NULL,
  `login_logo` text NOT NULL,
  `invoice_logo` text NOT NULL,
  `background_login_image` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `manage_website`
--

INSERT INTO `manage_website` (`id`, `title`, `short_title`, `logo`, `footer`, `currency_code`, `currency_symbol`, `login_logo`, `invoice_logo`, `background_login_image`) VALUES
(1, 'Admin Panel by ', '9090908080', 'logo.jpg', 'Admin PanelÂ ', 'India', 'â‚¹', 'logo.png', 'logo.jpg', 'logo.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `meal_plans`
--

CREATE TABLE `meal_plans` (
  `id` int(11) NOT NULL,
  `meal_month` varchar(4) DEFAULT NULL,
  `meal_week` varchar(8) DEFAULT NULL,
  `meal_day` varchar(16) DEFAULT NULL,
  `product_id` varchar(128) DEFAULT NULL,
  `create_date` datetime NOT NULL,
  `modify_date` datetime NOT NULL,
  `status` enum('1','0') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `meal_plans`
--

INSERT INTO `meal_plans` (`id`, `meal_month`, `meal_week`, `meal_day`, `product_id`, `create_date`, `modify_date`, `status`) VALUES
(1, '2', '2', '2025-02-21', '22, 6, 5, 20', '2025-07-31 11:33:25', '2025-07-31 11:33:25', '1'),
(2, '8', '1', '2025-08-01', '6, 18, 13, 24, 8, 3, 27', '2025-07-31 12:09:48', '2025-07-31 12:09:48', '1');

-- --------------------------------------------------------

--
-- Table structure for table `months`
--

CREATE TABLE `months` (
  `month_id` int(11) NOT NULL,
  `month_name` varchar(255) NOT NULL,
  `short_name` varchar(255) NOT NULL,
  `fee_order_month` int(11) DEFAULT NULL,
  `trans_dynamic_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `months`
--

INSERT INTO `months` (`month_id`, `month_name`, `short_name`, `fee_order_month`, `trans_dynamic_order`) VALUES
(1, 'January', 'Jan', 5, 0),
(2, 'February', 'Feb', 6, 0),
(3, 'March', 'Mar', 7, 0),
(4, 'April', 'Apr', 8, 0),
(5, 'May', 'May', 9, 0),
(6, 'June', 'Jun', 10, 0),
(7, 'July', 'Jul', 11, 0),
(8, 'August', 'Aug', 12, 0),
(9, 'September', 'Sep', 1, 0),
(10, 'October', 'Oct', 2, 0),
(11, 'November', 'Nov', 3, 0),
(12, 'December', 'Dec', 4, 0);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `order_date` date NOT NULL,
  `client_name` varchar(255) NOT NULL,
  `client_contact` varchar(255) NOT NULL,
  `sub_total` double(8,2) NOT NULL,
  `vat` double(6,2) NOT NULL,
  `vat_rate` tinyint(4) NOT NULL DEFAULT 0,
  `total_amount` double(8,2) NOT NULL,
  `discount` double(6,2) NOT NULL,
  `grand_total` double(8,2) NOT NULL,
  `paid` double(8,2) NOT NULL,
  `due` double(8,2) NOT NULL,
  `payment_type` int(11) NOT NULL,
  `payment_status` int(11) NOT NULL,
  `payment_place` int(11) NOT NULL,
  `gstn` varchar(255) NOT NULL,
  `order_status` int(11) NOT NULL DEFAULT 0,
  `user_id` int(11) NOT NULL,
  `file` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `order_date`, `client_name`, `client_contact`, `sub_total`, `vat`, `vat_rate`, `total_amount`, `discount`, `grand_total`, `paid`, `due`, `payment_type`, `payment_status`, `payment_place`, `gstn`, `order_status`, `user_id`, `file`) VALUES
(1, '2022-09-25', '1', '8090809080', 846.00, 152.28, 0, 998.28, 5.00, 993.28, 993.00, 0.28, 2, 1, 1, '152.28', 1, 1, ''),
(2, '2022-09-25', '1', '8090809080', 1050.00, 189.00, 0, 1239.00, 0.00, 1239.00, 1239.00, 0.00, 2, 1, 1, '189.00', 1, 1, ''),
(3, '2022-09-25', '1', '8090809080', 430.00, 77.40, 0, 507.40, 0.00, 507.40, 507.00, 0.40, 4, 1, 1, '77.40', 1, 1, ''),
(4, '2025-06-03', '2', '8070809805', 12.00, 2.16, 0, 14.16, 2.16, 12.00, 12.00, 0.00, 2, 1, 1, '2.16', 1, 1, 'source.gif'),
(5, '2025-06-03', '3', '9999999999', 12.00, 2.16, 0, 14.16, 2.16, 12.00, 12.00, 0.00, 2, 1, 1, '2.16', 1, 1, NULL),
(6, '2025-06-03', '4', '8888888888', 7.00, 0.35, 5, 7.35, 0.35, 7.00, 7.00, 0.00, 2, 1, 1, '0.35', 1, 1, NULL),
(7, '2025-06-04', '1', '7777777777', 7.00, 0.35, 5, 7.35, 0.00, 7.35, 7.00, 0.35, 2, 1, 2, '0.35', 1, 1, NULL),
(8, '2025-06-04', '2', '6666666666', 5.00, 0.25, 5, 5.25, 0.00, 5.25, 5.25, 0.00, 2, 1, 1, '0.25', 1, 1, NULL),
(9, '2025-08-23', 'Student 3', '1234567890', 20.00, 1.00, 5, 21.00, 0.00, 21.00, 21.00, 0.00, 1, 1, 1, 'NA', 1, 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `order_item`
--

CREATE TABLE `order_item` (
  `order_item_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL DEFAULT 0,
  `product_id` int(11) NOT NULL DEFAULT 0,
  `quantity` varchar(255) NOT NULL,
  `rate` varchar(255) NOT NULL,
  `total` varchar(255) NOT NULL,
  `order_item_status` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `order_item`
--

INSERT INTO `order_item` (`order_item_id`, `order_id`, `product_id`, `quantity`, `rate`, `total`, `order_item_status`) VALUES
(1, 1, 7, '1', '180', '180.00', 1),
(2, 1, 8, '3', '222', '666.00', 1),
(3, 2, 1, '2', '175', '350.00', 1),
(4, 2, 4, '5', '140', '700.00', 1),
(5, 3, 9, '1', '70', '70.00', 1),
(6, 3, 7, '2', '180', '360.00', 1),
(10, 5, 8, '1', '2.00', '2.00', 1),
(11, 5, 13, '1', '5.00', '5.00', 1),
(12, 5, 10, '1', '5.00', '5.00', 1),
(16, 4, 1, '1', '2.00', '2.00', 1),
(17, 4, 16, '1', '5.00', '5.00', 1),
(18, 4, 19, '1', '5.00', '5.00', 1),
(19, 6, 1, '1', '2.00', '2.00', 1),
(20, 6, 3, '1', '5.00', '5.00', 1),
(21, 7, 2, '1', '2.00', '2.00', 1),
(22, 7, 3, '1', '5.00', '5.00', 1),
(23, 8, 12, '1', '5.00', '5.00', 1),
(24, 9, 1, '2', '10', '20', 1);

-- --------------------------------------------------------

--
-- Table structure for table `pos_category`
--

CREATE TABLE `pos_category` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(255) NOT NULL,
  `category_status` enum('Active','Inactive') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pos_category`
--

INSERT INTO `pos_category` (`category_id`, `category_name`, `category_status`) VALUES
(1, 'VEG', 'Active'),
(2, 'NON-VEG', 'Active'),
(3, 'DESSERTS', 'Active'),
(4, 'LUNCH', 'Active'),
(5, 'BEVERAGES', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `pos_configuration`
--

CREATE TABLE `pos_configuration` (
  `config_id` int(11) NOT NULL,
  `restaurant_name` varchar(255) NOT NULL,
  `restaurant_address` varchar(255) NOT NULL,
  `restaurant_phone` varchar(20) NOT NULL,
  `restaurant_email` varchar(255) DEFAULT NULL,
  `opening_hours` varchar(255) DEFAULT NULL,
  `closing_hours` varchar(255) DEFAULT NULL,
  `tax_rate` decimal(5,2) DEFAULT NULL,
  `currency` varchar(10) DEFAULT NULL,
  `logo` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pos_configuration`
--

INSERT INTO `pos_configuration` (`config_id`, `restaurant_name`, `restaurant_address`, `restaurant_phone`, `restaurant_email`, `opening_hours`, `closing_hours`, `tax_rate`, `currency`, `logo`) VALUES
(1, 'PB Canteen', 'Dubai, UAE', '8766355068', 'pb_canteen@email.com', '6:00 AM', '10:00PM', 5.00, 'AED', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pos_order`
--

CREATE TABLE `pos_order` (
  `order_id` int(11) NOT NULL,
  `cust_id` int(11) NOT NULL,
  `cust_type` tinyint(4) NOT NULL DEFAULT 1,
  `order_number` varchar(255) NOT NULL,
  `sub_total` double(10,2) NOT NULL,
  `tax_amount` double(6,2) NOT NULL,
  `order_total` double(10,2) NOT NULL,
  `discount` double(8,2) NOT NULL,
  `grand_total` decimal(10,2) NOT NULL,
  `order_datetime` timestamp NULL DEFAULT current_timestamp(),
  `order_created_by` int(11) DEFAULT NULL,
  `status` enum('0','1','2','3') NOT NULL DEFAULT '1' COMMENT '0: Can, 1: Pen, 2: Pro, 3: Com'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pos_order`
--

INSERT INTO `pos_order` (`order_id`, `cust_id`, `cust_type`, `order_number`, `sub_total`, `tax_amount`, `order_total`, `discount`, `grand_total`, `order_datetime`, `order_created_by`, `status`) VALUES
(10, 0, 1, 'ORD1750046819809', 27.00, 1.35, 28.35, 0.35, 28.00, '2025-06-16 04:06:59', 1, '1'),
(11, 0, 1, 'ORD1750047479195', 19.00, 0.95, 19.95, 0.00, 19.95, '2025-06-16 04:17:59', 1, '1'),
(12, 0, 1, 'ORD1750049240027', 59.00, 2.95, 61.95, 0.95, 61.00, '2025-06-16 04:47:19', 1, '1'),
(13, 6, 2, 'ORD1750050076335', 5.00, 0.25, 5.25, 0.00, 5.25, '2025-06-16 05:01:16', 1, '1'),
(14, 0, 1, 'ORD1750050252306', 4.00, 0.20, 4.20, 0.20, 4.00, '2025-06-16 05:04:12', 1, '1'),
(15, 0, 1, 'ORD1750050333215', 9.00, 0.45, 9.45, 0.00, 9.45, '2025-06-16 05:05:32', 1, '1'),
(16, 0, 1, 'ORD1750050395698', 25.00, 1.25, 26.25, 0.00, 26.25, '2025-06-16 05:06:35', 1, '1'),
(17, 1, 1, 'ORD1750161515053', 15.00, 0.75, 15.75, 0.00, 15.75, '2025-06-17 11:58:35', 1, '1'),
(18, 1, 1, 'ORD1750237163313', 23.00, 1.15, 24.15, 0.15, 24.00, '2025-06-18 08:59:24', 1, '2'),
(19, 1, 1, 'ORD1750239437247', 19.00, 0.95, 19.95, 0.00, 19.95, '2025-06-18 09:37:17', 1, '1'),
(24, 1, 1, 'ORD1750313836305', 8.00, 0.40, 8.40, 0.00, 8.40, '2025-06-19 06:16:38', 1, '1'),
(28, 6, 2, 'ORD1750314806301', 9.00, 0.45, 9.45, 0.00, 9.45, '2025-06-19 06:32:48', 6, '1'),
(29, 6, 2, 'ORD1750314949433', 27.00, 1.35, 28.35, 0.00, 28.35, '2025-06-19 06:35:11', 6, '1'),
(30, 6, 2, 'ORD1750315105112', 11.00, 0.55, 11.55, 0.00, 11.55, '2025-06-19 06:37:47', 6, '1'),
(31, 6, 2, 'ORD1750315625907', 10.00, 0.50, 10.50, 0.00, 10.50, '2025-06-19 06:46:28', 6, '1'),
(32, 6, 2, 'ORD1750315780239', 8.50, 0.42, 8.93, 0.00, 8.93, '2025-06-19 06:49:02', 6, '1'),
(33, 6, 2, 'ORD1750315859634', 6.00, 0.30, 6.30, 0.00, 6.30, '2025-06-19 06:50:21', 6, '0'),
(34, 6, 2, 'ORD1750315925372', 3.50, 0.18, 3.67, 0.00, 3.68, '2025-06-19 06:51:27', 6, '3'),
(35, 6, 2, 'ORD1750316002694', 4.00, 0.20, 4.20, 0.00, 4.20, '2025-06-19 06:52:44', 6, '2'),
(36, 1, 1, 'ORD1750316394968', 4.00, 0.20, 4.20, 0.00, 4.20, '2025-06-19 06:59:17', 1, '2'),
(37, 1, 1, 'ORD1750486488080', 4.00, 0.20, 4.20, 0.00, 4.20, '2025-06-21 06:14:47', 1, '0'),
(38, 1, 1, 'ORD1750503171564', 13.00, 0.65, 13.65, 0.00, 13.65, '2025-06-21 10:52:50', 1, '0'),
(39, 1, 1, 'ORD1750503218282', 13.00, 0.65, 13.65, 0.00, 13.65, '2025-06-21 10:53:37', 1, '3'),
(40, 1, 1, 'ORD1750576312631', 12.00, 0.60, 12.60, 0.00, 12.60, '2025-06-22 07:11:52', 1, '1'),
(41, 1, 1, 'ORD1750592766215', 15.00, 0.75, 15.75, 0.00, 15.75, '2025-06-22 11:46:06', 1, '3'),
(42, 0, 1, 'ORD1750594047044', 17.00, 0.85, 17.85, 0.00, 17.85, '2025-06-22 12:07:26', 1, '1'),
(43, 7, 2, 'ORD1750594449613', 41.50, 2.08, 43.58, 0.00, 43.58, '2025-06-22 12:14:09', 1, '3'),
(44, 6, 2, 'ORD1750595616360', 6.50, 0.32, 6.83, 0.00, 6.83, '2025-06-22 12:33:36', 6, '1'),
(45, 7, 2, 'ORD1750595695375', 8.50, 0.42, 8.93, 0.00, 8.93, '2025-06-22 12:34:55', 1, '1'),
(46, 1, 1, 'ORD1750595768498', 1.50, 0.08, 1.57, 0.00, 1.58, '2025-06-22 12:36:07', 1, '1'),
(47, 0, 1, '20250622-001', 6.00, 0.30, 6.30, 0.00, 6.30, '2025-06-22 12:45:17', 1, '1'),
(50, 2, 1, '20250622-002', 9.00, 0.45, 9.45, 0.00, 9.45, '2025-06-22 13:34:32', 1, '3'),
(51, 6, 2, '20250624001', 6.00, 0.30, 6.30, 0.00, 6.30, '2025-06-24 11:53:23', 6, '1'),
(52, 71, 2, '20250625001', 14.00, 0.70, 14.70, 0.00, 14.70, '2025-06-25 09:43:18', 71, '3'),
(53, 1, 1, '20250716001', 5.50, 0.00, 5.50, 0.00, 5.50, '2025-07-16 07:20:31', 1, '1'),
(54, 0, 1, '20250723001', 19.00, 0.00, 19.00, 0.00, 19.00, '2025-07-23 05:02:52', 1, '1'),
(56, 2, 1, '20250828001', 2.00, 0.00, 2.00, 0.00, 2.00, '2025-08-28 14:25:03', 2, '1'),
(58, 2, 1, '20250828002', 5.00, 0.00, 5.00, 0.00, 5.00, '2025-08-28 14:26:27', 2, '1'),
(59, 1, 1, '20250828003', 1.00, 0.00, 1.00, 0.00, 1.00, '2025-08-28 14:35:49', 1, '1'),
(60, 1, 1, '20250830001', 1.00, 0.00, 1.00, 0.00, 1.00, '2025-08-30 05:34:04', 1, '1'),
(61, 1, 1, '20250830002', 1.50, 0.00, 1.50, 0.00, 1.50, '2025-08-30 05:34:25', 1, '1'),
(62, 1, 1, '20250902001', 50.00, 0.00, 50.00, 0.00, 50.00, '2025-09-01 22:31:17', 1, '1'),
(63, 1, 1, '20250902002', 5.00, 0.25, 5.25, 0.00, 5.25, '2025-09-02 10:08:11', 1, '1'),
(64, 1, 1, '20250902003', 2.00, 0.10, 2.10, 0.00, 2.10, '2025-09-02 10:14:18', 1, '1'),
(65, 1, 1, '20250902004', 5.00, 0.25, 5.25, 0.00, 5.25, '2025-09-02 18:24:06', 1, '1'),
(66, 1, 1, '20250903001', 2.00, 0.10, 2.10, 0.00, 2.10, '2025-09-02 20:01:41', 1, '1'),
(67, 1, 1, '20250903002', 5.00, 0.25, 5.25, 0.00, 5.25, '2025-09-02 20:02:12', 1, '1'),
(68, 1, 1, '20250903003', 12.00, 0.60, 12.60, 0.00, 12.60, '2025-09-02 20:09:18', 1, '1'),
(69, 1, 1, '20250903004', 12.00, 0.60, 12.60, 0.00, 12.60, '2025-09-02 20:10:32', 1, '1'),
(70, 1, 1, '20250903005', 15.00, 0.75, 15.75, 0.00, 15.75, '2025-09-02 20:11:45', 1, '1'),
(71, 1, 1, '20250903006', 5.00, 0.25, 5.25, 0.00, 5.25, '2025-09-03 09:52:22', 1, '1'),
(72, 1, 1, '20250903007', 5.00, 0.25, 5.25, 0.00, 5.25, '2025-09-03 09:53:02', 1, '1'),
(73, 1, 1, '20250903008', 5.00, 0.25, 5.25, 0.00, 5.25, '2025-09-03 10:01:05', 1, '1'),
(74, 1, 1, '20250903009', 2.00, 0.10, 2.10, 0.00, 2.10, '2025-09-03 10:01:19', 1, '1'),
(75, 1, 1, '20250903010', 2.00, 0.10, 2.10, 0.00, 2.10, '2025-09-03 10:30:02', 1, '1'),
(76, 1, 1, '20250903011', 5.00, 0.25, 5.25, 0.00, 5.25, '2025-09-03 10:30:24', 1, '1'),
(77, 1, 1, '20250903012', 5.00, 0.25, 5.25, 0.00, 5.25, '2025-09-03 10:32:24', 1, '1'),
(78, 1, 1, '20250903013', 2.00, 0.10, 2.10, 0.00, 2.10, '2025-09-03 11:21:56', 1, '1'),
(79, 1, 1, '20250903014', 10.00, 0.50, 10.50, 0.00, 10.50, '2025-09-03 11:22:32', 1, '1'),
(80, 2, 1, '20250903015', 2.00, 0.10, 2.10, 0.00, 2.10, '2025-09-03 15:04:05', 2, '1'),
(81, 2, 1, '20250903016', 5.00, 0.25, 5.25, 0.00, 5.25, '2025-09-03 15:06:34', 2, '1'),
(82, 6, 2, '20250903017', 5.00, 0.25, 5.25, 0.00, 5.25, '2025-09-03 15:08:01', 6, '1'),
(83, 6, 2, '20250903018', 5.00, 0.25, 5.25, 0.00, 5.25, '2025-09-03 15:15:33', 6, '1'),
(84, 1, 1, '20250903019', 5.00, 0.25, 5.25, 0.00, 5.25, '2025-09-03 15:26:24', 1, '1'),
(85, 1, 1, '20250903020', 10.00, 0.50, 10.50, 0.00, 10.50, '2025-09-03 15:26:49', 1, '1'),
(86, 2, 1, '20250903021', 10.00, 0.50, 10.50, 0.00, 10.50, '2025-09-03 15:33:30', 2, '1'),
(87, 2, 1, '20250903022', 12.00, 0.60, 12.60, 0.00, 12.60, '2025-09-03 16:53:28', 2, '1'),
(88, 2, 1, '20250903023', 4.00, 0.20, 4.20, 0.00, 4.20, '2025-09-03 16:55:05', 2, '1'),
(89, 6, 2, '20250904001', 2.00, 0.10, 2.10, 0.00, 2.10, '2025-09-04 10:45:57', 6, '1'),
(90, 1, 1, '20251001001', 10.00, 0.50, 10.50, 0.00, 10.50, '2025-10-01 10:40:21', 1, '1'),
(91, 1, 1, '20251001002', 4.00, 0.20, 4.20, 0.00, 4.20, '2025-10-01 17:09:50', 1, '1'),
(92, 1, 1, '20251001003', 2.00, 0.10, 2.10, 0.00, 2.10, '2025-10-01 17:10:22', 1, '1');

-- --------------------------------------------------------

--
-- Table structure for table `pos_order_item`
--

CREATE TABLE `pos_order_item` (
  `order_item_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) NOT NULL,
  `product_qty` int(11) NOT NULL,
  `product_price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pos_order_item`
--

INSERT INTO `pos_order_item` (`order_item_id`, `order_id`, `product_id`, `product_qty`, `product_price`) VALUES
(14, 10, 6, 1, 5.00),
(15, 10, 2, 1, 2.00),
(16, 10, 14, 1, 5.00),
(17, 10, 18, 1, 15.00),
(18, 11, 1, 1, 2.00),
(19, 11, 2, 1, 2.00),
(20, 11, 18, 1, 15.00),
(21, 12, 6, 2, 5.00),
(22, 12, 4, 1, 5.00),
(23, 12, 5, 2, 5.00),
(24, 12, 24, 8, 2.00),
(25, 12, 25, 9, 2.00),
(26, 13, 6, 1, 5.00),
(27, 14, 24, 1, 2.00),
(28, 14, 25, 1, 2.00),
(29, 15, 2, 1, 2.00),
(30, 15, 13, 1, 5.00),
(31, 15, 26, 1, 2.00),
(32, 16, 22, 1, 1.50),
(33, 16, 21, 3, 6.00),
(34, 16, 23, 1, 1.50),
(35, 16, 27, 4, 1.00),
(36, 17, 2, 1, 2.00),
(37, 17, 14, 1, 5.00),
(38, 17, 21, 1, 6.00),
(39, 17, 26, 1, 2.00),
(40, 18, 11, 1, 4.00),
(41, 18, 12, 1, 5.00),
(42, 18, 6, 1, 5.00),
(43, 18, 1, 1, 2.00),
(44, 18, 2, 1, 2.00),
(45, 18, 14, 1, 5.00),
(46, 19, 1, 1, 2.00),
(47, 19, 18, 1, 15.00),
(48, 19, 26, 1, 2.00),
(49, 24, 1, 1, 2.00),
(50, 24, 2, 1, 2.00),
(51, 24, 20, 1, 4.00),
(52, 28, 10, 1, 2.00),
(53, 28, 11, 1, 4.00),
(54, 28, 9, 1, 3.00),
(55, 29, 4, 1, 5.00),
(56, 29, 18, 1, 15.00),
(57, 29, 13, 1, 5.00),
(58, 29, 26, 1, 2.00),
(59, 30, 1, 1, 2.00),
(60, 30, 10, 1, 2.00),
(61, 30, 12, 1, 5.00),
(62, 30, 27, 2, 1.00),
(63, 31, 15, 1, 5.00),
(64, 31, 13, 1, 5.00),
(65, 32, 2, 1, 2.00),
(66, 32, 22, 1, 1.50),
(67, 32, 13, 1, 5.00),
(68, 33, 1, 1, 2.00),
(69, 33, 26, 1, 2.00),
(70, 33, 10, 1, 2.00),
(71, 34, 2, 1, 2.00),
(72, 34, 22, 1, 1.50),
(73, 35, 27, 2, 1.00),
(74, 35, 24, 1, 2.00),
(75, 36, 1, 1, 2.00),
(76, 36, 27, 2, 1.00),
(77, 37, 27, 2, 1.00),
(78, 37, 25, 1, 2.00),
(79, 38, 2, 1, 2.00),
(80, 38, 9, 1, 3.00),
(81, 38, 12, 1, 5.00),
(82, 38, 24, 1, 2.00),
(83, 38, 27, 1, 1.00),
(84, 39, 2, 1, 2.00),
(85, 39, 9, 1, 3.00),
(86, 39, 12, 1, 5.00),
(87, 39, 24, 1, 2.00),
(88, 39, 27, 1, 1.00),
(89, 40, 16, 1, 12.00),
(90, 41, 18, 1, 15.00),
(91, 42, 4, 1, 5.00),
(92, 42, 21, 1, 6.00),
(93, 42, 20, 1, 4.00),
(94, 42, 24, 1, 2.00),
(95, 43, 6, 2, 5.00),
(96, 43, 18, 2, 15.00),
(97, 43, 22, 1, 1.50),
(98, 44, 22, 1, 1.50),
(99, 44, 4, 1, 5.00),
(100, 45, 4, 1, 5.00),
(101, 45, 2, 1, 2.00),
(102, 45, 22, 1, 1.50),
(103, 46, 22, 1, 1.50),
(104, 47, 2, 1, 2.00),
(105, 47, 1, 1, 2.00),
(106, 47, 27, 2, 1.00),
(107, 50, 2, 1, 2.00),
(108, 50, 12, 1, 5.00),
(109, 50, 24, 1, 2.00),
(110, 51, 27, 1, 1.00),
(111, 51, 12, 1, 5.00),
(112, 52, 6, 2, 5.00),
(113, 52, 24, 2, 2.00),
(114, 53, 22, 1, 1.50),
(115, 53, 2, 1, 2.00),
(116, 53, 1, 1, 2.00),
(117, 54, 1, 6, 2.00),
(118, 54, 6, 1, 5.00),
(119, 54, 2, 1, 2.00),
(121, 56, 1, 1, 2.00),
(123, 58, 6, 1, 5.00),
(124, 59, 27, 1, 1.00),
(125, 60, 27, 1, 1.00),
(126, 61, 23, 1, 1.50),
(127, 62, 5, 2, 25.00),
(128, 63, 4, 1, 5.00),
(129, 64, 2, 1, 2.00),
(130, 65, 3, 1, 5.00),
(131, 66, 1, 1, 2.00),
(132, 67, 5, 1, 5.00),
(133, 68, 16, 1, 12.00),
(134, 69, 16, 1, 12.00),
(135, 70, 18, 1, 15.00),
(136, 71, 4, 1, 5.00),
(137, 72, 3, 1, 5.00),
(138, 73, 3, 1, 5.00),
(139, 74, 1, 1, 2.00),
(140, 75, 1, 1, 2.00),
(141, 76, 3, 1, 5.00),
(142, 77, 3, 1, 5.00),
(143, 78, 1, 1, 2.00),
(144, 79, 3, 1, 5.00),
(145, 79, 4, 1, 5.00),
(146, 80, 1, 1, 2.00),
(147, 81, 4, 1, 5.00),
(148, 82, 4, 1, 5.00),
(149, 83, 3, 1, 5.00),
(150, 84, 4, 1, 5.00),
(151, 85, 4, 1, 5.00),
(152, 85, 3, 1, 5.00),
(153, 86, 3, 2, 5.00),
(154, 87, 16, 1, 12.00),
(155, 88, 20, 1, 4.00),
(156, 89, 24, 1, 2.00),
(157, 90, 3, 1, 5.00),
(158, 90, 4, 1, 5.00),
(159, 91, 1, 1, 2.00),
(160, 91, 2, 1, 2.00),
(161, 92, 10, 1, 2.00);

-- --------------------------------------------------------

--
-- Table structure for table `pos_product`
--

CREATE TABLE `pos_product` (
  `product_id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_image` varchar(100) NOT NULL,
  `product_price` decimal(10,2) NOT NULL,
  `bar_code` varchar(32) DEFAULT NULL,
  `ingredients` varchar(128) DEFAULT NULL,
  `stock` decimal(4,0) NOT NULL DEFAULT 0,
  `create_date` datetime DEFAULT NULL,
  `modify_date` datetime DEFAULT NULL,
  `status` enum('0','1') NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pos_product`
--

INSERT INTO `pos_product` (`product_id`, `category_id`, `product_name`, `product_image`, `product_price`, `bar_code`, `ingredients`, `stock`, `create_date`, `modify_date`, `status`) VALUES
(1, 1, 'CHEESE PIZZA', 'uploads/68410e3105f859.01806367-full-cheese-pizza (1).png', 2.00, '1234567890', NULL, 3, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(2, 1, 'CHEESE BUN', 'uploads/68410a3ff21068.21938371-stuffed-cheese-buns-1.jpg', 2.00, '', '', 16, '2025-06-26 18:23:32', '2025-06-26 16:55:15', '1'),
(3, 1, 'PANNER PIZZA', 'uploads/684109fe9cb243.01824892-paneer-pizza-recipe-1.jpg', 5.00, NULL, NULL, 9, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(4, 2, 'CHICKEN PIZZA', 'uploads/68413323b4a4c6.13086463-chicken-pizza-1-500x500.jpeg', 5.00, NULL, NULL, 12, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(5, 2, 'CHICKEN PIZZA SANDWICH', 'uploads/684132426be260.55828567-chicken-tikka-sandwich-hero-500x500.jpg', 5.00, NULL, NULL, 17, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(6, 2, 'CHICKEN BBQ ROLL', 'uploads/684132b57f3cf8.10379838-BBQ-Chicken-Wraps-4-500x500.jpg', 5.00, NULL, NULL, 18, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(7, 1, 'VEGETABLE PIZZA', 'uploads/68410f2b79f641.65915131-veggie-pizza-recipe-09-2-500x500.jpg', 5.00, NULL, NULL, 20, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(8, 1, 'MUSHROOM CHEESE PUFF', 'uploads/68410f9fcdefc7.39014539-Mushroom-Cheese-Puff-Bites-5-500x500.jpg', 3.00, NULL, NULL, 20, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(9, 1, 'PANNER ROLL (MINI)', 'uploads/684110a306d858.19388026-Paneer-kathi-Roll-Featured-1.jpg', 3.00, NULL, NULL, 20, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(10, 1, 'PUNJABI SAMOSA', 'uploads/68411193587a21.14465198-Best-Indian-Punjabi-Samosa-Recipe-500x500.jpg', 2.00, NULL, NULL, 19, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(11, 1, 'VADA PAV', 'uploads/684111d52ff435.53171434-vada-pav-2-500x500.jpg', 4.00, NULL, NULL, 20, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(12, 1, 'VEG. BURGER', 'uploads/6841122ad87d76.51053722-burger-recipe-1-500x500.jpg', 5.00, NULL, NULL, 20, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(13, 2, 'CHICKEN SAMOON ROLL', 'uploads/6841129b1c7032.49589234-c7f2554644b8fed2509177ed6ebe47da.jpg', 5.00, NULL, NULL, 20, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(14, 2, 'CHICKEN DO PIAYZA', 'uploads/684112d97ddcd2.40839235-images.jpeg', 5.00, NULL, NULL, 20, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(15, 2, 'CHICKEN TANDOORI ROLL', 'uploads/6841132e3985f1.76759610-IMG_5786-500x500.jpg', 5.00, NULL, NULL, 20, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(16, 4, 'CHICKEN BIRYANI WITH RAITA', 'uploads/6841138edacd53.79066952-chicken_biryani_new_blog-500x500.jpg', 12.00, NULL, NULL, 17, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(17, 4, 'VEGETABLE BIRYANI WITH RAITA', 'uploads/684113dcd5e729.16631328-40343030_1-qmin-veg-biryani-raita.jpg', 10.00, NULL, NULL, 20, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(18, 4, 'CHICKEN FRIED RICE WITH MANCHURIAN', 'uploads/68411442c74182.43179075-Chicken-Manchurian-1-500x500.jpg', 15.00, NULL, NULL, 19, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(19, 4, 'VEG. FRIED RICE WITH MANCHURIAN', 'uploads/6841147d656f35.03882194-Fried-rice-lobi-manchurian-WS-1-500x500.jpg', 15.00, NULL, NULL, 20, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(20, 3, 'FRESH CREAM PASTRY', 'uploads/684114d42c6299.59951490-redvelvetpastry1-jpg-500x500.jpg', 4.00, NULL, NULL, 19, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(21, 3, 'DELIGHT PASTRY', 'uploads/684115804ccc24.03769373-77640.jpg', 6.00, '12303423451', NULL, 20, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(22, 3, 'BANANA CAKE SLICE', 'uploads/684115c3605925.23369515-banana-cake-recipe-15-500x500.jpg', 1.50, NULL, NULL, 19, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(23, 3, 'TEA CAKE SLICE', 'uploads/684115fd13bc39.87632122-Tea-Cake-500x500.png', 1.50, NULL, NULL, 19, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(24, 5, 'JUICE', 'uploads/6841163dda75f7.18332289-images (1).jpeg', 2.00, NULL, NULL, 19, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(25, 5, 'FLAVOURED MILK', 'uploads/6841168a433909.54883510-0e663268bef8199ce1b7bbaa5d94b348.png', 2.00, NULL, NULL, 20, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(26, 5, 'LABAN', 'uploads/684116d7d05b50.20646898-500x500.png', 2.00, NULL, NULL, 20, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1'),
(27, 5, 'WATER', 'uploads/6841170e7a0291.48519626-showattach-aspp-jpeg-500x500.jpg', 1.00, NULL, NULL, 17, '2025-06-26 18:23:32', '2025-06-26 18:23:32', '1');

-- --------------------------------------------------------

--
-- Table structure for table `pos_user`
--

CREATE TABLE `pos_user` (
  `user_id` int(11) NOT NULL,
  `user_name` varchar(255) NOT NULL,
  `user_email` varchar(255) NOT NULL,
  `user_password` varchar(255) NOT NULL,
  `user_type` enum('Admin','User') NOT NULL,
  `user_status` enum('Active','Inactive') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pos_user`
--

INSERT INTO `pos_user` (`user_id`, `user_name`, `user_email`, `user_password`, `user_type`, `user_status`) VALUES
(1, 'admin', 'admin@email.com', '$2a$12$DET8.NMRbskMp8vyegJP.OHn.tz1LucXUqrtd9m.WT3DbZt1FNq5u', 'Admin', 'Active'),
(2, 'User', 'user@email.com', '$2y$10$I7MAS3QQxzEMgPK4yxAyT.vTeU0SoHMPVH3q4cutFudOc.cs0xGQq', 'User', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_image` text DEFAULT NULL,
  `brand_id` int(11) NOT NULL DEFAULT 0,
  `categories_id` int(11) NOT NULL,
  `quantity` varchar(255) NOT NULL,
  `rate` varchar(255) NOT NULL,
  `active` int(11) NOT NULL DEFAULT 0,
  `status` int(11) NOT NULL DEFAULT 0,
  `create_date` datetime DEFAULT NULL,
  `modify_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`product_id`, `product_name`, `product_image`, `brand_id`, `categories_id`, `quantity`, `rate`, `active`, `status`, `create_date`, `modify_date`) VALUES
(1, 'CHEESE PIZZA', '', 0, 1, '556', '2.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(2, 'CHEESE BUN', '', 0, 1, '124', '2.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(3, 'PANNER PIZZA', '', 0, 1, '198', '5.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(4, 'VEGETABLE PIZZA', '', 0, 1, '349', '5.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(5, 'MUSHROOM CHEESE PUFF', '', 0, 1, '556', '3.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(6, 'PANNER ROLL (MINI)', '', 0, 1, '545', '3.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(7, 'VEGETABLE ROLL (MINI)', '', 0, 1, '341', '3.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(8, 'PUNJABI SAMOSA', '', 0, 1, '439', '2.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(9, 'VADA PAV', '', 0, 1, '432', '4.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(10, 'VEG. BURGER ', NULL, 0, 1, '99', '5.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(11, 'PANNER CHILLY ROLL', NULL, 0, 1, '100', '5.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(12, 'Paneer tortilla wrap', NULL, 0, 1, '99', '5.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(13, 'VEGETABLES SANDWICH', NULL, 0, 1, '99', '5.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(14, 'VEGETABLES SANDWICH', NULL, 0, 1, '100', '5.00', 2, 2, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(15, 'CHICKEN PIZZA', NULL, 0, 2, '100', '5.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(16, 'CHICKEN PIZZA SANDWICH', NULL, 0, 2, '99', '5.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(17, 'CHICKEN BBQ ROLL', NULL, 0, 2, '100', '5.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(18, 'CHICKEN SAMOON ROLL', NULL, 0, 2, '100', '5.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(19, 'CHICKEN DO PIAYZA', NULL, 0, 2, '99', '5.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(20, 'CHICKEN TANDORI ROLL', NULL, 0, 2, '100', '5.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(21, 'CHICKEN TIKKA ROLL', NULL, 0, 2, '100', '5.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(22, 'CHICKEN MANGOLAIN', NULL, 0, 2, '100', '5.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(23, 'CHICKEN BURGER ', NULL, 0, 2, '100', '5.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(24, 'CHICKEN PUFF', NULL, 0, 2, '100', '3.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(25, 'CHICKEN TART', NULL, 0, 2, '100', '3.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(26, 'CHICKEN SANWICH', NULL, 0, 2, '100', '5.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(27, 'CHICKEN TIKKA SANDWICH ', NULL, 0, 2, '100', '5.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(28, 'CHICKEN BIRYANI WITH RAITA', NULL, 0, 4, '100', '12.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(29, 'VEGETABLE BIRYANI WITH RAITA ', NULL, 0, 4, '100', '10.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(30, 'CHICKEN FRIED RICE WITH MANCHURIAN', NULL, 0, 4, '100', '15.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(31, 'VEG. FRIED RICE WITH MANCHURIAN ', NULL, 0, 4, '100', '15.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(32, 'FRESH CREAM PASTRY', NULL, 0, 3, '100', '4.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(33, 'DELIGHT PASTRY ', NULL, 0, 3, '100', '6.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(34, 'MUFFIN (VANILLA/ CHOCOLATE)', NULL, 0, 3, '100', '3.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(35, 'TEA CAKE SLICE ', NULL, 0, 3, '100', '1.50', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(36, 'BANANA CAKE SLICE ', NULL, 0, 3, '100', '1.50', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(37, 'LARGE COOKIES ', NULL, 0, 3, '100', '1.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(38, 'MILK CAKE (LOTUS /OREA MILK)', NULL, 0, 3, '100', '10.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(39, 'LAVA CAKE ', NULL, 0, 3, '100', '7.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(40, 'BROWINI', NULL, 0, 3, '100', '5.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(41, 'JUICE ', NULL, 0, 5, '100', '2.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(42, 'FLAVOURED MILK', NULL, 0, 5, '100', '2.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(43, 'LABAN ', NULL, 0, 5, '100', '2.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32'),
(44, 'WATER ', NULL, 0, 5, '100', '1.00', 1, 1, '2025-06-03 12:35:32', '2025-06-03 12:35:32');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_client`
--

CREATE TABLE `tbl_client` (
  `id` int(11) NOT NULL,
  `reg_no` varchar(32) DEFAULT NULL,
  `name` varchar(150) NOT NULL,
  `gender` varchar(150) NOT NULL,
  `mob_no` varchar(150) NOT NULL,
  `email` varchar(64) DEFAULT NULL,
  `grade` varchar(150) DEFAULT NULL,
  `section` varchar(32) DEFAULT NULL,
  `address` varchar(250) NOT NULL,
  `type` enum('1','2') NOT NULL DEFAULT '1' COMMENT '1: Student, 2: Teacher',
  `password` varchar(16) DEFAULT '123456',
  `designation` varchar(64) DEFAULT NULL,
  `department` varchar(32) DEFAULT NULL,
  `create_date` datetime DEFAULT NULL,
  `modify_date` datetime DEFAULT NULL,
  `delete_status` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_client`
--

INSERT INTO `tbl_client` (`id`, `reg_no`, `name`, `gender`, `mob_no`, `email`, `grade`, `section`, `address`, `type`, `password`, `designation`, `department`, `create_date`, `modify_date`, `delete_status`) VALUES
(1, '123', 'Student 3', 'Female', '7777777777', NULL, '2', NULL, 'Abu Dhabi, UAE', '1', '123456', NULL, NULL, '2025-06-04 06:40:42', NULL, 0),
(2, NULL, 'Student 4', 'Male', '6666666666', NULL, '1', NULL, 'Ajman, UAE', '1', '123456', NULL, NULL, '2025-06-04 06:34:16', NULL, 0),
(3, NULL, 'Student 1', 'Male', '9999999999', NULL, '1', NULL, 'Dubai, UAE', '1', '123456', NULL, NULL, '2025-06-04 06:34:20', NULL, 0),
(4, NULL, 'Student 2', 'Female', '8888888888', NULL, '2', NULL, 'Sharjah, UAE', '1', '123456', NULL, NULL, '2025-06-03 12:36:51', NULL, 0),
(5, NULL, 'Ayoub Updated', 'Male', '555111299', NULL, '5', NULL, 'Abu Dhabi, UAE', '1', '123456', NULL, NULL, '2025-06-04 10:50:39', '2025-06-04 10:50:39', 0),
(6, NULL, 'Teacher 1', 'Male', '98765354321', 'teacher@email.com', '', NULL, 'Sharjah', '2', '123456', NULL, NULL, '2025-06-11 10:50:39', '2025-06-11 10:50:39', 0),
(7, NULL, 'Teacher 2', 'Female', '9098977968', 'teacher2@email.com', '', NULL, 'Sharjah, UAE', '2', '123456', NULL, NULL, '2025-06-15 10:50:39', '2025-06-15 10:50:39', 0),
(8, 'SAS008', 'Omima Abdelaziz Aly Eladel', '', '', '', '', '', '', '2', '123456', 'Head Of Department-Arabic', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(9, 'SAS012', 'Anusha Raj Gururaj', '', '', '', '', '', '', '2', '123456', 'Registrar', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(10, 'SAS032', 'Luisa Pangan Espino', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(11, 'SAS035', 'Sandhya Nair', '', '', '', '', '', '', '2', '123456', 'Head Of Department-Maths', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(12, 'SAS050', 'Jijesh Padiyil Ravindran Peetta Kandy', '', '', '', '', '', '', '2', '123456', 'CCA Coordinator', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(13, 'SAS053', 'Riddhi Punaji Kumthekar Punaji Shivram Kumthekar', '', '', '', '', '', '', '2', '123456', 'Performing Arts Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(14, 'SAS084', 'Devi Veeravalli Subba Rao Veeravalli', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(15, 'SAS097', 'Jinu Renju', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(16, 'SAS098', 'Solomon Raja', '', '', '', '', '', '', '2', '123456', 'Music Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(17, 'SAS104', 'Tayyaba Hadia Mohammed Muzzammil Ahmed', '', '', '', '', '', '', '2', '123456', 'Primary Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(18, 'SAS108', 'Priyanthi Amarasinghe Kankanamge', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(19, 'SAS117', 'Resmi Manoj Kuttan Chandran', '', '', '', '', '', '', '2', '123456', 'Accountant', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(20, 'SAS133', 'Linet Veena Dsouza Ligoury Sequeira', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(21, 'SAS170', 'Gargi Sinha Roy', '', '', '', '', '', '', '2', '123456', 'Primary Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(22, 'SAS197', 'Vinnii Gulati Wo Naveen Gulati', '', '', '', '', '', '', '2', '123456', 'Primary Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(23, 'SAS207', 'Saju Samuel Samuel Chacko', '', '', '', '', '', '', '2', '123456', 'Music Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(24, 'SAS210', 'Anooja Jayakumar Nair', '', '', '', '', '', '', '2', '123456', 'Sr.Hr Executive', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(25, 'SAS220', 'Criselda Retrato Cabiles', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(26, 'SAS233', 'Nasreen Banu Umair Mohimtulay', '', '', '', '', '', '', '2', '123456', 'Primary Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(27, 'SAS235', 'Rani Aiswarya Renjith Kumar Madathil Raveendran Pillai', '', '', '', '', '', '', '2', '123456', 'Nurse', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(28, 'SAS239', 'Sawsan Abdulaziem Osman', '', '', '', '', '', '', '2', '123456', 'Arabic Secretary', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(29, 'SAS240', 'Arogya Reddy Peddireddy', '', '', '', '', '', '', '2', '123456', 'Principal', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(30, 'SAS242', 'Anjum Ummer Farooq Mohammed ', '', '', '', '', '', '', '2', '123456', 'Primary Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(31, 'SAS243', 'Samsun Nahar Syed Mohammad Shoruv Uddin', '', '', '', '', '', '', '2', '123456', 'Primary Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(32, 'SAS244', 'Tina Thomas Thomas Mathew', '', '', '', '', '', '', '2', '123456', 'Head Of Department-English', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(33, 'SAS248', 'Smitha Jayachandran Govindan Janardhanan', '', '', '', '', '', '', '2', '123456', 'ICT And STEM Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(34, 'SAS253', 'Jamila Hamza Kanchwala Hamza Ebrahim Kanchwala', '', '', '', '', '', '', '2', '123456', 'Counsellor', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(35, 'SAS255', 'Muhammed Shadhul Saleem Vazakkal Kunchimoideen', '', '', '', '', '', '', '2', '123456', 'ICT And STEM Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(36, 'SAS260', 'Nancy Francis Francis', '', '', '', '', '', '', '2', '123456', 'Secretary ', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(37, 'SAS267', 'Shanika Madushani Manala Arachchige', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(38, 'SAS268', 'Nafisa Husain Pishori', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(39, 'SAS269', 'Rangeela Thannikkal Rajan', '', '', '', '', '', '', '2', '123456', 'KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(40, 'SAS272', 'Shanti Venkatraman Krishnaswamy Lakshmikanthan', '', '', '', '', '', '', '2', '123456', 'Vice Principal', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(41, 'SAS276', 'Ambreen Abrar Abrar Ahmad', '', '', '', '', '', '', '2', '123456', 'Urdu Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(42, 'SAS285', 'Sathia Priya Solomon Raja Padmanabhan', '', '', '', '', '', '', '2', '123456', 'KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(43, 'SAS292', 'Priscilla Antony Raj Antony Raj', '', '', '', '', '', '', '2', '123456', 'French Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(44, 'SAS294', 'Keba Joseph Xavier Jeyakodi  Jeyakodi', '', '', '', '', '', '', '2', '123456', 'Head Of Department-Second Languages', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(45, 'SAS297', 'Dalya Mohamed Elfatih Abdalla Osman', '', '', '', '', '', '', '2', '123456', 'Arabic Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(46, 'SAS300', 'Insiya Mazahir Boriawala', '', '', '', '', '', '', '2', '123456', 'Primary Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(47, 'SAS302', 'Nilophar Mujahid Mohammed Mujahid', '', '', '', '', '', '', '2', '123456', 'KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(48, 'SAS303', 'Anum Waheeduddin Waheeduddin ', '', '', '', '', '', '', '2', '123456', 'KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(49, 'SAS304', 'Pooja Sandip Bhatya', '', '', '', '', '', '', '2', '123456', 'KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(50, 'SAS305', 'Faiza Naseem', '', '', '', '', '', '', '2', '123456', 'Islamic Studies Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(51, 'SAS310', 'Sonu Rani Kartar Singh', '', '', '', '', '', '', '2', '123456', 'Hindi Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(52, 'SAS311', 'Swati Gupta Dinesh Kumar Gupta', '', '', '', '', '', '', '2', '123456', 'Hindi Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(53, 'SAS312', 'Ne Jonah Pamei Namchingdin Pamei ', '', '', '', '', '', '', '2', '123456', 'Music Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(54, 'SAS321', 'Peshala Malkanthi Sarath Chandra Hewagamage', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(55, 'SAS327', 'Erum Jahan Muhammad Wajahat Asif', '', '', '', '', '', '', '2', '123456', 'KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(56, 'SAS328', 'Bibina Madavanaparambil Bavakunju', '', '', '', '', '', '', '2', '123456', 'Head Of Department-Science', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(57, 'SAS329', 'Raina Anvar Anvar Hasan', '', '', '', '', '', '', '2', '123456', 'Malayalam Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(58, 'SAS332', 'Nema Devi Shobha Ram', '', '', '', '', '', '', '2', '123456', 'Physical Education Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(59, 'SAS345', 'Marina Gomes Arthur Edward Gomes', '', '', '', '', '', '', '2', '123456', 'English Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(60, 'SAS366', 'Prema Rathinam Marimuthu Kanniyan', '', '', '', '', '', '', '2', '123456', 'Tamil Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(61, 'SAS371', 'Meljo Puthuva Jose Jose Puthuva Vareeth', '', '', '', '', '', '', '2', '123456', 'Operations Manager', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(62, 'SAS375', 'Farnaz Hassan Airaj Mohammad', '', '', '', '', '', '', '2', '123456', 'Social Studies Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(63, 'SAS378', 'Jacinta Francis David George Mascarenhas', '', '', '', '', '', '', '2', '123456', 'Primary Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(64, 'SAS379', 'Smita Agnihotri Deepak Agnihotri', '', '', '', '', '', '', '2', '123456', 'KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(65, 'SAS380', 'Venkata Swapna Bomireddy Tadipatri Naga Pratap Reddy', '', '', '', '', '', '', '2', '123456', 'KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(66, 'SAS382', 'Meenakshi Hariharasudhan Panneerselvam', '', '', '', '', '', '', '2', '123456', 'KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(67, 'SAS387', 'Noshin Saba Shamsul Haque', '', '', '', '', '', '', '2', '123456', 'Primary Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(68, 'SAS394', 'Revathi Shrinivas Bhairi', '', '', '', '', '', '', '2', '123456', 'Hindi Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(69, 'SAS395', 'Shaista Parween Sahazad Ahammed Sayed', '', '', '', '', '', '', '2', '123456', 'Special Educator', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(70, 'SAS397', 'Samar Mansour Aboelezz Ibrahim', '', '', '', '', '', '', '2', '123456', 'Arabic Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(71, 'SAS401', 'Roopashree Raghavendra Kotian ', '', '', '', '', '', '', '2', '123456', 'Accounts Assistant', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(72, 'SAS404', 'Lidwina Joseph Idaya Joseph', '', '', '', '', '', '', '2', '123456', 'Admissions Executive', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(73, 'SAS406', 'Rajeev Chhaya Sadasivan Gopalan Asan', '', '', '', '', '', '', '2', '123456', 'Head Of Department-Social Studies', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(74, 'SAS408', 'Ashitha Anas Asharaf', '', '', '', '', '', '', '2', '123456', 'Special Educator', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(75, 'SAS419', 'Tanushree Ghosh Tapas Routh ', '', '', '', '', '', '', '2', '123456', 'KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(76, 'SAS420', 'Tejaswini Santosh Mohite', '', '', '', '', '', '', '2', '123456', 'KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(77, 'SAS422', 'Nazia Nayyar Vajheeyddin Mohmmed', '', '', '', '', '', '', '2', '123456', 'KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(78, 'SAS424', 'Sudheesh Sukumaran Sukumaran', '', '', '', '', '', '', '2', '123456', 'Electrician', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(79, 'SAS425', 'Sunita Hemant Sharma', '', '', '', '', '', '', '2', '123456', 'Primary Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(80, 'SAS426', 'Sanjeev Gangadharan  Kumar', '', '', '', '', '', '', '2', '123456', 'Driver', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(81, 'SAS427', 'Panambarage Deepani Sanjeevika Silva', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(82, 'SAS435', 'Sini Ibrahimkutty Mathilakathuveettil', '', '', '', '', '', '', '2', '123456', 'Primary Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(83, 'SAS439', 'Sachini Bhagya Uggala Dewage', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(84, 'SAS444', 'Swetha Prakash Gowdara Narasimha Prakash Reddy', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(85, 'SAS445', 'Feroza Shaheen Enayath Hussain', '', '', '', '', '', '', '2', '123456', 'English Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(86, 'SAS446', 'Neena Sunil Achary', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(87, 'SAS448', 'Nilima Amit Shah', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(88, 'SAS449', 'Goury Vijayakumar Mahesh Krishnan Unnikrishna Kurup', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(89, 'SAS453', 'Hapsa Basheer Ullal Melangadi', '', '', '', '', '', '', '2', '123456', 'Librarian', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(90, 'SAS454', 'Nazia Mubeen Ali Ahmed Syed', '', '', '', '', '', '', '2', '123456', 'English Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(91, 'SAS456', 'Sony Balarama Balarama', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(92, 'SAS464', 'Arun Purushothaman Purushothaman Radhakrishnan', '', '', '', '', '', '', '2', '123456', 'Electrician', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(93, 'SAS465', 'Pratiksha Pradhan', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(94, 'SAS470', 'Rita Luhagun', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(95, 'SAS475', 'Parbati Nepali', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(96, 'SAS478', 'Chakra Bir Roka', '', '', '', '', '', '', '2', '123456', 'Cleaning worker', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(97, 'SAS479', 'Nabin Budhathoki', '', '', '', '', '', '', '2', '123456', 'Cleaning worker', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(98, 'SAS480', 'Sajan Chanda', '', '', '', '', '', '', '2', '123456', 'Cleaning worker', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(99, 'SAS482', 'Shuvam Singh Nepali ', '', '', '', '', '', '', '2', '123456', 'Cleaning worker', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(100, 'SAS484', 'Anju Shrestha Tamang', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(101, 'SAS486', 'Prakash Budhathoki Tika Ram Budhathoki ', '', '', '', '', '', '', '2', '123456', 'Cleaning worker', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(102, 'SAS487', 'Deepthi Valsala Ratheesh Kumar', '', '', '', '', '', '', '2', '123456', 'Receptionist ', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(103, 'SAS489', 'Salma Zainab Mir Mohsin Ali', '', '', '', '', '', '', '2', '123456', 'Pre KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(104, 'SAS490', 'Sylivia Nalwadda', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(105, 'SAS500', 'Rebecca Teresa Louis Dennis Louis', '', '', '', '', '', '', '2', '123456', 'English Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(106, 'SAS503', 'Tika Baraili', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(107, 'SAS506', 'Vidya Athipatta Chandran Vazhapilly', '', '', '', '', '', '', '2', '123456', 'Social Studies Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(108, 'SAS509', 'Karuna Sharma Hira Lal Sharma', '', '', '', '', '', '', '2', '123456', 'Pre KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(109, 'SAS511', 'Geetha Kumari Kumarasinha', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(110, 'SAS517', 'Joan Kiiza', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(111, 'SAS519', 'Aswathi Anand Kumar Ananda Kumar', '', '', '', '', '', '', '2', '123456', 'Doctor', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(112, 'SAS523', 'Jasheera Fathima Burhan Rasheed Burhan Rasheed', '', '', '', '', '', '', '2', '123456', 'KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(113, 'SAS524', 'Keerthana Ramalingam Ramalingam Rangaswamy', '', '', '', '', '', '', '2', '123456', 'KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(114, 'SAS525', 'Ramya Balaji Pothiraj', '', '', '', '', '', '', '2', '123456', 'Primary Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(115, 'SAS526', 'Chandhni Muralidharan Premdas Muralidharan Padincharechira', '', '', '', '', '', '', '2', '123456', 'Pre KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(116, 'SAS527', 'Zeenab Banu Zaffar', '', '', '', '', '', '', '2', '123456', 'Primary Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(117, 'SAS528', 'Merlin Fernando Sekar Suppiah', '', '', '', '', '', '', '2', '123456', 'Pre KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(118, 'SAS529', 'Swathi Krishna Ponnully Krishnan Krishnan Ponnully', '', '', '', '', '', '', '2', '123456', 'Social Worker', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(119, 'SAS532', 'Nivedhana Yoganandhan Narendra Lakshminarayan', '', '', '', '', '', '', '2', '123456', 'Pre KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(120, 'SAS535', 'Naomi Asante', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(121, 'SAS538', 'Erandika Sewwandi Rathnasiri Kumburegedara ', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(122, 'SAS540', 'Prasadini Malika Ariyadasa', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(123, 'SAS541', 'Irish Tiffany Sopoco Wallat ', '', '', '', '', '', '', '2', '123456', 'IT Admin', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(124, 'SAS557', 'Sumayya Mohamed Aslam', '', '', '', '', '', '', '2', '123456', 'Islamic Studies Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(125, 'SAS559', 'Francisca Charlie Gonsalves Charlie Gonsalves', '', '', '', '', '', '', '2', '123456', 'Math Teacher ', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(126, 'SAS560', 'Pallavi Kuldeep Chawla Chawla', '', '', '', '', '', '', '2', '123456', 'KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(127, 'SAS561', 'Divya Bhaskar Bhaskar', '', '', '', '', '', '', '2', '123456', 'Nurse', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(128, 'SAS563', 'Tisha Titty Johns', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(129, 'SAS564', 'Sheeba Raphel Geevarghese Pulikkottil James', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(130, 'SAS565', 'Bishnu Rai', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(131, 'SAS568', 'Saba Tbassum Faraz Ahmad', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(132, 'SAS569', 'Susmitha Priya Darsini Annadanam', '', '', '', '', '', '', '2', '123456', 'Pre KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(133, 'SAS570', 'Arundathi Athni Srinivas Machavaram Srinivas Rao', '', '', '', '', '', '', '2', '123456', 'KG Head', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(134, 'SAS573', 'Santoshi Bishwakarma', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(135, 'SAS574', 'Yasmeen Nazir Ahmed Shaikh', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(136, 'SAS578', 'Rekha B K', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(137, 'SAS579', 'Malarvizhi Rathinam Rathinam', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(138, 'SAS581', 'Athira Rakesh Sathees Kumar Kesavan Nair Vijayalekshmi', '', '', '', '', '', '', '2', '123456', 'English Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(139, 'SAS585', 'Sumitra Malla', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(140, 'SAS587', 'Nour El Houda Djema', '', '', '', '', '', '', '2', '123456', 'Arabic Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(141, 'SAS592', 'Pranitha Jeevendrakumar', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(142, 'SAS593', 'Buddhi Maya Sunar', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(143, 'SAS595', 'Fatema Abbas Kapadia Cement Bakir', '', '', '', '', '', '', '2', '123456', 'KG Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(144, 'SAS597', 'Marwa Abdelhameed Elsaid Abdelhameed Gafer', '', '', '', '', '', '', '2', '123456', 'Arabic Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(145, 'SAS601', 'Annamma Joseph Cherian Johnson ', '', '', '', '', '', '', '2', '123456', 'Math Teacher ', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(146, 'SAS603', 'Kannan Karunakaran Karunakaran Mattathil Nanu', '', '', '', '', '', '', '2', '123456', 'Physical Education Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(147, 'SAS606', 'Ambika Magar', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(148, 'SAS607', 'Prasadika Jayamali Rankoth Pedige', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(149, 'SAS608', 'Mariam Saeed Abdullah Alhajeri', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(150, 'SAS609', 'Eiman Saeed Ahmed Hassan Alnaqbi', '', '', '', '', '', '', '2', '123456', 'Admin Assistant', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(151, 'SAS610', 'Merlin Jose Jose', '', '', '', '', '', '', '2', '123456', 'Physics Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(152, 'SAS611', 'Swargika Shehani Gamlath Gamlath Arachchilage', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(153, 'SAS612', 'Kiran Suresh Chander Parashar', '', '', '', '', '', '', '2', '123456', 'Physical Education Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(154, 'SAS613', 'Pooja Nair Vasudev Murali Nair Vasudev', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(155, 'SAS615', 'Soumya Anoop Mohanadas Krishnanunny Menon', '', '', '', '', '', '', '2', '123456', 'HR Assistant', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(156, 'SAS620', 'Nancy Puthanveetil Jacob Manojkumar Puthanveetil', '', '', '', '', '', '', '2', '123456', 'Primary Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(157, 'SAS621', 'Manjusha Chiyyancheri Kuruppanveettil Balan Kodackal', '', '', '', '', '', '', '2', '123456', 'Malayalam Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(158, 'SAS622', 'Moonadath Usha Sunil Dath', '', '', '', '', '', '', '2', '123456', 'Special Educator', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(159, 'SAS623', 'Priti Gurmukh Sahani', '', '', '', '', '', '', '2', '123456', 'Social Studies Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(160, 'SAS624', 'Stella Waydande Iruthayanathan Sewri', '', '', '', '', '', '', '2', '123456', 'English Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(161, 'SAS625', 'Yara Seraa Eid', '', '', '', '', '', '', '2', '123456', 'Arabic Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(162, 'SAS627', 'Shamla Ismail Mullamadakkal', '', '', '', '', '', '', '2', '123456', 'ICT Primary Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(163, 'SAS630', 'Anju Joseph Joseph', '', '', '', '', '', '', '2', '123456', 'Science Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(164, 'SAS632', 'Krishnaja Prasanth Unnikrishnan', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(165, 'SAS634', 'Gayathri Haridas Haridas Purushothaman Pillai', '', '', '', '', '', '', '2', '123456', 'Commerce Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(166, 'SAS636', 'Snehanjani Appikatla Sai', '', '', '', '', '', '', '2', '123456', 'PRT ICT & STEM', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(167, 'SAS637', 'Dina Mesaed Mohamed Mesaed', '', '', '', '', '', '', '2', '123456', 'Arabic Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(168, 'SAS639', 'Jijo Thomas Gopala Krishnan', '', '', '', '', '', '', '2', '123456', 'Electrician', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(169, 'SAS642', 'Thilini Kaushalya Vidanagamage', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(170, 'SAS645', 'Maya Susan Thomas Nadavallil Kurien', '', '', '', '', '', '', '2', '123456', 'Primary Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(171, 'SAS646', 'Hirushi Nileka Maduwanthi Dahanal Gamage', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(172, 'SAS647', 'Aisha Abdulla Ibrahim Ahmed Alhammadi', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(173, 'SAS648', 'Hind Ibrahim Abdalla Ibrahim Al Ali', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(174, 'SAS649', 'Eshani Malki Perara Dabara Liyanage', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(175, 'SAS650', 'Anushka Madumali Fernando Wewalage', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(176, 'SAS652', 'Vidhya Vijayan Jayasankar Thayappalli', '', '', '', '', '', '', '2', '123456', 'Performing Arts Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(177, 'SAS653', 'Smrithi Murali Narayanan Muraleedharan Nair', '', '', '', '', '', '', '2', '123456', 'Math Teacher ', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(178, 'SAS655', 'Evangeline Jemimah Sundar Singh Sundar Singh Jacob', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(179, 'SAS658', 'Nicolai Tenebro Piyaw', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(180, 'SAS659', 'Maheshi Kanishka Bandara Samarakoon Mudiyanselage', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(181, 'SAS660', 'Indu Prathap Chand Babu Sivaram', '', '', '', '', '', '', '2', '123456', 'Lab Attendant', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(182, 'SAS663', 'Shaimaa Hassan Ibrahim Shaban', '', '', '', '', '', '', '2', '123456', 'Arabic Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(183, 'SAS664', 'Prasanna Kumar Simon Simon Sinnapain', '', '', '', '', '', '', '2', '123456', 'Art Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(184, 'SAS665', 'Srinivas Kalledi Narayana Kalledi', '', '', '', '', '', '', '2', '123456', 'Cleaning worker', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(185, 'SAS666', 'Joshy John John Peter John Peter', '', '', '', '', '', '', '2', '123456', 'IT Admin', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(186, 'SAS667', 'Shaikha Malalla Hassan Abdalla Alnajjar', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(187, 'SAS668', 'Shamsa Mohammed Ali Abdulla Almulla', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(188, 'SAS670', 'Saran Anil Anil Kumar', '', '', '', '', '', '', '2', '123456', 'Asst Operations Manager', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(189, 'SAS671', 'Sreeragh Mannil', '', '', '', '', '', '', '2', '123456', 'Electrician', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(190, 'SAS672', 'Indughosh Anchalassery Chandraghosh', '', '', '', '', '', '', '2', '123456', 'Chemistry Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(191, 'SAS673', 'Jothi Anandakrishnan Anandakrishnan', '', '', '', '', '', '', '2', '123456', 'Math Teacher ', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(192, 'SAS674', 'Baldip Kaur Surinder Singh', '', '', '', '', '', '', '2', '123456', 'Hindi Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(193, 'SAS675', 'Iresha Sakunthala Ranaweera Pathirannehalage', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(194, 'SAS676', 'Tenson Hilari Kalappurackal Antony Hilari', '', '', '', '', '', '', '2', '123456', 'Store Keeper', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(195, 'SAS679', 'Jayakumari Rameshkumar Krishnamoorthi', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(196, 'SAS680', 'Nikini Sandeena Perera Dombawalage', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(197, 'SAS682', 'Fatima Saeed Abdalla Saeed Alhajer', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(198, 'SAS684', 'Monicah Wambui Mutuba', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(199, 'SAS685', 'Shahad Hassan Nasir Almidfa Alharthi', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(200, 'SAS686', 'Ramandeep Kaur Jaspal Singh', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(201, 'SAS687', 'Anju Asha Manoharan Raman', '', '', '', '', '', '', '2', '123456', 'Primary Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(202, 'SAS689', 'Ram Anuj Bifai', '', '', '', '', '', '', '2', '123456', 'Cleaning worker', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(203, 'SAS690', 'Reshma Crasta Permude John Crasta Permude', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(204, 'SAS691', 'Reynalyn Garcia Llana', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(205, 'SAS692', 'Jigyasa Shaurya Singh', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(206, 'SAS693', 'Smijitha Satheesan Sahadevan', '', '', '', '', '', '', '2', '123456', 'Lab Attendant', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(207, 'SAS694', 'Sophia Selvady Shwetha Antony', '', '', '', '', '', '', '2', '123456', 'Special Educator', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(208, 'SAS695', 'Jinodas Thazhathuveethil Gopi', '', '', '', '', '', '', '2', '123456', 'Graphic Designer', 'Administration', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(209, 'SAS696', 'Muaz Abdul Samad Quazi', '', '', '', '', '', '', '2', '123456', 'TGT Islamic Studies', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(210, 'SAS697', 'Sheeja Aji Raju Michael', '', '', '', '', '', '', '2', '123456', 'PGT Physics', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(211, 'SAS698', 'Haritha Dama Prasad Chebrolu', '', '', '', '', '', '', '2', '123456', 'PGT Mathematics', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(212, 'SAS699', 'Sheetal Khanna Kewal Krishan Khanna', '', '', '', '', '', '', '2', '123456', 'TGT Mathematics', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(213, 'SAS700', 'Rani Chandra Swaminathan', '', '', '', '', '', '', '2', '123456', 'TGT Social Studies', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(214, 'SAS701', 'Harsha Kulenchery Krishna Das', '', '', '', '', '', '', '2', '123456', 'PRT ICT & STEM', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(215, 'SAS702', 'Lekshmi Sailaja Saseendran Saseendran Neelakantan', '', '', '', '', '', '', '2', '123456', 'TGT English', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(216, 'SAS703', 'Terence Correya Mervin Correya', '', '', '', '', '', '', '2', '123456', 'TGT English', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(217, 'SAS704', 'Sreya Suresh', '', '', '', '', '', '', '2', '123456', 'TGT French', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(218, 'SAS705', 'Amira Awad', '', '', '', '', '', '', '2', '123456', 'PRT Arabic', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(219, 'SAS706', 'Karthika Menon Ravikumar Mambiliyath', '', '', '', '', '', '', '2', '123456', 'PGT Commerce', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(220, 'SAS707', 'Krishna Kumari Sekhar', '', '', '', '', '', '', '2', '123456', 'TGT Social Studies', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(221, 'SAS708', 'Sophia Durai Raj', '', '', '', '', '', '', '2', '123456', 'PGT Tamil', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(222, 'SAS710', 'Steffi Augustine Sequeira', '', '', '', '', '', '', '2', '123456', 'PRT Homeroom', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(223, 'SAS711', 'Selvapriya Kannappan', '', '', '', '', '', '', '2', '123456', 'PRT Physical Education', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(224, 'SAS712', 'Christeena Shaju Shaju Lukose', '', '', '', '', '', '', '2', '123456', 'PGT Art ', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(225, 'SAS713', 'Anie Roy', '', '', '', '', '', '', '2', '123456', 'PRT Homeroom', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(226, 'SAS714', 'Bhavana Harisankar Radhakrishnan Ambattil', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(227, 'SAS715', 'Ansina Baburaj Manjeriparambil Baburaj', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(228, 'SAS716', 'Nadeesha Dilrukshi Pathiraja Henarath Pathirennehelage', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(229, 'SAS718', 'Tina Liveiro Paul Anlin', '', '', '', '', '', '', '2', '123456', 'Receptionist ', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(230, 'SAS722', 'Saranya Binu', '', '', '', '', '', '', '2', '123456', 'Nanny', 'Operations', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(231, 'SAS723', 'Hind Humaid Khalifa Qatami', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(232, 'SAS724', 'Khadija Hareb Mohammed Ghulam Mohammed', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(233, 'SAS725', 'Shahrazad Hassan Hamdan Alghasyah Aldhanhani', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(234, 'SAS719', 'Anastacia Mascreen', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(235, 'SAS720', 'Vinitha Pradesh Kumar', '', '', '', '', '', '', '2', '123456', 'Assistant Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(236, 'SAS721', 'Renie C', '', '', '', '', '', '', '2', '123456', 'French Teacher', 'Academic', '2025-06-24 14:21:23', '2025-06-24 14:21:23', 0),
(237, 'STU101', 'abc', 'Male', '9218856654588', NULL, NULL, NULL, 'Jinnah', '1', '123456', NULL, NULL, '2025-08-21 14:29:31', NULL, 0),
(238, 'STU103', 'ayoub', 'MALE', '555111255', NULL, NULL, NULL, 'Dubai, UAE', '2', 'new123', NULL, NULL, '2025-08-21 14:32:51', '2025-08-25 10:36:34', 0),
(239, 'STU331', 'John Doe', 'Male', '544111222', NULL, NULL, NULL, 'Dubai, UAE', '1', '123456', NULL, NULL, '2025-08-21 14:39:05', NULL, 0),
(240, NULL, 'Abc', 'MALE', '9246786877u', NULL, NULL, NULL, 'Dubai, UAE', '1', '1234567', NULL, NULL, '2025-08-22 16:44:25', NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_email_config`
--

CREATE TABLE `tbl_email_config` (
  `e_id` int(11) NOT NULL,
  `name` varchar(500) NOT NULL,
  `mail_driver_host` varchar(5000) NOT NULL,
  `mail_port` int(11) NOT NULL,
  `mail_username` varchar(50) NOT NULL,
  `mail_password` varchar(30) NOT NULL,
  `mail_encrypt` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `create_date` datetime DEFAULT NULL,
  `modify_date` datetime DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `password`, `email`, `create_date`, `modify_date`, `status`) VALUES
(1, 'admin', '21232f297a57a5a743894a0e4a801fc3', 'admin@email.com', '2025-06-04 07:16:05', '2025-06-04 07:16:05', 1);

-- --------------------------------------------------------

--
-- Table structure for table `wallet`
--

CREATE TABLE `wallet` (
  `id` int(11) NOT NULL,
  `cust_id` int(11) NOT NULL,
  `cust_type` enum('1','2') NOT NULL DEFAULT '1',
  `balance` double(10,2) NOT NULL,
  `create_date` datetime NOT NULL,
  `modify_date` datetime NOT NULL,
  `status` enum('1','0') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wallet`
--

INSERT INTO `wallet` (`id`, `cust_id`, `cust_type`, `balance`, `create_date`, `modify_date`, `status`) VALUES
(1, 1, '1', 113.17, '2025-06-15 11:57:59', '2025-10-01 21:10:22', '1'),
(2, 6, '2', 70.08, '2025-06-15 11:59:38', '2025-09-04 14:45:57', '1'),
(3, 2, '1', 546.90, '2025-06-22 12:00:32', '2025-09-03 20:55:05', '1'),
(4, 7, '2', 147.50, '2025-06-22 12:08:45', '2025-06-22 12:34:55', '1'),
(5, 71, '2', 5.30, '2025-06-25 12:08:45', '2025-06-25 13:43:18', '1'),
(6, 3, '1', 20.00, '2025-06-25 13:48:41', '2025-06-25 13:48:41', '1');

-- --------------------------------------------------------

--
-- Table structure for table `wallet_history`
--

CREATE TABLE `wallet_history` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `cust_id` int(11) NOT NULL,
  `cust_type` tinyint(4) NOT NULL,
  `w_type` enum('0','1') NOT NULL DEFAULT '0' COMMENT '0: Deduct, 1: Add',
  `amount` decimal(8,2) NOT NULL DEFAULT 0.00,
  `wallet_number` varchar(16) DEFAULT NULL,
  `create_date` datetime NOT NULL,
  `modify_date` datetime DEFAULT NULL,
  `status` enum('1','0') NOT NULL DEFAULT '0',
  `payment_status` set('0','1','2') NOT NULL DEFAULT '2' COMMENT '0: PG Add, 1: PG Conf, 2: Default'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wallet_history`
--

INSERT INTO `wallet_history` (`id`, `order_id`, `cust_id`, `cust_type`, `w_type`, `amount`, `wallet_number`, `create_date`, `modify_date`, `status`, `payment_status`) VALUES
(2, 2, 6, 1, '0', 5.50, NULL, '2025-06-15 12:11:15', NULL, '1', '2'),
(3, 3, 1, 1, '0', 4.00, NULL, '2025-06-15 12:15:14', NULL, '1', '2'),
(4, 4, 6, 2, '0', 16.00, NULL, '2025-06-15 12:18:58', NULL, '1', '2'),
(5, 5, 1, 1, '0', 9.45, NULL, '2025-06-15 14:12:33', NULL, '1', '2'),
(6, 10, 0, 1, '0', 28.00, NULL, '2025-06-16 04:06:59', NULL, '1', '2'),
(7, 11, 0, 1, '0', 19.95, NULL, '2025-06-16 04:17:59', NULL, '1', '2'),
(8, 12, 0, 1, '0', 61.00, NULL, '2025-06-16 04:47:19', NULL, '1', '2'),
(9, 13, 6, 2, '0', 5.25, NULL, '2025-06-16 05:01:16', NULL, '1', '2'),
(10, 14, 0, 1, '0', 4.00, NULL, '2025-06-16 05:04:12', NULL, '1', '2'),
(11, 15, 0, 1, '0', 9.45, NULL, '2025-06-16 05:05:32', NULL, '1', '2'),
(12, 16, 0, 1, '0', 26.25, NULL, '2025-06-16 05:06:35', NULL, '1', '2'),
(13, 17, 1, 1, '0', 15.75, NULL, '2025-06-17 11:58:35', NULL, '1', '2'),
(14, 18, 1, 1, '0', 24.00, NULL, '2025-06-18 08:59:24', NULL, '1', '2'),
(15, 19, 1, 1, '0', 19.95, NULL, '2025-06-18 09:37:17', NULL, '1', '2'),
(16, 24, 1, 1, '0', 8.40, NULL, '2025-06-19 06:16:38', NULL, '1', '2'),
(17, 28, 6, 2, '0', 9.45, NULL, '2025-06-19 06:32:48', NULL, '1', '2'),
(18, 29, 6, 2, '0', 28.35, NULL, '2025-06-19 06:35:11', NULL, '1', '2'),
(19, 30, 6, 2, '0', 11.55, NULL, '2025-06-19 06:37:47', NULL, '1', '2'),
(20, 31, 6, 2, '0', 10.50, NULL, '2025-06-19 06:46:28', NULL, '1', '2'),
(21, 32, 6, 2, '0', 8.93, NULL, '2025-06-19 06:49:02', NULL, '1', '2'),
(22, 33, 6, 2, '0', 6.30, NULL, '2025-06-19 06:50:21', NULL, '1', '2'),
(23, 34, 6, 2, '0', 3.68, NULL, '2025-06-19 06:51:27', NULL, '1', '2'),
(24, 35, 6, 2, '0', 4.20, NULL, '2025-06-19 06:52:44', NULL, '1', '2'),
(25, 36, 1, 1, '0', 4.20, NULL, '2025-06-19 06:59:17', NULL, '1', '2'),
(26, 37, 1, 1, '0', 4.20, NULL, '2025-06-21 06:14:47', NULL, '0', '2'),
(27, 39, 1, 1, '0', 13.65, NULL, '2025-06-21 10:53:37', '2025-06-21 10:53:37', '1', '2'),
(28, 40, 1, 1, '0', 12.60, NULL, '2025-06-22 07:11:52', '2025-06-22 07:11:52', '1', '2'),
(29, 41, 1, 1, '0', 15.75, NULL, '2025-06-22 11:46:06', '2025-06-22 11:46:06', '1', '2'),
(30, 42, 0, 1, '0', 17.85, NULL, '2025-06-22 12:07:26', '2025-06-22 12:07:26', '1', '2'),
(31, 43, 7, 2, '0', 43.58, NULL, '2025-06-22 12:14:09', '2025-06-22 12:14:09', '1', '2'),
(32, 44, 6, 2, '0', 6.83, NULL, '2025-06-22 12:33:36', '2025-06-22 12:33:36', '1', '2'),
(33, 45, 7, 2, '0', 8.93, NULL, '2025-06-22 12:34:55', '2025-06-22 12:34:55', '1', '2'),
(34, 46, 1, 1, '0', 1.58, NULL, '2025-06-22 12:36:07', '2025-06-22 12:36:07', '1', '2'),
(35, 47, 0, 1, '0', 6.30, NULL, '2025-06-22 18:15:17', '2025-06-22 18:15:17', '1', '2'),
(36, 50, 2, 1, '0', 9.45, NULL, '2025-06-22 19:04:32', '2025-06-22 19:04:32', '1', '2'),
(37, 0, 1, 1, '1', 100.00, '20250623001', '2025-06-23 09:11:40', '2025-06-23 09:11:40', '1', '0'),
(38, 0, 1, 1, '1', 50.00, '20250623002', '2025-06-23 09:13:45', '2025-06-23 09:13:45', '1', '0'),
(39, 0, 1, 1, '1', 100.00, '20250623003', '2025-06-23 11:08:23', '2025-06-23 11:08:23', '1', '0'),
(40, 0, 1, 1, '1', 50.00, '20250623004', '2025-06-23 11:41:22', '2025-06-23 11:41:22', '1', '0'),
(41, 0, 1, 1, '1', 10.00, '20250624001', '2025-06-24 11:20:28', '2025-06-24 11:20:28', '1', '0'),
(42, 0, 1, 1, '1', 10.00, '20250624002', '2025-06-24 11:22:35', '2025-06-24 11:22:35', '1', '1'),
(43, 0, 1, 1, '1', 2.00, '20250624003', '2025-06-24 11:36:44', '2025-06-24 11:39:22', '1', '1'),
(44, 0, 6, 2, '1', 100.00, '20250624004', '2025-06-24 15:49:29', '2025-06-24 15:49:29', '1', '0'),
(45, 51, 6, 2, '0', 6.30, NULL, '2025-06-24 15:53:23', '2025-06-24 15:53:23', '1', '2'),
(46, 0, 1, 1, '1', 20.00, '20250625001', '2025-06-25 13:07:36', '2025-06-25 13:07:36', '1', '0'),
(47, 0, 71, 2, '1', 20.00, '20250625002', '2025-06-25 13:22:08', '2025-06-25 13:25:42', '1', '1'),
(48, 0, 3, 1, '1', 20.00, '20250625003', '2025-06-25 13:39:40', '2025-06-25 13:42:23', '1', '1'),
(49, 52, 71, 2, '0', 14.70, NULL, '2025-06-25 13:43:18', '2025-06-25 13:43:18', '1', '2'),
(50, 0, 3, 1, '1', 20.00, '20250625004', '2025-06-25 13:45:47', '2025-06-25 13:48:41', '1', '1'),
(51, 0, 1, 1, '1', 60.00, '20250630001', '2025-06-30 16:33:36', '2025-06-30 16:33:36', '1', '0'),
(52, 0, 1, 1, '1', 100.00, '20250716001', '2025-07-16 11:19:11', '2025-07-16 11:19:11', '1', '0'),
(53, 53, 1, 1, '0', 5.50, NULL, '2025-07-16 11:20:31', '2025-07-16 11:20:31', '1', '2'),
(54, 54, 0, 1, '0', 19.00, NULL, '2025-07-23 09:02:52', '2025-07-23 09:02:52', '1', '2'),
(55, 0, 1, 1, '1', 100.00, '20250808001', '2025-08-08 17:01:15', '2025-08-08 17:01:15', '1', '0'),
(56, 0, 1, 1, '1', 1000.00, '20250809001', '2025-08-09 17:24:47', '2025-08-09 17:24:47', '1', '0'),
(57, 0, 1, 1, '1', 20.00, '20250810001', '2025-08-10 20:23:45', '2025-08-10 20:23:45', '1', '0'),
(58, 0, 1, 1, '1', 100.00, '20250811001', '2025-08-11 14:11:21', '2025-08-11 14:11:21', '1', '0'),
(59, 55, 1, 1, '0', 1.00, NULL, '2025-08-11 14:11:57', '2025-08-11 14:11:57', '1', '2'),
(60, 56, 2, 1, '0', 2.00, NULL, '2025-08-28 18:25:03', '2025-08-28 18:25:03', '1', '2'),
(61, 57, 2, 1, '0', 2.00, NULL, '2025-08-28 18:25:27', '2025-08-28 18:25:27', '1', '2'),
(62, 58, 2, 1, '0', 5.00, NULL, '2025-08-28 18:26:27', '2025-08-28 18:26:27', '1', '2'),
(63, 59, 1, 1, '0', 1.00, NULL, '2025-08-28 18:35:49', '2025-08-28 18:35:49', '1', '2'),
(64, 60, 1, 1, '0', 1.00, NULL, '2025-08-30 09:34:04', '2025-08-30 09:34:04', '1', '2'),
(65, 61, 1, 1, '0', 1.50, NULL, '2025-08-30 09:34:25', '2025-08-30 09:34:25', '1', '2'),
(66, 0, 1, 1, '1', 20.00, '20250830001', '2025-08-30 09:35:01', '2025-08-30 09:35:01', '1', '0'),
(67, 0, 1, 1, '1', 100.00, '20250902001', '2025-09-02 01:35:13', '2025-09-02 01:35:13', '1', '0'),
(68, 0, 1, 1, '1', 100.00, '20250902002', '2025-09-02 01:41:36', '2025-09-02 01:41:36', '1', '0'),
(69, 0, 1, 1, '1', 100.00, '20250902003', '2025-09-02 01:57:57', '2025-09-02 01:58:54', '1', '1'),
(70, 0, 1, 1, '1', 100.00, '20250902004', '2025-09-02 02:04:03', '2025-09-02 02:04:58', '1', '1'),
(71, 250902005, 1, 1, '1', 100.00, '20250902005', '2025-09-02 02:14:36', '2025-09-02 02:15:01', '1', '1'),
(72, 62, 1, 1, '0', 50.00, NULL, '2025-09-02 02:31:17', '2025-09-02 02:31:17', '1', '1'),
(73, 63, 1, 1, '0', 5.25, NULL, '2025-09-02 14:08:11', '2025-09-02 14:08:11', '1', '1'),
(74, 64, 1, 1, '0', 2.10, NULL, '2025-09-02 14:14:18', '2025-09-02 14:14:18', '1', '1'),
(75, 250902006, 1, 1, '1', 100.00, '20250902006', '2025-09-02 14:22:44', '2025-09-02 14:22:44', '1', '0'),
(76, 250902007, 1, 1, '1', 1.00, '20250902007', '2025-09-02 14:28:05', '2025-09-02 14:28:05', '1', '0'),
(77, 250902008, 1, 1, '1', 12.00, '20250902008', '2025-09-02 18:30:22', '2025-09-02 18:30:22', '1', '0'),
(78, 250902009, 1, 1, '1', 100.00, '20250902009', '2025-09-02 18:35:31', '2025-09-02 18:35:31', '1', '0'),
(79, 250902010, 1, 1, '1', 100.00, '20250902010', '2025-09-02 19:02:52', '2025-09-02 19:02:52', '1', '0'),
(80, 250902011, 1, 1, '1', 10.00, '20250902011', '2025-09-02 19:10:07', '2025-09-02 19:10:07', '1', '0'),
(81, 65, 1, 1, '0', 5.25, NULL, '2025-09-02 22:24:06', '2025-09-02 22:24:06', '1', '1'),
(82, 250903001, 1, 1, '1', 200.00, '20250903001', '2025-09-03 00:01:27', '2025-09-03 00:01:27', '1', '0'),
(83, 66, 1, 1, '0', 2.10, NULL, '2025-09-03 00:01:41', '2025-09-03 00:01:41', '1', '1'),
(84, 67, 1, 1, '0', 5.25, NULL, '2025-09-03 00:02:12', '2025-09-03 00:02:12', '1', '1'),
(85, 68, 1, 1, '0', 12.60, NULL, '2025-09-03 00:09:18', '2025-09-03 00:09:18', '1', '1'),
(86, 69, 1, 1, '0', 12.60, NULL, '2025-09-03 00:10:32', '2025-09-03 00:10:32', '1', '1'),
(87, 70, 1, 1, '0', 15.75, NULL, '2025-09-03 00:11:45', '2025-09-03 00:11:45', '1', '1'),
(88, 250903002, 1, 1, '1', 25.00, '20250903002', '2025-09-03 12:51:22', '2025-09-03 12:51:22', '1', '0'),
(89, 71, 1, 1, '0', 5.25, NULL, '2025-09-03 13:52:22', '2025-09-03 13:52:22', '1', '1'),
(90, 72, 1, 1, '0', 5.25, NULL, '2025-09-03 13:53:02', '2025-09-03 13:53:02', '1', '1'),
(91, 73, 1, 1, '0', 5.25, NULL, '2025-09-03 14:01:05', '2025-09-03 14:01:05', '1', '1'),
(92, 74, 1, 1, '0', 2.10, NULL, '2025-09-03 14:01:19', '2025-09-03 14:01:19', '1', '1'),
(93, 75, 1, 1, '0', 2.10, NULL, '2025-09-03 14:30:02', '2025-09-03 14:30:02', '1', '1'),
(94, 76, 1, 1, '0', 5.25, NULL, '2025-09-03 14:30:24', '2025-09-03 14:30:24', '1', '1'),
(95, 77, 1, 1, '0', 5.25, NULL, '2025-09-03 14:32:24', '2025-09-03 14:32:24', '1', '1'),
(96, 78, 1, 1, '0', 2.10, NULL, '2025-09-03 15:21:56', '2025-09-03 15:21:56', '1', '1'),
(97, 79, 1, 1, '0', 10.50, NULL, '2025-09-03 15:22:32', '2025-09-03 15:22:32', '1', '1'),
(98, 250903003, 2, 1, '1', 5.00, '20250903003', '2025-09-03 18:00:09', '2025-09-03 18:03:56', '1', '1'),
(99, 80, 2, 1, '0', 2.10, NULL, '2025-09-03 19:04:05', '2025-09-03 19:04:05', '1', '1'),
(100, 81, 2, 1, '0', 5.25, NULL, '2025-09-03 19:06:34', '2025-09-03 19:06:34', '1', '1'),
(101, 82, 6, 2, '0', 5.25, NULL, '2025-09-03 19:08:01', '2025-09-03 19:08:01', '1', '1'),
(102, 83, 6, 2, '0', 5.25, NULL, '2025-09-03 19:15:33', '2025-09-03 19:15:33', '1', '1'),
(103, 84, 1, 1, '0', 5.25, NULL, '2025-09-03 19:26:24', '2025-09-03 19:26:24', '1', '1'),
(104, 85, 1, 1, '0', 10.50, NULL, '2025-09-03 19:26:49', '2025-09-03 19:26:49', '1', '1'),
(105, 86, 2, 1, '0', 10.50, NULL, '2025-09-03 19:33:30', '2025-09-03 19:33:30', '1', '1'),
(106, 87, 2, 1, '0', 12.60, NULL, '2025-09-03 20:53:28', '2025-09-03 20:53:28', '1', '1'),
(107, 88, 2, 1, '0', 4.20, NULL, '2025-09-03 20:55:05', '2025-09-03 20:55:05', '1', '1'),
(108, 250903004, 2, 1, '1', 50.00, '20250903004', '2025-09-03 20:57:38', '2025-09-03 20:57:38', '1', '0'),
(109, 89, 6, 2, '0', 2.10, NULL, '2025-09-04 14:45:57', '2025-09-04 14:45:57', '1', '1'),
(110, 90, 1, 1, '0', 10.50, NULL, '2025-10-01 14:40:21', '2025-10-01 14:40:21', '1', '1'),
(111, 91, 1, 1, '0', 4.20, NULL, '2025-10-01 21:09:50', '2025-10-01 21:09:50', '1', '1'),
(112, 92, 1, 1, '0', 2.10, NULL, '2025-10-01 21:10:22', '2025-10-01 21:10:22', '1', '1'),
(113, 251001001, 1, 1, '1', 25.00, '20251001001', '2025-10-01 21:10:54', '2025-10-01 21:10:54', '1', '0'),
(114, 251014001, 1, 1, '1', 200.00, '20251014001', '2025-10-14 21:16:46', '2025-10-14 21:16:46', '1', '0');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`categories_id`);

--
-- Indexes for table `log_stock`
--
ALTER TABLE `log_stock`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `manage_website`
--
ALTER TABLE `manage_website`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `meal_plans`
--
ALTER TABLE `meal_plans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `months`
--
ALTER TABLE `months`
  ADD PRIMARY KEY (`month_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`);

--
-- Indexes for table `order_item`
--
ALTER TABLE `order_item`
  ADD PRIMARY KEY (`order_item_id`);

--
-- Indexes for table `pos_category`
--
ALTER TABLE `pos_category`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `pos_configuration`
--
ALTER TABLE `pos_configuration`
  ADD PRIMARY KEY (`config_id`);

--
-- Indexes for table `pos_order`
--
ALTER TABLE `pos_order`
  ADD PRIMARY KEY (`order_id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD KEY `order_created_by` (`order_created_by`);

--
-- Indexes for table `pos_order_item`
--
ALTER TABLE `pos_order_item`
  ADD PRIMARY KEY (`order_item_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `pos_product`
--
ALTER TABLE `pos_product`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `pos_user`
--
ALTER TABLE `pos_user`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `user_email` (`user_email`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `tbl_client`
--
ALTER TABLE `tbl_client`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_email_config`
--
ALTER TABLE `tbl_email_config`
  ADD PRIMARY KEY (`e_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `wallet`
--
ALTER TABLE `wallet`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wallet_history`
--
ALTER TABLE `wallet_history`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `categories_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `log_stock`
--
ALTER TABLE `log_stock`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `manage_website`
--
ALTER TABLE `manage_website`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `meal_plans`
--
ALTER TABLE `meal_plans`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `months`
--
ALTER TABLE `months`
  MODIFY `month_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `order_item`
--
ALTER TABLE `order_item`
  MODIFY `order_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `pos_category`
--
ALTER TABLE `pos_category`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pos_configuration`
--
ALTER TABLE `pos_configuration`
  MODIFY `config_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pos_order`
--
ALTER TABLE `pos_order`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=93;

--
-- AUTO_INCREMENT for table `pos_order_item`
--
ALTER TABLE `pos_order_item`
  MODIFY `order_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=162;

--
-- AUTO_INCREMENT for table `pos_product`
--
ALTER TABLE `pos_product`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `pos_user`
--
ALTER TABLE `pos_user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `tbl_client`
--
ALTER TABLE `tbl_client`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=241;

--
-- AUTO_INCREMENT for table `tbl_email_config`
--
ALTER TABLE `tbl_email_config`
  MODIFY `e_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `wallet`
--
ALTER TABLE `wallet`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `wallet_history`
--
ALTER TABLE `wallet_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=115;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `pos_order_item`
--
ALTER TABLE `pos_order_item`
  ADD CONSTRAINT `pos_order_item_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `pos_order` (`order_id`);

--
-- Constraints for table `pos_product`
--
ALTER TABLE `pos_product`
  ADD CONSTRAINT `pos_product_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `pos_category` (`category_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
