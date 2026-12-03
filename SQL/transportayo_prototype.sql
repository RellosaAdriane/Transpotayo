-- Transportayo prototype schema and sanitized sample data.
-- Sample accounts have disabled passwords.

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `transportayo_prototype`
--

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `userId` int(11) NOT NULL,
  `firstName` varchar(50) NOT NULL,
  `lastName` varchar(50) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `dateRegistered` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `deactivatedAt` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `userId`, `firstName`, `lastName`, `phone`, `dateRegistered`, `deactivatedAt`) VALUES
(1, 3, 'Sample', 'Customer 1', '+1-202-555-0101', '2025-01-01 09:00:00.000000', NULL),
(12, 23, 'Sample', 'Customer 12', '+1-202-555-0112', '2025-01-12 09:00:00.000000', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `drivers`
--

CREATE TABLE `drivers` (
  `id` int(11) NOT NULL,
  `userId` int(11) NOT NULL,
  `firstName` varchar(50) NOT NULL,
  `lastName` varchar(50) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `licenseNumber` varchar(30) NOT NULL,
  `status` enum('available','busy','inactive') NOT NULL DEFAULT 'available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `drivers`
--

INSERT INTO `drivers` (`id`, `userId`, `firstName`, `lastName`, `phone`, `licenseNumber`, `status`) VALUES
(1, 2, 'Sample', 'Driver 1', '+1-202-555-0121', 'DEMO-LIC-001', 'available'),
(2, 5, 'Sample', 'Driver 2', '+1-202-555-0122', 'DEMO-LIC-002', 'busy'),
(3, 7, 'Sample', 'Driver 3', '+1-202-555-0123', 'DEMO-LIC-003', 'busy'),
(4, 9, 'Sample', 'Driver 4', '+1-202-555-0124', 'DEMO-LIC-004', 'busy'),
(5, 14, 'Sample', 'Driver 5', '+1-202-555-0125', 'DEMO-LIC-005', 'busy'),
(6, 16, 'Sample', 'Driver 6', '+1-202-555-0126', 'DEMO-LIC-006', 'busy');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `rideId` int(11) NOT NULL,
  `paymentDateTime` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `amount` decimal(10,2) UNSIGNED NOT NULL,
  `method` enum('cash','card','e-wallet') NOT NULL,
  `status` enum('pending','paid','failed','refunded') NOT NULL DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `rideId`, `paymentDateTime`, `amount`, `method`, `status`) VALUES
(3, 1, '2025-01-03 09:00:00.000000', 125.00, 'cash', 'paid'),
(6, 3, '2025-01-06 09:00:00.000000', 125.00, 'cash', 'paid'),
(9, 5, '2025-01-09 09:00:00.000000', 125.00, 'cash', 'paid'),
(12, 7, '2025-01-12 09:00:00.000000', 125.00, 'cash', 'paid'),
(15, 9, '2025-01-15 09:00:00.000000', 125.00, 'cash', 'paid');

-- --------------------------------------------------------

--
-- Table structure for table `rides`
--

CREATE TABLE `rides` (
  `id` int(11) NOT NULL,
  `customerId` int(11) NOT NULL,
  `driverId` int(11) DEFAULT NULL,
  `vehicleId` int(11) DEFAULT NULL,
  `pickupLocation` varchar(255) NOT NULL,
  `dropoffLocation` varchar(255) NOT NULL,
  `requestDateTime` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `status` enum('requested','accepted','in-progress','completed','cancelled') NOT NULL DEFAULT 'requested',
  `fare` decimal(10,2) UNSIGNED NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rides`
--

INSERT INTO `rides` (`id`, `customerId`, `driverId`, `vehicleId`, `pickupLocation`, `dropoffLocation`, `requestDateTime`, `status`, `fare`) VALUES
(1, 1, 1, 1, 'Sample Pickup 1', 'Sample Dropoff 1', '2025-01-01 09:00:00.000000', 'completed', 125.00),
(3, 1, 1, 1, 'Sample Pickup 3', 'Sample Dropoff 3', '2025-01-03 09:00:00.000000', 'completed', 125.00),
(5, 1, 1, 1, 'Sample Pickup 5', 'Sample Dropoff 5', '2025-01-05 09:00:00.000000', 'completed', 125.00),
(7, 1, 1, 1, 'Sample Pickup 7', 'Sample Dropoff 7', '2025-01-07 09:00:00.000000', 'completed', 125.00),
(9, 1, 1, 1, 'Sample Pickup 9', 'Sample Dropoff 9', '2025-01-09 09:00:00.000000', 'completed', 125.00),
(11, 12, 1, 1, 'Sample Pickup 11', 'Sample Dropoff 11', '2025-01-11 09:00:00.000000', 'completed', 125.00);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `email` varchar(254) NOT NULL,
  `passwordHash` varchar(60) NOT NULL,
  `role` enum('customer','driver','admin') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `passwordHash`, `role`) VALUES
(1, 'user1@example.test', 'disabled', 'admin'),
(2, 'user2@example.test', 'disabled', 'driver'),
(3, 'user3@example.test', 'disabled', 'customer'),
(5, 'user5@example.test', 'disabled', 'driver'),
(6, 'user6@example.test', 'disabled', 'customer'),
(7, 'user7@example.test', 'disabled', 'driver'),
(8, 'user8@example.test', 'disabled', 'customer'),
(9, 'user9@example.test', 'disabled', 'driver'),
(11, 'user11@example.test', 'disabled', 'customer'),
(14, 'user14@example.test', 'disabled', 'driver'),
(15, 'user15@example.test', 'disabled', 'customer'),
(16, 'user16@example.test', 'disabled', 'driver'),
(23, 'user23@example.test', 'disabled', 'customer');

-- --------------------------------------------------------

--
-- Table structure for table `vehicles`
--

CREATE TABLE `vehicles` (
  `id` int(11) NOT NULL,
  `driverId` int(11) NOT NULL,
  `plateNumber` varchar(15) NOT NULL,
  `make` varchar(50) NOT NULL,
  `model` varchar(50) NOT NULL,
  `vehicleYear` smallint(5) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vehicles`
--

INSERT INTO `vehicles` (`id`, `driverId`, `plateNumber`, `make`, `model`, `vehicleYear`) VALUES
(1, 1, 'DEMO-001', 'Toyota', 'Vios', 2023);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `IDX_b8512aa9cef03d90ed5744c94d` (`userId`),
  ADD UNIQUE KEY `IDX_88acd889fbe17d0e16cc4bc917` (`phone`),
  ADD UNIQUE KEY `REL_b8512aa9cef03d90ed5744c94d` (`userId`);

--
-- Indexes for table `drivers`
--
ALTER TABLE `drivers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `IDX_57d866371f392f459cd9ee46f6` (`userId`),
  ADD UNIQUE KEY `IDX_b97a5a68c766d2d1ec25e6a85b` (`phone`),
  ADD UNIQUE KEY `IDX_754b3d50a8cc64f7ad5c24f62b` (`licenseNumber`),
  ADD UNIQUE KEY `REL_57d866371f392f459cd9ee46f6` (`userId`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `IDX_e979c43b9a5f2bcfb69ee795a6` (`rideId`),
  ADD UNIQUE KEY `REL_e979c43b9a5f2bcfb69ee795a6` (`rideId`);

--
-- Indexes for table `rides`
--
ALTER TABLE `rides`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK_b9ddf043eacd294d3b3b73c6195` (`customerId`),
  ADD KEY `IDX_5033f2353411e9914122c0eb52` (`driverId`,`status`),
  ADD KEY `FK_75e480e353cb430ffbb664bbb07` (`vehicleId`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `IDX_97672ac88f789774dd47f7c8be` (`email`);

--
-- Indexes for table `vehicles`
--
ALTER TABLE `vehicles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `IDX_66ea96381a7a7ceb35c72f3662` (`plateNumber`),
  ADD KEY `FK_28d7607488252336b22511e9e80` (`driverId`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `drivers`
--
ALTER TABLE `drivers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `rides`
--
ALTER TABLE `rides`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `vehicles`
--
ALTER TABLE `vehicles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `FK_b8512aa9cef03d90ed5744c94d7` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON UPDATE NO ACTION;

--
-- Constraints for table `drivers`
--
ALTER TABLE `drivers`
  ADD CONSTRAINT `FK_57d866371f392f459cd9ee46f6a` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON UPDATE NO ACTION;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `FK_e979c43b9a5f2bcfb69ee795a6a` FOREIGN KEY (`rideId`) REFERENCES `rides` (`id`) ON UPDATE NO ACTION;

--
-- Constraints for table `rides`
--
ALTER TABLE `rides`
  ADD CONSTRAINT `FK_0adda088d567495e71d21b6c691` FOREIGN KEY (`driverId`) REFERENCES `drivers` (`id`) ON UPDATE NO ACTION,
  ADD CONSTRAINT `FK_75e480e353cb430ffbb664bbb07` FOREIGN KEY (`vehicleId`) REFERENCES `vehicles` (`id`) ON UPDATE NO ACTION,
  ADD CONSTRAINT `FK_b9ddf043eacd294d3b3b73c6195` FOREIGN KEY (`customerId`) REFERENCES `customers` (`id`) ON UPDATE NO ACTION;

--
-- Constraints for table `vehicles`
--
ALTER TABLE `vehicles`
  ADD CONSTRAINT `FK_28d7607488252336b22511e9e80` FOREIGN KEY (`driverId`) REFERENCES `drivers` (`id`) ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
