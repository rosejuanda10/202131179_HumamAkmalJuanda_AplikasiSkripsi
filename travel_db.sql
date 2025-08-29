-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 04, 2025 at 02:08 PM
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
-- Database: `travel_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT 1,
  `package_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `order_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `payment_proof` varchar(255) DEFAULT NULL,
  `status` varchar(30) NOT NULL,
  `admin_confirmed` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `package_id`, `quantity`, `total_price`, `order_date`, `created_at`, `payment_proof`, `status`, `admin_confirmed`) VALUES
(1, 1, 2, 2, 9000000.00, '2025-08-02 03:33:15', '2025-08-02 04:27:58', NULL, '', 0),
(2, 1, 1, 1, 5000000.00, '2025-08-02 03:33:55', '2025-08-02 04:27:58', NULL, '', 0),
(3, 1, 2, 1, 4500000.00, '2025-08-02 03:38:49', '2025-08-02 04:27:58', NULL, '', 0),
(4, 1, 1, 2, 10000000.00, '2025-08-02 03:45:00', '2025-08-02 04:27:58', NULL, '', 0),
(5, 1, 5, 2, 2400000.00, '2025-08-02 03:45:32', '2025-08-02 04:27:58', NULL, '', 0),
(6, 1, 8, 2, 4000000.00, '2025-08-02 04:22:44', '2025-08-02 04:27:58', NULL, '', 0),
(11, 1, 2, 1, 4500000.00, '2025-08-04 11:16:41', '2025-08-04 11:16:41', '689096a09c433.png', 'Pending', 1),
(12, 1, 1, 1, 5000000.00, '2025-08-04 11:52:54', '2025-08-04 11:52:54', '68909f1fa593a.jpg', 'Pending', 1),
(13, 1, 6, 3, 18000000.00, '2025-08-04 11:54:03', '2025-08-04 11:54:03', '68909f624f272.jpg', 'Pending', 1);

-- --------------------------------------------------------

--
-- Table structure for table `packages`
--

CREATE TABLE `packages` (
  `id` int(11) NOT NULL,
  `package_name` varchar(100) NOT NULL,
  `destination` varchar(100) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `duration` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT 'paket1.jpg',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('Available','Not Available') DEFAULT 'Available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `packages`
--

INSERT INTO `packages` (`id`, `package_name`, `destination`, `price`, `duration`, `description`, `image`, `created_at`, `status`) VALUES
(1, 'Paket Wisata Bali', 'Bali', 5000000.00, '4 Hari 3 Malam', 'Nikmati keindahan pantai Kuta, Ubud, dan Pura Tanah Lot dengan fasilitas hotel bintang 4 dan transportasi lengkap.', 'paket1.jpg', '2025-08-02 03:13:32', 'Available'),
(2, 'Paket Honeymoon Lombok', 'Lombok', 4500000.00, '3 Hari 2 Malam', 'Liburan romantis di Gili Trawangan dengan snorkeling, sunset dinner, dan akomodasi resort private pool.', 'paket2.jpg', '2025-08-02 03:13:32', 'Available'),
(3, 'Tour Jogja 3 Hari', 'Yogyakarta', 2500000.00, '3 Hari 2 Malam', 'Kunjungi Candi Borobudur, Malioboro, Kraton, dan Prambanan. Termasuk kuliner khas Jogja.', 'paket3.jpg', '2025-08-02 03:13:32', 'Available'),
(4, 'Paket Hemat Bromo', 'Bromo', 1800000.00, '2 Hari 1 Malam', 'Jelajahi kawah Bromo, savana Teletubbies, dan Bukit Penanjakan untuk sunrise. Termasuk jeep dan asuransi.', 'paket4.jpg', '2025-08-02 03:13:32', 'Not Available'),
(5, 'City Tour Bandung', 'Bandung', 1200000.00, '2 Hari 1 Malam', 'Belanja di factory outlet, nikmati kuliner khas, dan kunjungi Lembang & Dusun Bambu. Cocok untuk keluarga.', 'paket5.jpg', '2025-08-02 03:13:32', 'Available'),
(6, 'Paket Wisata Belitung', 'Belitung', 6000000.00, '5 Hari 4 Malam', 'Eksplor pulau-pulau cantik dengan pasir putih dan batu granit. Cocok untuk petualang dan pecinta alam.', 'paket6.jpg', '2025-08-02 03:13:32', 'Available'),
(8, 'pakeet baru', 'Pulau Seribu', 2000000.00, '2 hari 2 Malam', 'Coba coba', 'paket3.jpg', '2025-08-02 04:22:12', 'Available');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `created_at`) VALUES
(1, 'satria', 'satria@gmail.com', '$2y$10$5hqvamgE..k/P4AuOjTv/OtJQw.B2qHD9F.U6HmUyJMamwu4u7sC2', '2025-08-02 02:59:27');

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
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `package_id` (`package_id`);

--
-- Indexes for table `packages`
--
ALTER TABLE `packages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `packages`
--
ALTER TABLE `packages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
