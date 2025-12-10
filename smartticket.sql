-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 10, 2025 at 02:21 AM
-- Server version: 10.4.6-MariaDB
-- PHP Version: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `smartticket`
--

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `nama_pelanggan` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `ticket_type_id` int(11) NOT NULL,
  `jumlah_tiket` int(11) NOT NULL,
  `total_harga` int(11) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `nama_pelanggan`, `email`, `ticket_type_id`, `jumlah_tiket`, `total_harga`, `created_at`) VALUES
(1, 'test', 'test@test.com', 3, 1, 50000, '2025-11-26 10:05:57'),
(2, 'darma', 'bunbuncis664@gmail.com', 2, 1, 75000, '2025-11-26 10:11:35'),
(3, 'keisya ayu', 'cicicici@gmail.com', 1, 1, 150000, '2025-11-26 11:17:09'),
(4, 'nisa', 'khairunnisa@gmai.com', 2, 2, 150000, '2025-11-26 13:35:04'),
(5, 'GANIS KUNTI', 'ganiskunti15@gmail.com', 2, 1, 75000, '2025-11-26 20:42:35'),
(6, 'censkuy', 'nadhifasabilas@gmail.con', 3, 1, 50000, '2025-11-26 20:47:14'),
(7, 'gilang', 'gilang12345@gmail.com', 1, 2, 300000, '2025-11-27 07:35:06'),
(8, 'frendika', 'frendikaarya@gmail.com', 2, 1, 75000, '2025-11-27 08:04:58'),
(9, 'keisya', 'keisyaayu234@gmail.com', 1, 1, 150000, '2025-11-27 08:37:36'),
(10, 'GANIS KUNTI', 'ganiskunti15@gmail.com', 1, 2, 300000, '2025-11-28 13:54:11');

-- --------------------------------------------------------

--
-- Table structure for table `tickets`
--

CREATE TABLE `tickets` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `qr_code_token` varchar(80) NOT NULL,
  `status` varchar(10) NOT NULL DEFAULT 'VALID',
  `used_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tickets`
--

INSERT INTO `tickets` (`id`, `order_id`, `qr_code_token`, `status`, `used_at`, `created_at`) VALUES
(1, 1, 'TK-1-A03E01-1', 'USED', NULL, '2025-11-26 10:12:56'),
(2, 2, 'TK-2-BD5C1E-1', 'USED', NULL, '2025-11-26 10:13:14'),
(3, 3, 'TK-3-DCD07C-1', 'VALID', NULL, '2025-11-26 11:17:09'),
(4, 4, 'TK-4-1F33FE-1', 'VALID', NULL, '2025-11-26 13:35:04'),
(5, 4, 'TK-4-F79E39-2', 'VALID', NULL, '2025-11-26 13:35:04'),
(6, 5, 'TK-5-325969-1', 'VALID', NULL, '2025-11-26 20:42:35'),
(7, 6, 'TK-6-3BAC1A-1', 'VALID', NULL, '2025-11-26 20:47:14'),
(8, 7, 'TK-7-E26B57-1', 'VALID', NULL, '2025-11-27 07:35:06'),
(9, 7, 'TK-7-5ACE76-2', 'VALID', NULL, '2025-11-27 07:35:06'),
(10, 8, 'TK-8-AB2BDF-1', 'VALID', NULL, '2025-11-27 08:04:58'),
(11, 9, 'TK-9-C3F7F9-1', 'VALID', NULL, '2025-11-27 08:37:36'),
(12, 10, 'TK-10-AB6059-1', 'VALID', NULL, '2025-11-28 13:54:11'),
(13, 10, 'TK-10-D09813-2', 'VALID', NULL, '2025-11-28 13:54:11');

-- --------------------------------------------------------

--
-- Table structure for table `ticket_types`
--

CREATE TABLE `ticket_types` (
  `id` int(11) NOT NULL,
  `nama_tiket` varchar(100) NOT NULL,
  `harga` int(11) NOT NULL,
  `deskripsi` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `ticket_types`
--

INSERT INTO `ticket_types` (`id`, `nama_tiket`, `harga`, `deskripsi`) VALUES
(1, 'VIP', 150000, 'Akses area utama dekat panggung + kursi khusus.'),
(2, 'Reguler', 75000, 'Akses area festival berdiri.'),
(3, 'Student', 50000, 'Harga khusus pelajar/mahasiswa, wajib tunjukkan kartu identitas.');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_orders_ticket_type` (`ticket_type_id`);

--
-- Indexes for table `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_tickets_orders` (`order_id`);

--
-- Indexes for table `ticket_types`
--
ALTER TABLE `ticket_types`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `ticket_types`
--
ALTER TABLE `ticket_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_ticket_type` FOREIGN KEY (`ticket_type_id`) REFERENCES `ticket_types` (`id`);

--
-- Constraints for table `tickets`
--
ALTER TABLE `tickets`
  ADD CONSTRAINT `fk_tickets_orders` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
