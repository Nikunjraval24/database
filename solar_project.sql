-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 05, 2026 at 03:19 PM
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
-- Database: `solar_project`
--

-- --------------------------------------------------------

--
-- Table structure for table `complaints`
--

CREATE TABLE `complaints` (
  `id` int(11) NOT NULL,
  `customer_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `complaint` text DEFAULT NULL,
  `product` varchar(100) DEFAULT NULL,
  `issue` varchar(100) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Pending',
  `admin_reply` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `complaints`
--

INSERT INTO `complaints` (`id`, `customer_name`, `email`, `complaint`, `product`, `issue`, `status`, `admin_reply`) VALUES
(1, 'Nikunj Raval', 'nikunjr@gmail.com', 'hi', 'Mono Solar Panel', 'Installation Problem', 'Pending', NULL),
(2, 'Nikunj Raval', 'nikunjr@gmail.com', 'complaint', 'Thin Film Panel', 'Billing Issue', 'Pending', NULL),
(3, 'Nikunj Raval', 'nikunjr@gmail.com', 'ji', 'Thin Film Panel', 'Panel Damage', 'Pending', NULL),
(4, 'Nikunj Raval', 'nikunjr@gmail.com', 'complaint 1', 'Bifacial Solar Panel', 'Low Power Output', 'Pending', NULL),
(5, 'jit', 'jit@gmail.com', 'billing issue for prduct', 'Poly Solar Panel', 'Billing Issue', 'Pending', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `rating` int(11) DEFAULT NULL,
  `message` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id`, `name`, `email`, `rating`, `message`) VALUES
(5, 'Nikunj Raval', 'nikunjr@gmail.com', 2, 'hi'),
(6, 'Nikunj Raval', 'nikunjr@gmail.com', 5, 'hello'),
(7, 'Nikunj Raval', 'nikunjr@gmail.com', 5, 'hi'),
(8, 'Nikunj Raval', 'nikunjr@gmail.com', 5, 'hi'),
(9, 'Nikunj Raval', 'nikunjr@gmail.com', 3, 'kem cho'),
(10, 'Nikunj Raval', 'nikunjr@gmail.com', 3, 'hi'),
(11, 'Nikunj Raval', 'nikunjr@gmail.com', 5, 'dsvvd'),
(12, 'Nikunj Raval', 'nikunjr@gmail.com', 2, 'hi'),
(13, 'Nikunj Raval', 'nikunjr@gmail.com', 4, 'hi'),
(14, 'Nikunj Raval', 'nikunjr@gmail.com', 4, 'hi'),
(15, 'Nikunj Raval', 'nikunjr@gmail.com', 4, 'hello'),
(16, 'Nikunj Raval', 'nikunjr@gmail.com', 4, 'jh');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `customer_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `mobile` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `items` text DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  `gst` decimal(10,2) DEFAULT NULL,
  `grand_total` decimal(10,2) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `order_status` varchar(50) DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `customer_name`, `email`, `mobile`, `address`, `items`, `subtotal`, `gst`, `grand_total`, `payment_method`, `order_status`, `created_at`) VALUES
(4, 'darsan', 'darsan123@gmail.com', '8976564732', 'nadiad', '[{\"id\":2,\"name\":\"Polycrystalline (Poly) Solar Panel\",\"description\":\"Formed from multiple silicon fragments, resulting in a blue, speckled appearance, lower efficiency (15-17%), and a more budget-friendly option for larger areas.\",\"price\":14950,\"rating\":4.9,\"reviews\":89,\"image\":\"https://shop.genusinnovation.com/cdn/shop/products/panel_poly165-12_1_1.jpg?v=1647861629\",\"customerReviews\":[\"Budget friendly ⭐⭐⭐⭐\",\"Good performance ⭐⭐⭐⭐\",\"Nice build ⭐⭐⭐⭐\",\"Satisfied ⭐⭐⭐⭐⭐\"],\"qty\":1}]', 14950.00, 2691.00, 17641.00, 'Debit Card', 'Pending', '2026-02-11 13:03:40'),
(5, 'mahesh', 'm@gmail.com', '897689756', 'vesu,surat', '[{\"id\":2,\"name\":\"Polycrystalline (Poly) Solar Panel\",\"description\":\"Formed from multiple silicon fragments, resulting in a blue, speckled appearance, lower efficiency (15-17%), and a more budget-friendly option for larger areas.\",\"price\":14950,\"rating\":4.9,\"reviews\":89,\"image\":\"https://shop.genusinnovation.com/cdn/shop/products/panel_poly165-12_1_1.jpg?v=1647861629\",\"customerReviews\":[\"Budget friendly ⭐⭐⭐⭐\",\"Good performance ⭐⭐⭐⭐\",\"Nice build ⭐⭐⭐⭐\",\"Satisfied ⭐⭐⭐⭐⭐\"],\"qty\":1},{\"id\":3,\"name\":\"Premium Solar Thin-Film Solar Panel\",\"description\":\"Created by depositing photovoltaic material on a substrate, making them flexible, lightweight, and good for unconventional surfaces, though they have lower efficiency (10-12%).\",\"price\":19950,\"rating\":4.7,\"reviews\":256,\"image\":\"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQowgeXQSpA2oYbnYfWf1rdYVnCXSADGlTI-A&s\",\"customerReviews\":[\"Lightweight ⭐⭐⭐⭐\",\"Easy install ⭐⭐⭐⭐\",\"Modern tech ⭐⭐⭐⭐⭐\",\"Good design ⭐⭐⭐⭐\"],\"qty\":1}]', 34900.00, 6282.00, 41182.00, 'Credit Card', 'Pending', '2026-02-11 13:55:45'),
(6, 'jaydee', 'jaydeep@gmail.com', '9876798567', 'Bhavnagar', '[{\"id\":2,\"name\":\"Polycrystalline (Poly) Solar Panel\",\"description\":\"Formed from multiple silicon fragments, resulting in a blue, speckled appearance, lower efficiency (15-17%), and a more budget-friendly option for larger areas.\",\"price\":14950,\"rating\":4.9,\"reviews\":89,\"image\":\"https://shop.genusinnovation.com/cdn/shop/products/panel_poly165-12_1_1.jpg?v=1647861629\",\"customerReviews\":[\"Budget friendly ⭐⭐⭐⭐\",\"Good performance ⭐⭐⭐⭐\",\"Nice build ⭐⭐⭐⭐\",\"Satisfied ⭐⭐⭐⭐⭐\"],\"qty\":1},{\"id\":3,\"name\":\"Premium Solar Thin-Film Solar Panel\",\"description\":\"Created by depositing photovoltaic material on a substrate, making them flexible, lightweight, and good for unconventional surfaces, though they have lower efficiency (10-12%).\",\"price\":19950,\"rating\":4.7,\"reviews\":256,\"image\":\"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQowgeXQSpA2oYbnYfWf1rdYVnCXSADGlTI-A&s\",\"customerReviews\":[\"Lightweight ⭐⭐⭐⭐\",\"Easy install ⭐⭐⭐⭐\",\"Modern tech ⭐⭐⭐⭐⭐\",\"Good design ⭐⭐⭐⭐\"],\"qty\":1},{\"id\":1,\"name\":\"Monocrystalline (Mono) Solar Panels\",\"description\":\"Made from a single silicon crystal, offering the highest efficiency (around 19-22%) and a sleek black look, ideal for limited roof space but costlier.\",\"price\":45000,\"rating\":4.8,\"reviews\":124,\"image\":\"https://suratexim.com/wp-content/uploads/2019/08/mono-perc-solar-panel-530-550-watt-1000x1000-1.webp\",\"customerReviews\":[\"Excellent efficiency ⭐⭐⭐⭐⭐\",\"Very premium quality ⭐⭐⭐⭐\",\"Worth the price ⭐⭐⭐⭐⭐\",\"Perfect for home ⭐⭐⭐⭐\"],\"qty\":1},{\"id\":4,\"name\":\"Off-Grid Solar Kit PERC Panels\",\"description\":\"An enhancement for mono/poly cells with a rear layer that reflects light, increasing sunlight capture and efficiency (up to 23%).\",\"price\":79950,\"rating\":4.9,\"reviews\":67,\"image\":\"https://cpimg.tistatic.com/9814672/b/4/3-kw-400wp-black-mono-perc-non-dcr-on-grid-solar-kit.jpg\",\"customerReviews\":[\"High output ⭐⭐⭐⭐⭐\",\"Best off-grid ⭐⭐⭐⭐⭐\",\"Excellent quality ⭐⭐⭐⭐\",\"Reliable ⭐⭐⭐⭐\"],\"qty\":1}]', 159850.00, 28773.00, 188623.00, 'Cash on Delivery', 'Pending', '2026-02-14 07:02:53'),
(7, 'jaydeep', 'jaydeep@gmail.com', '70169315098', 'mumbai', '[{\"id\":3,\"name\":\"Premium Solar Thin-Film Solar Panel\",\"description\":\"Created by depositing photovoltaic material on a substrate, making them flexible, lightweight, and good for unconventional surfaces, though they have lower efficiency (10-12%).\",\"price\":19950,\"rating\":4.7,\"reviews\":256,\"image\":\"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQowgeXQSpA2oYbnYfWf1rdYVnCXSADGlTI-A&s\",\"customerReviews\":[\"Lightweight ⭐⭐⭐⭐\",\"Easy install ⭐⭐⭐⭐\",\"Modern tech ⭐⭐⭐⭐⭐\",\"Good design ⭐⭐⭐⭐\"],\"qty\":1}]', 19950.00, 3591.00, 23541.00, 'Cash on Delivery', 'Pending', '2026-02-19 16:43:18'),
(8, 'meet', 'meet@gmail.com', '9987867543', 'palanpur', '[{\"id\":3,\"name\":\"Premium Solar Thin-Film Solar Panel\",\"description\":\"Created by depositing photovoltaic material on a substrate, making them flexible, lightweight, and good for unconventional surfaces, though they have lower efficiency (10-12%).\",\"price\":19950,\"rating\":4.7,\"reviews\":256,\"image\":\"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQowgeXQSpA2oYbnYfWf1rdYVnCXSADGlTI-A&s\",\"customerReviews\":[\"Lightweight ⭐⭐⭐⭐\",\"Easy install ⭐⭐⭐⭐\",\"Modern tech ⭐⭐⭐⭐⭐\",\"Good design ⭐⭐⭐⭐\"],\"qty\":1},{\"id\":2,\"name\":\"Polycrystalline (Poly) Solar Panel\",\"description\":\"Formed from multiple silicon fragments, resulting in a blue, speckled appearance, lower efficiency (15-17%), and a more budget-friendly option for larger areas.\",\"price\":14950,\"rating\":4.9,\"reviews\":89,\"image\":\"https://shop.genusinnovation.com/cdn/shop/products/panel_poly165-12_1_1.jpg?v=1647861629\",\"customerReviews\":[\"Budget friendly ⭐⭐⭐⭐\",\"Good performance ⭐⭐⭐⭐\",\"Nice build ⭐⭐⭐⭐\",\"Satisfied ⭐⭐⭐⭐⭐\"],\"qty\":1}]', 34900.00, 6282.00, 41182.00, 'Credit Card', 'Pending', '2026-03-02 09:51:42');

-- --------------------------------------------------------

--
-- Table structure for table `product_reviews`
--

CREATE TABLE `product_reviews` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `rating` int(11) NOT NULL,
  `review_text` text NOT NULL,
  `status` enum('pending','approved') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_reviews`
--

INSERT INTO `product_reviews` (`id`, `product_id`, `customer_name`, `rating`, `review_text`, `status`, `created_at`) VALUES
(1, 1, 'nikunj', 5, 'hi', 'pending', '2026-02-11 12:33:22'),
(2, 3, 'mihir', 5, 'best product', 'pending', '2026-02-11 12:35:44');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `complaints`
--
ALTER TABLE `complaints`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_reviews`
--
ALTER TABLE `product_reviews`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `complaints`
--
ALTER TABLE `complaints`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `product_reviews`
--
ALTER TABLE `product_reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
