-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 12, 2026 at 09:10 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `grave_locator_offline_db`
--
CREATE DATABASE IF NOT EXISTS `grave_locator_offline_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `grave_locator_offline_db`;

-- --------------------------------------------------------

--
-- Table structure for table `graves`
--

CREATE TABLE `graves` (
  `id` int(11) NOT NULL,
  `niche_id` varchar(50) NOT NULL DEFAULT 'N000',
  `name` varchar(100) NOT NULL,
  `section` varchar(50) NOT NULL DEFAULT 'Open Graves',
  `lot_number` varchar(50) NOT NULL,
  `floor` int(11) NOT NULL DEFAULT 1,
  `date_of_birth` date DEFAULT NULL,
  `date_of_death` date DEFAULT NULL,
  `x_coord` int(11) NOT NULL,
  `y_coord` int(11) NOT NULL,
  `status` enum('occupied','reserved','available') NOT NULL DEFAULT 'occupied',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `graves`
--

INSERT INTO `graves` (`id`, `niche_id`, `name`, `section`, `lot_number`, `floor`, `date_of_birth`, `date_of_death`, `x_coord`, `y_coord`, `status`, `created_at`) VALUES
(1, 'N000', 'salangad', 'Open Graves', '', 1, NULL, NULL, 200, 150, 'occupied', '2026-02-06 12:01:11'),
(2, 'N000', 'Maria Santos', 'Open Graves', 'OG-02', 1, NULL, NULL, 150, 180, 'occupied', '2026-02-06 12:01:11'),
(3, 'N000', '', 'Open Graves', '', 1, NULL, NULL, 150, 150, 'available', '2026-02-06 12:01:11'),
(8, 'N000', '', 'Open Graves', 'OG-08', 1, NULL, NULL, 150, 120, 'available', '2026-02-06 12:01:11'),
(9, 'N000', 'Carlos Mendoza', 'Open Graves', 'OG-09', 1, NULL, NULL, 150, 80, 'occupied', '2026-02-06 12:01:11'),
(10, 'N000', 'Elena Villanueva', 'Open Graves', 'OG-10', 1, NULL, NULL, 140, 215, 'occupied', '2026-02-06 12:01:11'),
(11, 'N000', 'Available Spot 1', 'Open Graves', 'AV-01', 1, NULL, NULL, 135, 250, 'available', '2026-02-06 12:01:11'),
(12, 'N000', 'Available Spot 2', 'Open Graves', 'AV-02', 1, NULL, NULL, 135, 280, 'available', '2026-02-06 12:01:11'),
(13, 'N000', 'Available Spot 3', 'Open Graves', 'AV-03', 1, NULL, NULL, 135, 320, 'available', '2026-02-06 12:01:11'),
(15, 'N000', 'qq', 'Open Graves', 'AV-05', 1, NULL, NULL, 135, 350, 'occupied', '2026-02-06 12:01:11'),
(16, 'N000', 'ggggg', 'Open Graves', 'AV-06', 1, NULL, NULL, 130, 390, 'occupied', '2026-02-06 12:01:11'),
(22, 'N000', 'Tomas Aquino', 'Open Graves', 'OG-11', 1, NULL, NULL, 130, 425, 'occupied', '2026-02-06 12:01:11'),
(23, 'N000', 'Lourdes Cruz', 'Open Graves', 'OG-12', 1, NULL, NULL, 125, 460, 'occupied', '2026-02-06 12:01:11'),
(24, 'N000', 'Ramon Valdez', 'Open Graves', 'OG-13', 1, NULL, NULL, 160, 490, 'occupied', '2026-02-06 12:01:11'),
(25, 'N000', 'Sofia Gomez', 'Open Graves', 'OG-14', 1, NULL, NULL, 175, 520, 'occupied', '2026-02-06 12:01:11'),
(26, 'N000', 'Victor Santos', 'Open Graves', 'OG-15', 1, NULL, NULL, 130, 530, 'occupied', '2026-02-06 12:01:11'),
(35, 'N000', '', 'Open Graves', '', 3, '0000-00-00', '0000-00-00', 130, 560, 'available', '2026-02-07 13:28:28'),
(36, 'N000', '', 'Open Graves', 'OG-44', 3, '0000-00-00', '0000-00-00', 130, 590, 'available', '2026-02-07 13:28:43'),
(37, 'N000', '', 'Open Graves', '', 1, '0000-00-00', '2011-11-01', 130, 620, 'available', '2026-02-07 13:32:11'),
(38, 'N000', 'robe kyle', 'Open Graves', '', 3, '0000-00-00', '0000-00-00', 130, 650, 'occupied', '2026-02-07 13:56:28'),
(39, 'N000', 'TT', 'Open Graves', 'OG-63', 2, '0000-00-00', '0000-00-00', 130, 680, 'occupied', '2026-02-07 14:12:02'),
(40, 'N000', '', 'Open Graves', 'OG-71', 1, '0000-00-00', '0000-00-00', 130, 710, 'available', '2026-02-09 13:28:54'),
(41, 'N000', '22', 'Open Graves', 'OG-33', 1, '0000-00-00', '0000-00-00', 130, 740, 'occupied', '2026-02-09 13:29:41'),
(42, 'N000', '', 'Open Graves', 'N001', 1, NULL, NULL, 130, 770, 'available', '2026-02-09 14:04:56'),
(43, 'N000', 'DDAWDW', 'Open Graves', 'N002', 1, NULL, NULL, 130, 800, 'occupied', '2026-02-09 14:04:56'),
(44, 'N000', '', 'Open Graves', 'N003', 1, NULL, NULL, 520, 220, 'occupied', '2026-02-09 14:04:56'),
(45, 'N000', '', 'Open Graves', 'N004', 1, NULL, NULL, 620, 220, 'available', '2026-02-09 14:04:56'),
(46, 'N000', '', 'Open Graves', 'N005', 1, NULL, NULL, 320, 320, 'available', '2026-02-09 14:04:56'),
(47, 'N000', '', 'Open Graves', 'N006', 1, NULL, NULL, 420, 320, 'occupied', '2026-02-09 14:04:56');

-- --------------------------------------------------------

--
-- Table structure for table `grave_floors`
--

CREATE TABLE `grave_floors` (
  `id` int(11) NOT NULL,
  `grave_id` int(11) NOT NULL,
  `floor` enum('upper','middle','lower') NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `date_of_death` date DEFAULT NULL,
  `status` enum('available','reserved','occupied') DEFAULT 'available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `grave_floors`
--

INSERT INTO `grave_floors` (`id`, `grave_id`, `floor`, `name`, `date_of_birth`, `date_of_death`, `status`) VALUES
(1, 37, 'upper', 'gg', NULL, NULL, 'occupied'),
(2, 35, 'upper', 'tt', NULL, NULL, 'reserved'),
(3, 38, 'upper', NULL, NULL, NULL, 'reserved'),
(6, 39, 'upper', 'ttt', NULL, NULL, 'occupied'),
(7, 2, 'middle', 'tttt', NULL, NULL, 'occupied'),
(9, 3, 'upper', 'gg', NULL, '0000-00-00', 'occupied'),
(12, 35, 'middle', NULL, NULL, NULL, 'reserved');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `graves`
--
ALTER TABLE `graves`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `grave_floors`
--
ALTER TABLE `grave_floors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_floor` (`grave_id`,`floor`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `graves`
--
ALTER TABLE `graves`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `grave_floors`
--
ALTER TABLE `grave_floors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `grave_floors`
--
ALTER TABLE `grave_floors`
  ADD CONSTRAINT `grave_floors_ibfk_1` FOREIGN KEY (`grave_id`) REFERENCES `graves` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
