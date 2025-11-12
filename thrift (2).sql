-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 12, 2025 at 03:13 PM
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
-- Database: `thrift`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `added_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`id`, `username`, `product_id`, `quantity`, `added_at`) VALUES
(54, 'admin', 4, 1, '2025-11-10 10:54:39'),
(70, 'lacalaca', 1, 2, '2025-11-12 11:10:16'),
(71, 'lacalaca', 2, 1, '2025-11-12 12:29:58'),
(72, 'lacalaca', 3, 1, '2025-11-12 12:30:03');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text NOT NULL,
  `date_sent` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `name`, `email`, `subject`, `message`, `date_sent`) VALUES
(2, 'Rence', 'rence@gmail.com', 'Thrift', 'SKIBIDI TOILET', '2025-11-12 15:01:03'),
(3, 'Rence', 'rence@gmail.com', 'Thrift', 'TETOOOO', '2025-11-12 15:01:18');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category` varchar(50) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `image` varchar(50) NOT NULL,
  `stock` int(11) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category`, `name`, `image`, `stock`, `price`) VALUES
(1, 'Mens', 'Mens Shirt 1', 'mens1.jpg', 15, 499.00),
(2, 'Mens', 'Mens Jacket 2', 'mens2.jpg', 30, 799.00),
(3, 'Mens', 'Mens Pants 3', 'mens3.jpg', 0, 599.00),
(4, 'Mens', 'Mens Hoodie 4', 'mens4.jpg', 0, 699.00),
(5, 'Mens', 'Mens T-Shirt 5', 'mens5.jpg', 0, 399.00),
(6, 'Mens', 'Mens Jeans 6', 'mens6.jpg', 0, 649.00),
(7, 'Womens', 'Womens Dress 1', 'womens1.jpg', 0, 599.00),
(8, 'Womens', 'Womens Top 2', 'womens2.jpg', -1, 499.00),
(9, 'Womens', 'Womens Skirt 3', 'womens3.jpg', 4, 549.00),
(10, 'Womens', 'Womens Jacket 4', 'womens4.jpg', 4, 799.00),
(11, 'Womens', 'Womens Pants 5', 'womens5.jpg', 4, 649.00),
(12, 'Womens', 'Womens Hoodie 6', 'womens6.jpg', 4, 699.00),
(13, 'Kids', 'Kids T-Shirt 1', 'kids1.jpg', 0, 299.00),
(14, 'Kids', 'Kids Shorts 2', 'kids2.jpg', 3, 259.00),
(15, 'Kids', 'Kids Hoodie 3', 'kids3.jpg', 5, 349.00),
(16, 'Kids', 'Kids Dress 4', 'kids4.jpg', 5, 399.00),
(17, 'Kids', 'Kids Jacket 5', 'kids5.jpg', 5, 449.00),
(18, 'Kids', 'Kids Pants 6', 'kids6.jpg', 5, 329.00),
(19, 'Unisex', 'Unisex Hoodie 1', 'unisex1.jpg', 4, 699.00),
(20, 'Unisex', 'Unisex T-Shirt 2', 'unisex2.jpg', 4, 499.00),
(21, 'Unisex', 'Unisex Jacket 3', 'unisex3.jpg', 4, 799.00),
(22, 'Unisex', 'Unisex Pants 4', 'unisex4.jpg', 5, 599.00),
(23, 'Unisex', 'Unisex Sweater 5', 'unisex5.jpg', 5, 649.00),
(24, 'Unisex', 'Unisex Shorts 6', 'unisex6.jpg', 5, 399.00);

-- --------------------------------------------------------

--
-- Table structure for table `purchases`
--

CREATE TABLE `purchases` (
  `id` int(11) NOT NULL,
  `receipt_code` varchar(20) NOT NULL,
  `customer_name` varchar(100) DEFAULT NULL,
  `product_name` varchar(100) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `purchase_date` datetime DEFAULT NULL,
  `payment_type` varchar(50) NOT NULL DEFAULT 'COD',
  `payment_number` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchases`
--

INSERT INTO `purchases` (`id`, `receipt_code`, `customer_name`, `product_name`, `quantity`, `price`, `total`, `purchase_date`, `payment_type`, `payment_number`) VALUES
(40, '', 'lacalaca', 'Mens Shirt 1', 1, 499.00, 499.00, '2025-11-12 19:10:27', 'COD', ''),
(41, '', 'lacalaca', 'Mens Jacket 2', 1, 799.00, 799.00, '2025-11-12 20:48:31', 'GCash', '09777912709'),
(42, '', 'lacalaca', 'Mens Pants 3', 1, 599.00, 599.00, '2025-11-12 20:53:51', 'COD', ''),
(43, '', 'rence', 'Mens Jacket 2', 1, 799.00, 799.00, '2025-11-12 21:20:24', 'COD', ''),
(44, '', 'rence', 'Mens Shirt 1', 1, 499.00, 499.00, '2025-11-12 21:20:27', 'COD', ''),
(45, '', 'rence', 'Womens Top 2', 1, 499.00, 499.00, '2025-11-12 21:20:27', 'COD', ''),
(46, '', 'rence', 'Womens Skirt 3', 1, 549.00, 549.00, '2025-11-12 21:20:27', 'COD', ''),
(47, '', 'rence', 'Womens Hoodie 6', 1, 699.00, 699.00, '2025-11-12 21:20:27', 'COD', ''),
(48, '', 'rence', 'Womens Pants 5', 1, 649.00, 649.00, '2025-11-12 21:20:27', 'COD', ''),
(49, '', 'rence', 'Womens Jacket 4', 1, 799.00, 799.00, '2025-11-12 21:20:27', 'COD', ''),
(50, 'GKWGW2AG0P', 'rence', 'Mens Jacket 2', 1, 799.00, 799.00, '2025-11-12 21:29:16', '', ''),
(51, 'VW2Q8TX9UB', 'rence', 'Mens Jacket 2', 1, 799.00, 799.00, '2025-11-12 21:31:34', 'COD', ''),
(52, 'O23KPRQSH0', 'rence', 'Mens Pants 3', 1, 599.00, 599.00, '2025-11-12 21:33:31', 'COD', ''),
(53, 'AJ0WFKGRPH', 'rence', 'Unisex Jacket 3', 1, 799.00, 799.00, '2025-11-12 21:34:06', 'COD', ''),
(54, 'FUBF1IY3KC', 'rence', 'Mens Pants 3', 1, 599.00, 599.00, '2025-11-12 21:34:39', 'COD', ''),
(55, 'P5TN3NJ1BF', 'rence', 'Mens Hoodie 4', 1, 699.00, 699.00, '2025-11-12 21:34:57', 'COD', ''),
(56, '2J4XKEMBXF', 'rence', 'Mens Hoodie 4', 1, 699.00, 699.00, '2025-11-12 21:35:31', 'COD', ''),
(57, 'YLI43LHC9P', 'rence', 'Mens Hoodie 4', 1, 699.00, 699.00, '2025-11-12 21:36:10', 'COD', ''),
(58, '9H3WEDAA26', 'rence', 'Mens Jacket 2', 1, 799.00, 799.00, '2025-11-12 21:37:08', 'COD', ''),
(59, '6QBFZK3C1I', 'rence', 'Mens Shirt 1', 1, 499.00, 499.00, '2025-11-12 21:37:31', 'COD', ''),
(60, 'MRIS0WUGNH', 'rence', 'Mens Shirt 1', 1, 499.00, 499.00, '2025-11-12 21:38:16', 'COD', ''),
(61, 'IIL8DR9H5D', 'rence', 'Mens Shirt 1', 1, 499.00, 499.00, '2025-11-12 21:38:27', 'COD', ''),
(62, 'O24Z0HN7H9', 'rence', 'Mens Shirt 1', 1, 499.00, 499.00, '2025-11-12 21:38:43', 'COD', ''),
(63, 'SJ26NRDEVK', 'rence', 'Mens Jacket 2', 1, 799.00, 799.00, '2025-11-12 21:38:54', 'COD', ''),
(64, 'GH81NF746E', 'rence', 'Mens Shirt 1', 1, 499.00, 499.00, '2025-11-12 21:39:06', 'COD', ''),
(65, 'JA6SAV4LHH', 'rence', 'Mens Shirt 1', 1, 499.00, 499.00, '2025-11-12 21:39:30', 'COD', ''),
(66, '73R9G6K3FS', 'rence', 'Mens Jacket 2', 1, 799.00, 799.00, '2025-11-12 21:39:42', 'COD', ''),
(67, '2YKK6XHU5B', 'rence', 'Mens Shirt 1', 1, 499.00, 499.00, '2025-11-12 21:39:56', 'COD', ''),
(68, '5WVUXH97Q5', 'rence', 'Mens Jacket 2', 1, 799.00, 799.00, '2025-11-12 21:40:50', 'COD', ''),
(69, '5WVUXH97Q5', 'rence', 'Mens Shirt 1', 1, 499.00, 499.00, '2025-11-12 21:40:50', 'COD', ''),
(70, 'AUC2T5N9RK', 'rence', 'Mens Jacket 2', 1, 799.00, 799.00, '2025-11-12 21:43:35', 'COD', ''),
(71, '1E6QTRXQ8U', 'rence', 'Mens Jacket 2', 1, 799.00, 799.00, '2025-11-12 21:43:59', 'COD', ''),
(72, 'NQFI6JWN12', 'rence', 'Mens Jacket 2', 1, 799.00, 799.00, '2025-11-12 21:44:43', 'COD', ''),
(73, '6OLH7U1E0V', 'rence', 'Mens Shirt 1', 1, 499.00, 499.00, '2025-11-12 21:45:00', 'COD', ''),
(74, 'AZX6ELU0HK', 'rence', 'Mens Shirt 1', 1, 499.00, 499.00, '2025-11-12 21:45:29', 'COD', ''),
(75, 'TG5Q89B7UB', 'rence', 'Mens Jacket 2', 1, 799.00, 799.00, '2025-11-12 21:45:44', 'COD', ''),
(76, '7ETKJH96CL', 'rence', 'Mens Shirt 1', 1, 499.00, 499.00, '2025-11-12 21:45:59', 'COD', ''),
(77, 'K6HN3AJL4O', 'rence', 'Mens Shirt 1', 1, 499.00, 499.00, '2025-11-12 21:46:10', 'COD', ''),
(78, 'SLEW09HCHS', 'rence', 'Mens Jacket 2', 1, 799.00, 799.00, '2025-11-12 21:51:50', 'COD', ''),
(79, 'WCZ5UL84KK', 'rence', 'Mens Shirt 1', 1, 499.00, 499.00, '2025-11-12 21:52:07', 'COD', ''),
(80, 'ZP39AR7NUC', 'rence', 'Mens Jacket 2', 1, 799.00, 799.00, '2025-11-12 21:52:18', 'COD', ''),
(81, 'Q6RPWUH3VC', 'rence', 'Mens Jacket 2', 1, 799.00, 799.00, '2025-11-12 21:52:34', 'COD', ''),
(82, '4297EFHZ9V', 'rence', 'Mens Jacket 2', 1, 799.00, 799.00, '2025-11-12 21:53:56', 'COD', ''),
(83, '8GGU250VA4', 'rence', 'Mens Jacket 2', 1, 799.00, 799.00, '2025-11-12 21:54:29', 'COD', ''),
(84, '1UF9OBI2A4', 'rence', 'Mens Shirt 1', 1, 499.00, 499.00, '2025-11-12 21:59:48', 'COD', ''),
(85, 'CLG4T23G9T', 'rence', 'Mens Jacket 2', 1, 799.00, 799.00, '2025-11-12 22:00:27', 'COD', ''),
(86, 'CLG4T23G9T', 'rence', 'Mens Shirt 1', 1, 499.00, 499.00, '2025-11-12 22:00:27', 'COD', ''),
(87, 'CLG4T23G9T', 'rence', 'Unisex Hoodie 1', 1, 699.00, 699.00, '2025-11-12 22:00:27', 'COD', ''),
(88, 'CLG4T23G9T', 'rence', 'Unisex T-Shirt 2', 1, 499.00, 499.00, '2025-11-12 22:00:27', 'COD', '');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','customer') NOT NULL DEFAULT 'customer'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `address`, `email`, `phone`, `password`, `role`) VALUES
(1, 'admin', 'jan lang', 'admin@gmail.com\r\n', NULL, '123', 'admin'),
(2, 'lacalaca', 'mabalacat\r\n', 'lacalaca@gmail.com', NULL, '0000', 'customer'),
(3, 'rence', 'mars', 'rence@gmail.com', NULL, 'rence123', 'customer'),
(4, 'jay', 'mantle', 'jay123@gmail.com', NULL, 'jay123', 'customer'),
(5, 'drinn', 'ploto', 'drinnnnnn@gmail.com', NULL, 'drinn123', 'customer'),
(6, 'jereek', 'uranus', 'jerek@gmail.com', NULL, 'jereek123', 'customer'),
(7, 'vincent', 'nether', 'vicente@gmail.com', NULL, 'vincent123', 'customer');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `purchases`
--
ALTER TABLE `purchases`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=79;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `purchases`
--
ALTER TABLE `purchases`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=89;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
