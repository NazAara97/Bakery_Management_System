-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 12, 2023 at 09:17 AM
-- Server version: 10.4.25-MariaDB
-- PHP Version: 7.4.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `onlinebakeryshop`
--

-- --------------------------------------------------------

--
-- Table structure for table `bakery_shop_admin_registrations`
--

CREATE TABLE `bakery_shop_admin_registrations` (
  `admin_id` int(11) NOT NULL,
  `admin_username` varchar(100) NOT NULL,
  `admin_email` varchar(150) NOT NULL,
  `admin_password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bakery_shop_admin_registrations`
--

INSERT INTO `bakery_shop_admin_registrations` (`admin_id`, `admin_username`, `admin_email`, `admin_password`) VALUES
(1, 'admin', 'GSBakery@gmail.com', '123');

-- --------------------------------------------------------

--
-- Table structure for table `bakery_shop_category`
--

CREATE TABLE `bakery_shop_category` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `category_image` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bakery_shop_category`
--

INSERT INTO `bakery_shop_category` (`category_id`, `category_name`, `category_image`) VALUES
(1, 'Cakes', '231204093908.jpeg'),
(2, 'Pastries', '231204094000.jpg'),
(3, 'Desserts', '231204044222.jpg'),
(4, 'Cookies', '231204044021.jpg'),
(5, 'Pizza', '231204045227.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `bakery_shop_orders`
--

CREATE TABLE `bakery_shop_orders` (
  `orders_id` int(11) NOT NULL,
  `users_id` int(11) NOT NULL,
  `delivery_date` varchar(100) NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `total_amount` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `bakery_shop_orders_detail`
--

CREATE TABLE `bakery_shop_orders_detail` (
  `orders_detail_id` int(11) NOT NULL,
  `orders_id` int(11) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `quantity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `bakery_shop_product`
--

CREATE TABLE `bakery_shop_product` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `product_category` int(11) NOT NULL,
  `product_price` decimal(10,2) NOT NULL,
  `product_description` varchar(300) NOT NULL,
  `product_image` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bakery_shop_product`
--

INSERT INTO `bakery_shop_product` (`product_id`, `product_name`, `product_category`, `product_price`, `product_description`, `product_image`) VALUES
(11, 'Devilled Mackerel', 5, '1100.00', 'A savoury, devilled Mackerel mix made with onions and capsicum,!!', '2312040526460.jpeg'),
(12, 'Chilli Chicken Pizza', 5, '900.00', 'A pizza topped with spicy chicken, Green Chillies, onions & Mozzarella', '2312040533050.jpeg'),
(13, 'BBQ Chicken', 5, '950.00', 'BBQ chicken accompanied by spicy jalapenos, onions and a double lay..', '2312040537020.jpeg'),
(15, 'Red Cup cake', 2, '150.00', 'cupcake with red decarative', '2312040544510.jpg'),
(16, 'decorative cake', 1, '2500.00', 'This is decorative party cake.', '2312120840360.jpeg'),
(17, 'Icing cookie ', 4, '100.00', 'This is two layer icing cookie.\r\n', '2312120843110.jpeg');

-- --------------------------------------------------------

--
-- Table structure for table `bakery_shop_users_registrations`
--

CREATE TABLE `bakery_shop_users_registrations` (
  `users_id` int(11) NOT NULL,
  `users_username` varchar(100) NOT NULL,
  `users_email` varchar(150) NOT NULL,
  `users_password` varchar(100) NOT NULL,
  `users_mobile` varchar(50) NOT NULL,
  `users_address` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bakery_shop_users_registrations`
--

INSERT INTO `bakery_shop_users_registrations` (`users_id`, `users_username`, `users_email`, `users_password`, `users_mobile`, `users_address`) VALUES
(3, 'rasitha', 'dhananjay@gmail.com', '1234', '0767718592', 'chilaw');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bakery_shop_admin_registrations`
--
ALTER TABLE `bakery_shop_admin_registrations`
  ADD PRIMARY KEY (`admin_id`);

--
-- Indexes for table `bakery_shop_category`
--
ALTER TABLE `bakery_shop_category`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `bakery_shop_orders`
--
ALTER TABLE `bakery_shop_orders`
  ADD PRIMARY KEY (`orders_id`);

--
-- Indexes for table `bakery_shop_orders_detail`
--
ALTER TABLE `bakery_shop_orders_detail`
  ADD PRIMARY KEY (`orders_detail_id`);

--
-- Indexes for table `bakery_shop_product`
--
ALTER TABLE `bakery_shop_product`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `bakery_shop_users_registrations`
--
ALTER TABLE `bakery_shop_users_registrations`
  ADD PRIMARY KEY (`users_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bakery_shop_admin_registrations`
--
ALTER TABLE `bakery_shop_admin_registrations`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `bakery_shop_category`
--
ALTER TABLE `bakery_shop_category`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `bakery_shop_orders`
--
ALTER TABLE `bakery_shop_orders`
  MODIFY `orders_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `bakery_shop_orders_detail`
--
ALTER TABLE `bakery_shop_orders_detail`
  MODIFY `orders_detail_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `bakery_shop_product`
--
ALTER TABLE `bakery_shop_product`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `bakery_shop_users_registrations`
--
ALTER TABLE `bakery_shop_users_registrations`
  MODIFY `users_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
