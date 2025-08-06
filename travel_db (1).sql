-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 06, 2025 at 05:38 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `travel_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `travel_expenses`
--

CREATE TABLE `travel_expenses` (
  `id` int(11) NOT NULL,
  `category` varchar(50) NOT NULL,
  `amount` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `travel_expenses`
--

INSERT INTO `travel_expenses` (`id`, `category`, `amount`) VALUES
(2, 'Hotels', 12340.00),
(4, 'Meals', 2548.00),
(5, 'Transport', 1440.00),
(9, 'Flights', 1729.00),
(12, 'Others', 1344.00);

-- --------------------------------------------------------

--
-- Table structure for table `travel_stats`
--

CREATE TABLE `travel_stats` (
  `id` int(11) NOT NULL,
  `total_trips` int(11) DEFAULT NULL,
  `business_days` int(11) DEFAULT NULL,
  `employees_traveled` int(11) DEFAULT NULL,
  `avg_cost` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `travel_stats`
--

INSERT INTO `travel_stats` (`id`, `total_trips`, `business_days`, `employees_traveled`, `avg_cost`) VALUES
(1, 8, 69, 20, 500.00),
(5, 9, 69, 21, 111.90),
(6, 10, 69, 23, 106.52),
(7, 11, 70, 25, 110.00),
(8, 12, 75, 30, 111.67),
(9, 13, 80, 35, 97.14),
(10, 14, 81, 37, 86.49),
(11, 15, 82, 38, 86.84),
(12, 20, 90, 60, 78.33),
(13, 25, 98, 82, 62.20),
(14, 26, 99, 83, 62.65),
(15, 27, 100, 84, 61.90),
(16, 28, 101, 86, 60.48),
(17, 28, 101, 86, 60.48),
(18, 30, 201, 186, 29.04),
(19, 30, 201, 186, 29.04),
(20, 30, 202, 187, 28.88),
(21, 30, 203, 188, 28.73),
(22, 30, 205, 190, 28.43),
(23, 30, 207, 192, 28.13),
(24, 0, NULL, NULL, 0.00),
(25, 0, NULL, NULL, 0.00),
(26, 5, 1, 1, 5407.00),
(27, 0, 1, 1, 5422.00),
(28, 1, 1, 2, 0.50),
(29, 2, 1, 3, 0.33),
(30, 3, 1, 4, 0.25),
(31, 4, 1, 5, 0.20),
(32, 5, 1, 6, 0.17),
(33, 6, 1, 7, 0.14),
(34, 7, 1, 8, 0.63),
(35, 8, 1, 9, 0.00),
(36, 9, 1, 10, 0.00),
(37, 10, 1, 11, 0.00),
(38, 11, 1, 12, 489.83),
(39, 12, 1, 13, 482.92),
(40, 13, 1, 35, 505.09),
(41, 14, 1, 158, 122.79);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `travel_expenses`
--
ALTER TABLE `travel_expenses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `travel_stats`
--
ALTER TABLE `travel_stats`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `travel_expenses`
--
ALTER TABLE `travel_expenses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `travel_stats`
--
ALTER TABLE `travel_stats`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
