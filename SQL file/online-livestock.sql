-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 26, 2022 at 12:46 PM
-- Server version: 10.4.17-MariaDB
-- PHP Version: 8.0.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `online-livestock`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `creationDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`, `creationDate`, `updationDate`) VALUES
(1, 'admin', 'f925916e2754e5e03f75dd58a5733251', '2022-03-24 16:21:18', '21-06-2022 08:27:55 PM');

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `categoryName` varchar(255) DEFAULT NULL,
  `categoryDescription` longtext DEFAULT NULL,
  `creationDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `categoryName`, `categoryDescription`, `creationDate`, `updationDate`) VALUES
(3, 'Cattle', 'animal', '2022-04-24 19:17:37', ''),
(4, 'Poultry', 'animal', '2022-04-24 19:17:37', ''),
(5, 'Goats', 'animal', '2022-04-24 19:17:37', ''),
(6, 'Sheeps', 'animal', '2022-04-24 19:17:37', '');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `productId` varchar(255) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `orderDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `paymentMethod` varchar(50) DEFAULT NULL,
  `orderStatus` varchar(55) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `userId`, `productId`, `quantity`, `orderDate`, `paymentMethod`, `orderStatus`) VALUES
(1, 1, '3', 1, '2017-03-07 19:32:57', 'COD', NULL),
(3, 1, '4', 1, '2017-03-10 19:43:04', 'Debit / Credit card', 'Delivered'),
(4, 1, '17', 1, '2017-03-08 16:14:17', 'COD', 'in Process'),
(5, 1, '3', 1, '2017-03-08 19:21:38', 'COD', NULL),
(6, 1, '4', 1, '2017-03-08 19:21:38', 'COD', NULL),
(7, 4, '4', 1, '2022-05-25 07:35:13', 'Debit / Credit card', 'in Process'),
(8, 5, '2', 1, '2022-05-25 07:51:45', 'COD', 'in Process'),
(9, 5, '13', 1, '2022-05-25 07:51:45', 'COD', 'Delivered'),
(10, 6, '12', 4, '2022-05-25 08:58:54', 'COD', 'in Process'),
(11, 6, '13', 1, '2022-05-26 07:26:34', 'Debit / Credit card', NULL),
(12, 6, '2', 1, '2022-05-26 07:39:29', 'COD', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ordertrackhistory`
--

CREATE TABLE `ordertrackhistory` (
  `id` int(11) NOT NULL,
  `orderId` int(11) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `remark` mediumtext DEFAULT NULL,
  `postingDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `ordertrackhistory`
--

INSERT INTO `ordertrackhistory` (`id`, `orderId`, `status`, `remark`, `postingDate`) VALUES
(5, 7, 'in Process', 'be patient please... we are working on your order. Regards', '2022-05-25 07:39:21'),
(6, 8, 'in Process', 'Your order has been dispatched...thank you for shopping with us.', '2022-05-25 07:57:17'),
(7, 9, 'in Process', 'Your order has been dispatched...thank you for shopping with us.', '2022-05-25 07:57:49'),
(8, 9, 'Delivered', 'thank you for shopping with us\r\n', '2022-05-25 08:21:50'),
(9, 10, 'in Process', 'please wait', '2022-05-25 09:00:40');

-- --------------------------------------------------------

--
-- Table structure for table `productreviews`
--

CREATE TABLE `productreviews` (
  `id` int(11) NOT NULL,
  `productId` int(11) DEFAULT NULL,
  `quality` int(11) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `value` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `summary` varchar(255) DEFAULT NULL,
  `review` longtext DEFAULT NULL,
  `reviewDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `productreviews`
--

INSERT INTO `productreviews` (`id`, `productId`, `quality`, `price`, `value`, `name`, `summary`, `review`, `reviewDate`) VALUES
(5, 12, 4, 3, 4, 'daniel', 'great product', 'I recommend you to buy... it of high quality', '2022-05-24 21:41:55'),
(6, 2, 5, 3, 4, 'Mark', 'quality animal.', 'the animal gave back the value of my money', '2022-05-25 08:46:20'),
(7, 2, 3, 4, 4, 'john', 'good', 'a good product', '2022-05-25 09:31:40');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category` int(11) NOT NULL,
  `subCategory` int(11) DEFAULT NULL,
  `animalName` varchar(255) DEFAULT NULL,
  `animalPrice` int(11) DEFAULT NULL,
  `animalPriceBeforeDiscount` int(11) DEFAULT NULL,
  `farmersName` varchar(255) DEFAULT NULL,
  `animalDescription` longtext DEFAULT NULL,
  `animalImage1` varchar(255) DEFAULT NULL,
  `animalImage2` varchar(255) DEFAULT NULL,
  `animalImage3` varchar(255) DEFAULT NULL,
  `shippingCharge` int(11) DEFAULT NULL,
  `animalAvailability` varchar(255) DEFAULT NULL,
  `postingDate` timestamp NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category`, `subCategory`, `animalName`, `animalPrice`, `animalPriceBeforeDiscount`, `farmersName`, `animalDescription`, `animalImage1`, `animalImage2`, `animalImage3`, `shippingCharge`, `animalAvailability`, `postingDate`, `updationDate`) VALUES
(1, 3, 2, 'Dairy cattle', 90000, 0, 'mathew', 'This a dairy cattle that can produce up to 20 liters of milk per day. It is reared in the rich highlands of kenya ', 'cow 05.jpg', 'cow 05.jpg', 'cow 05.jpg', 1200, 'in Stock', '2017-01-30 16:54:35', ''),
(2, 3, 2, 'Dairy cattle', 50000, 0, 'Jane', 'This a dairy cattle that can produce up to 20 liters of milk per day. It is reared in the rich highlands of kenya ', 'cow 01.jpg', 'cow 01.jpg', 'cow 01.jpg', 0, 'In Stock', '2017-01-30 16:59:00', ''),
(3, 3, 2, 'Dairy cattle', 60000, 600, 'JOY', 'This a dairy cattle that can produce up to 20 liters of milk per day. It is reared in the rich highlands of kenya ', 'cow 02.jpg', 'cow 02.jpg', 'cow 02.jpg', 0, 'In Stock', '2017-02-04 04:03:15', ''),
(4, 3, 2, 'dairy cattle', 57000, 600, 'Grace', 'This a dairy cattle that can produce up to 20 liters of milk per day. It is reared in the rich highlands of kenya ', 'cow 03.jpg', 'cow 03.jpg', 'cow 03.jpg', 45, 'In Stock', '2017-02-04 04:04:43', ''),
(5, 3, 2, 'dairy cattle', 60000, 600, 'Kamau', 'This a dairy cattle that can produce up to 20 liters of milk per day. It is reared in the rich highlands of kenya ', 'cow 04.jpg', 'cow 04.jpg', 'cow 04.jpg', 0, 'In Stock', '2017-02-04 04:06:17', ''),
(6, 3, 3, 'Beef cattle', 80000, 800, 'Mike', 'One of the best beef breeds with an approximate weight of 150kg. its about 5yrs and it can survive in the dry savannah.', 'bull 01.jpg', 'bull 01.jpg', 'bull 01.jpg', 35, 'In Stock', '2017-02-04 04:08:07', ''),
(7, 3, 3, 'Beef cattle', 90000, 900, 'kioko', 'One of the best beef breeds with an approximate weight of 150kg. its about 5yrs and it can survive in the dry savannah.', 'bull 02.jpg', 'bull 02.jpg', 'bull 02.jpg', 20, 'In Stock', '2017-02-04 04:10:17', ''),
(8, 3, 3, 'Beef cattle', 100000, 1000, 'Moriss', 'One of the best beef breeds with an approximate weight of 150kg. its about 5yrs and it can survive in the dry savannah.', 'bull 03.jpg', 'bull 03.jpg', 'bull 03.jpg', 0, 'In Stock', '2017-02-04 04:11:54', ''),
(9, 3, 3, 'Beef cattle', 95000, 800, 'Kwetu farm', 'One of the best beef breeds with an approximate weight of 150kg. its about 5yrs and it can survive in the dry savannah.', 'bull 04.jpg', 'bull 04.jpg', 'bull 04.jpg', 10, 'In Stock', '2017-02-04 04:17:03', ''),
(11, 3, 3, 'Beef cattle', 85000, 500, 'Ann', 'One of the best beef breeds with an approximate weight of 150kg. its about 5yrs and it can survive in the dry savannah.', 'bull 05.jpg', 'bull 05.jpg', 'bull 05.jpg', 0, 'In Stock', '2017-02-04 04:26:17', ''),
(12, 4, 3, 'Poultry', 1000, 0, 'mike', 'the best breef that can offer you the perfect white meat. it has a weight of about 1.5kg and 5 months old.', 'hen 01.jpg', 'hen 01.jpg', 'hen 01.jpg', 0, 'In Stock', '2017-02-04 04:28:17', ''),
(13, 4, 4, 'Poultry', 1500, 0, 'Paul', 'the best breef that can offer you the perfect white meat. it has a weight of about 1.5kg and 5 months old.', 'hen 02.jpg', 'hen 02.jpg', 'hen 02.jpg', 0, 'In Stock', '2017-02-04 04:30:24', ''),
(14, 4, 3, 'Poultry', 1500, 0, 'Joel', 'the perfect layer... that starts to lay after 3 months', 'hen 03.jpg', 'hen 03.jpg', 'hen 03.jpg', 0, 'In Stock', '2017-02-04 04:32:15', ''),
(15, 4, 3, 'Poultry', 1200, 0, 'Nashon', 'the perfect later... starts to lay after 3 months', 'hen 04.jpg', 'hen 04.jpg', 'hen 04.jpg', 50, 'In Stock', '2017-02-04 04:35:13', ''),
(17, 4, 4, 'Poultry', 1300, 0, 'David', 'the best breef that can offer you the perfect white meat. it has a weight of about 1.5kg and 5 months old.', 'bata 01.jpg', 'bata 01.jpg', 'bata 01.jpg', 30, 'In Stock', '2017-02-04 04:36:23', ''),
(18, 4, 4, 'Poultry', 900, 0, 'Nicholus', 'the best breef that can offer you the perfect white meat. it has a weight of about 1.5kg and 5 months old.', 'cock 01.jpg', 'cock 01.jpg', 'cock 01.jpg', 30, 'In Stock', '2017-02-04 04:36:23', ''),
(19, 4, 4, 'Poultry', 1400, 0, 'Joy', 'the best breef that can offer you the perfect white meat. it has a weight of about 1.5kg and 5 months old.', 'cock 02.jpg', 'cock 02.jpg', 'cock 02.jpg', 30, 'In Stock', '2017-02-04 04:36:23', ''),
(20, 4, 4, 'Poultry', 1500, 0, 'mark', 'the best breef that can offer you the perfect white meat. it has a weight of about 1.5kg and 5 months old.', 'cock 03.jpg', 'cock 03.jpg', 'cock 03.jpg', 30, 'In Stock', '2017-02-04 04:36:23', ''),
(21, 4, 4, 'Poultry', 1000, 0, 'kwetu farm', 'the best breef that can offer you the perfect white meat. it has a weight of about 1.5kg and 5 months old.', 'cock 04.jpg', 'cock 04.jpg', 'cock 04.jpg', 30, 'In Stock', '2017-02-04 04:36:23', ''),
(22, 5, 5, 'Goats', 8000, 80, 'Induscraft', 'local breed reared in kenya... the perfect breed if you need milk', 'goat 01.jpg', 'goat 01.jpg', 'goat 01.jpg', 0, 'In Stock', '2017-02-04 04:40:37', ''),
(23, 5, 5, 'Goats', 4000, 0, 'Nilkamal', 'local breed reared in kenya... the perfect breed if you need milk', 'goat 02.jpg', 'goat 02.jpg', 'goat 02.jpg', 0, 'In Stock', '2017-02-04 04:42:27', ''),
(24, 5, 3, 'Goats', 6000, 60, 'Asian', 'if you need the meat, this is the perfect breed... it weighs an approximately 30kg ', 'goat 03.jpg', 'goat 03.jpg', 'goat 03.jpg', 45, 'In Stock', '2017-03-10 20:16:03', ''),
(25, 5, 3, 'Goats', 5000, 0, 'Adidas', 'if you need the meat, this is the perfect breed... it weighs an approximately 30kg ', 'goat 04.jpg', 'goat 04.jpg', 'goat 04.jpg', 0, 'In Stock', '2017-03-10 20:19:22', ''),
(26, 5, 0, 'goat', 3000, 0, 'mathew', 'goat in brown', 'goat 05.jpg', 'goat 05.jpg', 'goat 05.jpg', 200, 'In Stock', '2022-05-24 17:43:09', NULL),
(27, 6, 5, 'Sheeps', 8000, 80, 'kennedy', 'if you need the meat, this is the perfect breed... it weighs an approximately 30kg ', 'sheep 01.jpg', 'sheep 01.jpg', 'sheep 01.jpg', 0, 'In Stock', '2017-02-04 04:40:37', ''),
(28, 6, 5, 'Sheeps', 10000, 0, 'joice', '<span style=\"color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 18px;\">Induscraft Solid Wood King Bed With Storage</span><span style=\"color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 18px;\">&nbsp;&nbsp;(Finish Color - Honey Brown)</span><br><div><ul><li>Material Subtype: Rosewood (Sheesham)<br></li><li>W x H x D: 1850 mm x 875 mm x 2057.5 mm<br></li><li>Floor Clearance: 8 mm<br></li><li>Delivery Condition: Knock Down<br></li></ul></div>', 'sheep 02.jpg', 'sheep 02.jpg', 'sheep 02.jpg', 0, 'In Stock', '2017-02-04 04:40:37', ''),
(29, 6, 5, 'Sheeps', 9000, 0, 'kamau', '<span style=\"color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 18px;\">Induscraft Solid Wood King Bed With Storage</span><span style=\"color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 18px;\">&nbsp;&nbsp;(Finish Color - Honey Brown)</span><br><div><ul><li>Material Subtype: Rosewood (Sheesham)<br></li><li>W x H x D: 1850 mm x 875 mm x 2057.5 mm<br></li><li>Floor Clearance: 8 mm<br></li><li>Delivery Condition: Knock Down<br></li></ul></div>', 'sheep 03.jpg', 'sheep 03.jpg', 'sheep 03.jpg', 0, 'In Stock', '2017-02-04 04:40:37', ''),
(30, 6, 5, 'Sheeps', 12000, 0, 'jack', '<span style=\"color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 18px;\">Induscraft Solid Wood King Bed With Storage</span><span style=\"color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 18px;\">&nbsp;&nbsp;(Finish Color - Honey Brown)</span><br><div><ul><li>Material Subtype: Rosewood (Sheesham)<br></li><li>W x H x D: 1850 mm x 875 mm x 2057.5 mm<br></li><li>Floor Clearance: 8 mm<br></li><li>Delivery Condition: Knock Down<br></li></ul></div>', 'sheep 04.jpg', 'sheep 04.jpg', 'sheep 04.jpg', 0, 'In Stock', '2017-02-04 04:40:37', ''),
(31, 6, 5, 'Sheeps', 7000, 0, 'mark', '<span style=\"color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 18px;\">Induscraft Solid Wood King Bed With Storage</span><span style=\"color: rgb(33, 33, 33); font-family: Roboto, Arial, sans-serif; font-size: 18px;\">&nbsp;&nbsp;(Finish Color - Honey Brown)</span><br><div><ul><li>Material Subtype: Rosewood (Sheesham)<br></li><li>W x H x D: 1850 mm x 875 mm x 2057.5 mm<br></li><li>Floor Clearance: 8 mm<br></li><li>Delivery Condition: Knock Down<br></li></ul></div>', 'sheep 05.jpg', 'sheep 05.jpg', 'sheep 05.jpg', 0, 'In Stock', '2017-02-04 04:40:37', ''),
(32, 4, 0, 'kienyeji', 1100, 1200, 'john', 'its a local reared breed with high quality meat.', 'hen 01.jpg', 'hen 01.jpg', 'hen 01.jpg', 0, 'In Stock', '2022-05-25 08:03:34', NULL),
(33, 4, 5, 'layer', 900, 1000, 'mathew', 'its a nice layer... ', 'hen 01.jpg', 'hen 01.jpg', 'hen 01.jpg', 0, 'In Stock', '2022-05-25 08:11:16', NULL),
(34, 6, 0, 'sheep', 6000, 7000, 'willy', 'if you need the meat, this is the perfect breed... it weighs an approximately 30kg ', 'goat 03.jpg', 'goat 03.jpg', 'goat 03.jpg', 200, 'In Stock', '2022-05-25 09:05:56', NULL),
(35, 3, 4, 'bull', 90000, 243535, 'mathew', 'local zebu bull... the prefect for beef', 'bull 02.jpg', 'bull 02.jpg', 'bull 02.jpg', 200, 'In Stock', '2022-05-25 09:10:07', NULL);

-- --------------------------------------------------------
-- Table structure for table `email_info`
--

CREATE TABLE `email_info` (
  `email_id` int(100) NOT NULL,
  `email` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `email_info`
--

INSERT INTO `email_info` (`email_id`, `email`) VALUES
(3, 'admin@gmail.com'),
(4, 'mutindamy951@gmail.com'),
(5, 'muinda@gmail.com');

--
-- Table structure for table `subcategory`
--

CREATE TABLE `subcategory` (
  `id` int(11) NOT NULL,
  `categoryid` int(11) DEFAULT NULL,
  `subcategory` varchar(255) DEFAULT NULL,
  `creationDate` timestamp NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `subcategory`
--

INSERT INTO `subcategory` (`id`, `categoryid`, `subcategory`, `creationDate`, `updationDate`) VALUES
(2, 1, 'Dairy cattle', '2022-04-24 19:17:37', ''),
(3, 2, 'beef cattle', '2022-04-24 19:17:37', ''),
(4, 3, 'meat', '2022-04-24 19:17:37', ''),
(5, 4, 'layers', '2022-04-24 19:17:37', ''),
(6, 5, 'milk goat', '2022-04-24 19:17:37', '');

-- --------------------------------------------------------

--
-- Table structure for table `userlog`
--

CREATE TABLE `userlog` (
  `id` int(11) NOT NULL,
  `userEmail` varchar(255) DEFAULT NULL,
  `userip` binary(16) DEFAULT NULL,
  `loginTime` timestamp NULL DEFAULT current_timestamp(),
  `logout` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `userlog`
--

INSERT INTO `userlog` (`id`, `userEmail`, `userip`, `loginTime`, `logout`, `status`) VALUES
(24, 'mutindamy@gmail.com', 0x3a3a3100000000000000000000000000, '2022-05-25 07:16:26', NULL, 1),
(25, 'admin@344admin.com', 0x3a3a3100000000000000000000000000, '2022-05-25 07:49:13', '25-05-2022 01:25:08 PM', 1),
(26, 'admin@344admin.com', 0x3a3a3100000000000000000000000000, '2022-05-25 08:00:00', '25-05-2022 01:38:50 PM', 1),
(27, 'willy@32', 0x3a3a3100000000000000000000000000, '2022-05-25 08:56:25', '25-05-2022 02:29:56 PM', 1),
(28, 'willy@32', 0x3a3a3100000000000000000000000000, '2022-05-25 09:03:45', NULL, 1),
(29, 'willy@32', 0x3a3a3100000000000000000000000000, '2022-05-25 09:12:20', '2022-05-25 11:46:41 AM', 1),
(30, 'mutindamy@gmail.com', 0x3a3a3100000000000000000000000000, '2022-05-25 09:48:22', '2022-05-25 11:48:29 ', 1),
(31, 'mutindamy@gmail.com', 0x3a3a3100000000000000000000000000, '2022-05-25 09:52:46', '2022-05-25 12:52:50 PM ', 1),
(32, 'willy@32', 0x3a3a3100000000000000000000000000, '2022-05-26 07:26:08', '2022-05-26 12:37:42 PM ', 1),
(33, 'willy@32', 0x3a3a3100000000000000000000000000, '2022-05-26 09:52:26', '2022-05-26 13:42:02 PM ', 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `contactno` bigint(11) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `shippingAddress` longtext DEFAULT NULL,
  `shippingState` varchar(255) DEFAULT NULL,
  `shippingCity` varchar(255) DEFAULT NULL,
  `shippingPincode` int(11) DEFAULT NULL,
  `billingAddress` longtext DEFAULT NULL,
  `billingState` varchar(255) DEFAULT NULL,
  `billingCity` varchar(255) DEFAULT NULL,
  `billingPincode` int(11) DEFAULT NULL,
  `regDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `updationDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `contactno`, `password`, `shippingAddress`, `shippingState`, `shippingCity`, `shippingPincode`, `billingAddress`, `billingState`, `billingCity`, `billingPincode`, `regDate`, `updationDate`) VALUES
(4, 'mutinda ', 'mutindamy@gmail.com', 727847456, '3d656952b6a1d8226f58ab18e70437e1', NULL, NULL, NULL, NULL, 'kitui', 'kitui', 'central', 90200, '2022-05-25 07:16:08', NULL),
(5, 'muimi', 'admin@344admin.com', 720135677, 'f088f39b9d0b4a88174885ed82ff57ed', 'mbooni', 'machakos', 'mwala', 2345, 'mbooni', 'machakos', 'mwala', 2345, '2022-05-25 07:48:55', NULL),
(6, 'willy ', 'willy@32', 711345676, '25d55ad283aa400af464c76d713c07ad', 'kitui', 'kitui', 'central', 90200, 'kitui', 'kitui', 'central', 90200, '2022-05-25 08:55:46', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

CREATE TABLE `wishlist` (
  `id` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `productId` int(11) DEFAULT NULL,
  `postingDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `wishlist`
--

INSERT INTO `wishlist` (`id`, `userId`, `productId`, `postingDate`) VALUES
(3, 6, 4, '2022-05-26 08:03:38');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ordertrackhistory`
--
ALTER TABLE `ordertrackhistory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `productreviews`
--
ALTER TABLE `productreviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

-- Indexes for table `email_info`
--
ALTER TABLE `email_info`
  ADD PRIMARY KEY (`email_id`);

--
-- Indexes for table `subcategory`
--
ALTER TABLE `subcategory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `userlog`
--
ALTER TABLE `userlog`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wishlist`
--
ALTER TABLE `wishlist`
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
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `ordertrackhistory`
--
ALTER TABLE `ordertrackhistory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `productreviews`
--
ALTER TABLE `productreviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `subcategory`
--
ALTER TABLE `subcategory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `userlog`
--
ALTER TABLE `userlog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
