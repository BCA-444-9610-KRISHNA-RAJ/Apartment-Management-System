-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Feb 09, 2026 at 06:58 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `apartment_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`) VALUES
(1, 'admin', 'admin123');

-- --------------------------------------------------------

--
-- Table structure for table `flats`
--

CREATE TABLE `flats` (
  `id` int(11) NOT NULL,
  `flat_number` varchar(10) NOT NULL,
  `type` enum('1BHK','2BHK') NOT NULL,
  `rent_amount` decimal(10,2) NOT NULL,
  `status` enum('Available','Occupied') DEFAULT 'Available',
  `description` text DEFAULT NULL,
  `photos` text DEFAULT NULL,
  `amenities` text DEFAULT NULL,
  `kitchens` int(11) DEFAULT 0,
  `bathrooms` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `flats`
--

INSERT INTO `flats` (`id`, `flat_number`, `type`, `rent_amount`, `status`, `description`, `photos`, `amenities`, `kitchens`, `bathrooms`) VALUES
(1, 'A-101', '1BHK', 5000.00, 'Occupied', 'This is an am amazing flat newly renovated look like new , comes with kitchen and attached bathroom.', '[\"assets\\/images\\/flats\\/flat_upd_1_1770203867_0.png\",\"assets\\/images\\/flats\\/flat_upd_1_1770228273_0.png\",\"assets\\/images\\/flats\\/flat_upd_1_1770228273_1.png\",\"assets\\/images\\/flats\\/flat_upd_1_1770228273_2.png\"]', '[\"Smart Lock\",\"Reserved Parking\",\"Power Backup\",\"Gas Pipeline\"]', 1, 1),
(2, 'B-202', '2BHK', 8000.00, 'Occupied', NULL, NULL, NULL, 1, 2),
(3, 'B-101', '2BHK', 12000.00, '', '', '[]', NULL, 1, 2),
(4, 'A-103', '2BHK', 12000.00, '', '', '[]', NULL, 1, 2),
(5, 'A-104', '2BHK', 12000.00, '', '', '[]', NULL, 1, 2),
(6, 'B-103', '1BHK', 7000.00, 'Available', NULL, NULL, NULL, 1, 1),
(7, 'B-104', '1BHK', 5000.00, 'Available', NULL, NULL, NULL, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `tenant_id` int(11) NOT NULL,
  `amount_paid` decimal(10,2) NOT NULL,
  `rent_month` varchar(20) NOT NULL,
  `rent_year` int(11) NOT NULL,
  `payment_status` enum('Paid','Pending') DEFAULT 'Paid',
  `payment_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `tenant_id`, `amount_paid`, `rent_month`, `rent_year`, `payment_status`, `payment_date`) VALUES
(1, 1, 12000.00, 'January', 2026, 'Paid', '2026-01-31 16:53:23'),
(2, 2, 5000.00, 'February', 2026, 'Paid', '2026-02-04 11:32:13'),
(3, 2, 5000.00, 'January', 2026, 'Paid', '2026-02-04 18:25:28');

-- --------------------------------------------------------

--
-- Table structure for table `system_notifications`
--

CREATE TABLE `system_notifications` (
  `id` int(11) NOT NULL,
  `type` varchar(50) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_read` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tenants`
--

CREATE TABLE `tenants` (
  `id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(20) NOT NULL,
  `flat_id` int(11) DEFAULT NULL,
  `password` varchar(50) NOT NULL,
  `joining_date` date DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tenants`
--

INSERT INTO `tenants` (`id`, `full_name`, `email`, `phone`, `flat_id`, `password`, `joining_date`, `status`) VALUES
(1, 'Aditya Aman', NULL, '9876543210', NULL, '0000', '2026-01-31', 'Inactive'),
(2, 'Aditya Aman', 'simoli1159@dovinou.com', '6256448764', 1, '0000', '2026-02-04', 'Active'),
(3, 'Jay', NULL, '7776655121', 2, '0000', '2026-02-04', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `tour_bookings`
--

CREATE TABLE `tour_bookings` (
  `id` int(11) NOT NULL,
  `visitor_name` varchar(100) DEFAULT NULL,
  `visitor_phone` varchar(20) DEFAULT NULL,
  `visit_date` date DEFAULT NULL,
  `flat_interest` varchar(50) DEFAULT NULL,
  `status` enum('Pending','Completed') DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tour_bookings`
--

INSERT INTO `tour_bookings` (`id`, `visitor_name`, `visitor_phone`, `visit_date`, `flat_interest`, `status`, `created_at`) VALUES
(1, 'Krishna', '8965478562', '2026-01-31', 'A-101', 'Completed', '2026-01-31 16:57:18'),
(2, 'Aditya', '8965478562', '2026-02-12', 'General Inquiry', 'Completed', '2026-02-04 12:02:28');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `flats`
--
ALTER TABLE `flats`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `flat_number` (`flat_number`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tenant_id` (`tenant_id`);

--
-- Indexes for table `system_notifications`
--
ALTER TABLE `system_notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tenants`
--
ALTER TABLE `tenants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `phone` (`phone`),
  ADD KEY `flat_id` (`flat_id`);

--
-- Indexes for table `tour_bookings`
--
ALTER TABLE `tour_bookings`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `flats`
--
ALTER TABLE `flats`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `system_notifications`
--
ALTER TABLE `system_notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tenants`
--
ALTER TABLE `tenants`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tour_bookings`
--
ALTER TABLE `tour_bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`);

--
-- Constraints for table `tenants`
--
ALTER TABLE `tenants`
  ADD CONSTRAINT `tenants_ibfk_1` FOREIGN KEY (`flat_id`) REFERENCES `flats` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
