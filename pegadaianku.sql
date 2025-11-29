-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 25, 2025 at 01:23 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pegadaianku`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(150) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `password`, `name`, `created_at`) VALUES
(1, 'admin', '$2y$10$3s8R1l7zq4qFhGq5S1.H..7UQmZy6c0kXy7hCwXU1K6z6Pj5tGqzK', 'Super Admin', '2025-11-17 07:45:26'),
(2, 'andin', '$2y$10$iJzNKE9ubOYxn991dZSnEe3c7rr1F5AJ7lmm6Nw.8RWzCQUniuvVu', 'din', '2025-11-17 08:55:34'),
(3, 'adminsatu', '$2y$10$5ykqepAjye9N1AoS.Ci3ReGUmNmpY35/cG9Uy/7t6..A4ifmdJ1sG', 'admin satu', '2025-11-20 12:52:18');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int NOT NULL,
  `name` varchar(150) NOT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `address` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `name`, `phone`, `email`, `address`, `created_at`) VALUES
(1, 'Budi Andi', '08123456789', 'budi@example.com', 'Jl. Contoh No.1', '2025-11-17 07:45:26'),
(2, 'nasabah 1', '081122334455', 'nasabah1@gmail.com', 'nasabah 1', '2025-11-23 12:57:44'),
(3, 'nasabah 2', '081122334455', 'nasabah2@gmail.com', 'asa', '2025-11-23 12:58:33'),
(7, 'nasabah 3', '081122334455', 'nasabah3@gmail.com', 'asa', '2025-11-23 14:34:21'),
(9, 'nasabah 5', '081122334455', 'nasabah5@gmail.com', 'alamat', '2025-11-23 15:57:18'),
(10, 'nasabah 6', '081122334455', 'nasabah6@gmail.com', 'nasabah 1', '2025-11-23 16:01:18'),
(13, 'nasabah 7', '081122334455', 'nasabah7@gmail.com', 'nasabah 1', '2025-11-24 15:59:02');

-- --------------------------------------------------------

--
-- Table structure for table `deposito`
--

CREATE TABLE `deposito` (
  `id` int NOT NULL,
  `customer_id` int NOT NULL,
  `admin_id` int DEFAULT NULL,
  `amount` decimal(12,2) NOT NULL,
  `tenor_months` int NOT NULL,
  `interest_rate` decimal(5,2) DEFAULT '0.00',
  `start_date` date DEFAULT NULL,
  `maturity_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `deposito`
--

INSERT INTO `deposito` (`id`, `customer_id`, `admin_id`, `amount`, `tenor_months`, `interest_rate`, `start_date`, `maturity_date`, `created_at`) VALUES
(2, 1, 3, 1000.00, 5, 10.00, '2025-11-12', '2026-04-12', '2025-11-20 13:06:43'),
(6, 2, 3, 23210.00, 5, 10.00, '2025-11-12', '2026-04-12', '2025-11-23 13:46:42'),
(7, 2, 3, 56787.00, 3, 6.00, '2025-11-28', '2026-02-28', '2025-11-23 14:22:23');

-- --------------------------------------------------------

--
-- Table structure for table `emas_transactions`
--

CREATE TABLE `emas_transactions` (
  `id` int NOT NULL,
  `customer_id` int NOT NULL,
  `admin_id` int DEFAULT NULL,
  `type` enum('beli','cicil','simpan','arisan') NOT NULL,
  `grams` decimal(8,2) DEFAULT NULL,
  `price_per_gram` decimal(12,2) DEFAULT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `emas_transactions`
--

INSERT INTO `emas_transactions` (`id`, `customer_id`, `admin_id`, `type`, `grams`, `price_per_gram`, `description`, `created_at`) VALUES
(1, 1, 3, 'beli', 3.00, 20000.00, 'takda', '2025-11-20 13:28:51'),
(2, 2, 3, 'beli', 2.00, 1000000.00, 'takda', '2025-11-23 13:08:32'),
(4, 2, 3, 'beli', 1.00, 34356.00, 'fdfsg', '2025-11-23 13:46:34'),
(5, 2, 3, 'beli', 6.00, 46878787.00, 'tfvhvh', '2025-11-23 14:16:57'),
(8, 2, 3, 'beli', 3.00, 22222.00, 'dd', '2025-11-24 16:56:02');

-- --------------------------------------------------------

--
-- Table structure for table `gadai_items`
--

CREATE TABLE `gadai_items` (
  `id` int NOT NULL,
  `customer_id` int NOT NULL,
  `admin_id` int DEFAULT NULL,
  `category` enum('barang','emas','properti','lainnya') NOT NULL,
  `item_name` varchar(255) NOT NULL,
  `description` text,
  `estimated_value` decimal(12,2) DEFAULT '0.00',
  `photo` varchar(255) DEFAULT NULL,
  `pawn_date` date DEFAULT NULL,
  `status` enum('active','redeemed','defaulted') DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `gadai_items`
--

INSERT INTO `gadai_items` (`id`, `customer_id`, `admin_id`, `category`, `item_name`, `description`, `estimated_value`, `photo`, `pawn_date`, `status`, `created_at`) VALUES
(1, 1, 3, 'barang', 'test1', 'desgdfdf', 2000.00, '1764000312781.jpg', '2025-11-20', 'redeemed', '2025-11-20 13:21:17'),
(2, 1, 3, 'barang', 'test123', 'dsdsds', 2000.00, '1763905411400.jpg', '2025-11-20', 'active', '2025-11-23 13:43:31'),
(8, 3, 3, 'barang', 'test1', 'jijjijj', 8656456.00, '1763906735556.jpeg', '2025-11-26', 'active', '2025-11-23 14:05:35'),
(9, 3, 3, 'barang', 'test1', 'ythghcvc', 8656456.00, '1763907474973.jpeg', '2025-11-26', 'active', '2025-11-23 14:17:54'),
(16, 2, 3, 'barang', 'test1', 'fddfd', 8656456.00, '1764004428532.jpg', '2025-11-26', 'active', '2025-11-24 17:06:13'),
(17, 13, 3, 'barang', 'test1', 'sas', 8656456.00, '1764004020615.jpg', '2025-11-26', 'active', '2025-11-24 17:07:00'),
(18, 1, 3, 'barang', 'test1', 'asa', 8656456.00, '1764004439981.jpeg', '2025-11-26', 'active', '2025-11-24 17:13:59');

-- --------------------------------------------------------

--
-- Table structure for table `jual_barang`
--

CREATE TABLE `jual_barang` (
  `id` int NOT NULL,
  `customer_id` int DEFAULT NULL,
  `admin_id` int DEFAULT NULL,
  `category` enum('motor','mobil','rumah','elektronik') NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text,
  `price` decimal(12,2) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `jual_barang`
--

INSERT INTO `jual_barang` (`id`, `customer_id`, `admin_id`, `category`, `title`, `description`, `price`, `photo`, `created_at`) VALUES
(8, 1, 3, 'motor', 'test2', 'saasas', 1223433334.00, '1763913354_0ba8b5fa.jpg', '2025-11-23 15:39:07'),
(9, 1, 3, 'motor', 'najsnjansj', '0ddsjkjj', 2233444.00, '1763913373_4980431c.jpeg', '2025-11-23 15:56:13'),
(10, 7, 3, 'motor', 'ghgdfhd', '0asasa', 5777575.00, '1763913402_1fc6172f.jpeg', '2025-11-23 15:56:42'),
(11, 1, 3, 'motor', 'sasa', 'gfgfggg', 2345.00, '1764002503_a5875cc2.jpg', '2025-11-24 16:41:43'),
(13, 2, 3, 'motor', 'gd', 'ff', 34.00, '1764002885_02e3ecc4.jpeg', '2025-11-24 16:48:05'),
(14, 9, 3, 'motor', 'bhhbb', 'jj', 8889.00, '1764002930_91018442.jpeg', '2025-11-24 16:48:50'),
(15, 1, 3, 'motor', 'sada', 'sasassa', 12211.00, '1764003332_3c9edde0.jpg', '2025-11-24 16:55:32');

-- --------------------------------------------------------

--
-- Table structure for table `pinjaman`
--

CREATE TABLE `pinjaman` (
  `id` int NOT NULL,
  `customer_id` int NOT NULL,
  `admin_id` int DEFAULT NULL,
  `type` enum('kur','biasa','kpr','lainnya') NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `tenor_months` int NOT NULL,
  `interest_rate` decimal(5,2) DEFAULT '0.00',
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pinjaman`
--

INSERT INTO `pinjaman` (`id`, `customer_id`, `admin_id`, `type`, `amount`, `tenor_months`, `interest_rate`, `description`, `created_at`) VALUES
(3, 1, 3, 'kur', 3000.00, 10000, 5.00, 'takda', '2025-11-21 16:09:54'),
(4, 2, 3, 'kur', 3000.00, 10000, 5.00, 'takda', '2025-11-23 13:07:44'),
(8, 3, 3, 'kur', 3000.00, 10000, 5.00, 'dss', '2025-11-24 16:11:38'),
(9, 2, 3, 'kur', 3000.00, 10000, 5.00, 'a', '2025-11-24 16:12:03'),
(10, 2, 3, 'kur', 3000.00, 10000, 5.00, 's', '2025-11-24 16:12:38'),
(11, 1, 3, 'kur', 3000.00, 10000, 5.00, 's', '2025-11-24 16:14:08'),
(12, 10, 3, 'kur', 3000.00, 10000, 5.00, 'f', '2025-11-24 16:16:42'),
(13, 2, 3, 'kur', 3000.00, 10000, 5.00, 's', '2025-11-24 16:18:48'),
(14, 13, 3, 'kur', 3000.00, 10000, 5.00, 'f', '2025-11-24 16:21:09'),
(17, 9, 3, 'kur', 304400.00, 10000, 5.00, 'ra', '2025-11-24 16:39:12');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `deposito`
--
ALTER TABLE `deposito`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Indexes for table `emas_transactions`
--
ALTER TABLE `emas_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Indexes for table `gadai_items`
--
ALTER TABLE `gadai_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Indexes for table `jual_barang`
--
ALTER TABLE `jual_barang`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Indexes for table `pinjaman`
--
ALTER TABLE `pinjaman`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `deposito`
--
ALTER TABLE `deposito`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `emas_transactions`
--
ALTER TABLE `emas_transactions`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `gadai_items`
--
ALTER TABLE `gadai_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `jual_barang`
--
ALTER TABLE `jual_barang`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `pinjaman`
--
ALTER TABLE `pinjaman`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `deposito`
--
ALTER TABLE `deposito`
  ADD CONSTRAINT `deposito_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `deposito_ibfk_2` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `emas_transactions`
--
ALTER TABLE `emas_transactions`
  ADD CONSTRAINT `emas_transactions_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `emas_transactions_ibfk_2` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `gadai_items`
--
ALTER TABLE `gadai_items`
  ADD CONSTRAINT `gadai_items_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `gadai_items_ibfk_2` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `jual_barang`
--
ALTER TABLE `jual_barang`
  ADD CONSTRAINT `jual_barang_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `jual_barang_ibfk_2` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `pinjaman`
--
ALTER TABLE `pinjaman`
  ADD CONSTRAINT `pinjaman_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pinjaman_ibfk_2` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
