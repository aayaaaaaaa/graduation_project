-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: 03 أغسطس 2025 الساعة 18:18
-- إصدار الخادم: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `users_db`
--

-- --------------------------------------------------------

--
-- بنية الجدول `article`
--

CREATE TABLE `article` (
  `article_id` int(11) NOT NULL,
  `title` varchar(45) NOT NULL,
  `content` varchar(4500) NOT NULL,
  `image_url` varchar(450) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `article`
--

INSERT INTO `article` (`article_id`, `title`, `content`, `image_url`) VALUES
(1, 'الجرائم المستحدثة في ظل التطور التكنولوجي', 'يصعب وضع مصطلح جامع للجرائم المستحدثة نظراً لحداثة هذه النوعية من الجرائم وعدم التعرف الكامل على صورها وأشكالها. هذا الأمر أدى إلى وجود اختلافات في التعريفات التي تناولها الفقهاء والباحثون في هذا المجال. فقد قام الفقهاء والباحثون بمحاولات لتعريف هذه النوعية من الجرائم، وذلك من خلال التفرقة بين الجرائم التقليدية والجرائم المستحدثة. فقد قيل إن الجرائم التقليدية هي تلك الجرائم المتعارف عليها قانوناً، أو هي التي يقرر المشرع لها عقوبة، وذلك بسبب مساسه', 'assets\\i3.jpg'),
(2, 'الحـيازة في القـانـون المـدني', 'الحيازة لغةً تعني الجمعُ والضم، فيقال: حازَ المال حوزاً وحيازةً واحتازه احتيازاً أي قبضه وتملكه، بالتالي فإنّ كل من قبض شيئاً او استولى عليه يقال أنه قد حازه.\r\n\r\nأمّا اصطلاحاً: الوضع المادي على الشيء قرينة على الملكية، وهو الغالب في التطبيق العملي ، إلّا أنّه لا يفيدُ بالملكية دائماً، كما في حالة الحائز العرضي (كالمستأجر)، الذي يضع يده على الشيء، ولكن لحساب الغير وليس لحساب نفسه.\r\n\r\nوعرّفها المشرع أيضاً بأنها سيطرة شخص بنفسه أو بواسطة غيره على شيء مادي، يظهر عليه بمظهر المالك أو صاحب حق يباشر عليه الأعمال التي يباشرها صاحب الحق.\r\n\r\nكما تعرّف أيضاً بامتلاك شخص أو جهة لشيء مادي سواء كان عقاراً أو منقولاً مع إمكانية السيطرة عليه والاستفادة منه وقد تكون الحيازة مباشرة، كما في حال احتفاظ الشخص بمفتاح منزله وسكنه فيه، أو غير مباشرة كأن يؤجر المنزل لشخص آخر ويظل مالكاً له دون إشغال فعلي.', 'assets\\i4.jpg');

-- --------------------------------------------------------

--
-- بنية الجدول `authorizations`
--

CREATE TABLE `authorizations` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `lawyer_id` int(11) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `case_description` text DEFAULT NULL,
  `payment_method` varchar(100) DEFAULT NULL,
  `payment_amount` decimal(10,2) DEFAULT NULL,
  `transaction_number` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `a_status` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `inquiries`
--

CREATE TABLE `inquiries` (
  `id` int(11) NOT NULL,
  `lawyer_id` int(11) DEFAULT NULL,
  `user_name` varchar(255) DEFAULT NULL,
  `user_email` varchar(255) DEFAULT NULL,
  `inquiry` text DEFAULT NULL,
  `reply` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `i_status` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `inquiries`
--

INSERT INTO `inquiries` (`id`, `lawyer_id`, `user_name`, `user_email`, `inquiry`, `reply`, `created_at`, `i_status`) VALUES
(1, 3, 'hasan', 'hasan@gmail.com', 'sfsdgsd', 'kjhgjgv', '2025-06-10 07:26:49', 'done'),
(2, 3, 'hasan', 'hasan@gmail.com', 'www', NULL, '2025-08-01 15:22:01', 'waiting'),
(3, 3, 'soso soso', 'hasan@gmail.com', 'www', NULL, '2025-08-01 15:28:23', 'waiting'),
(4, 3, 'soso soso', 'sarah@gmail.com', 'www', NULL, '2025-08-01 15:38:44', 'waiting'),
(5, 3, 'soso soso', 'sarah@gmail.com', 'www2', NULL, '2025-08-01 17:00:58', 'waiting'),
(6, 3, 'soso soso', 'sarah@gmail.com', 'www2', 'لم يتم الرد', '2025-08-01 17:01:57', 'waiting');

-- --------------------------------------------------------

--
-- بنية الجدول `lawyers`
--

CREATE TABLE `lawyers` (
  `id` int(11) NOT NULL,
  `image_url` varchar(45) DEFAULT NULL,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `mobile` varchar(45) NOT NULL,
  `email` varchar(45) NOT NULL,
  `password` varchar(45) NOT NULL,
  `specialty` varchar(45) NOT NULL,
  `N_id` int(11) NOT NULL,
  `rate` double NOT NULL,
  `num_of_cases` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `lawyers`
--

INSERT INTO `lawyers` (`id`, `image_url`, `first_name`, `last_name`, `mobile`, `email`, `password`, `specialty`, `N_id`, `rate`, `num_of_cases`) VALUES
(3, 'assets/1.jpeg', 'aya', 'wahbeh', '1234567895', 'aya@gmail.com', '987654321', 'economic', 8596, 4, 6),
(4, 'assets/1.jpeg', 'alia', 'aya', '984525877', 'alia@gmail.com', '123456789', 'civilian', 78541, 3, 4),
(5, 'assets/1.jpeg', 'asmar', 'asmar', '098756324', 'asmar@gmail.com', '987654321', 'civilian', 0, 2, 2),
(6, 'assets/1.jpeg', 'ayham', 'qanadeel', '098563254', 'ayham@gmail.com', '987654321', '', 0, 0, 0);

-- --------------------------------------------------------

--
-- بنية الجدول `lawyers_accounts`
--

CREATE TABLE `lawyers_accounts` (
  `id` int(11) NOT NULL,
  `lawyer_id` int(11) NOT NULL,
  `account_name` varchar(255) NOT NULL,
  `balance` decimal(12,2) DEFAULT 0.00,
  `account_number` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `lawyers_accounts`
--

INSERT INTO `lawyers_accounts` (`id`, `lawyer_id`, `account_name`, `balance`, `account_number`, `created_at`) VALUES
(1, 3, 'سيرياتيل كاش', 0.00, '09876788', '2025-07-04 19:39:14'),
(2, 3, 'بيمو', 100000.00, '6584111220', '2025-07-04 19:39:57');

-- --------------------------------------------------------

--
-- بنية الجدول `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `mobile` varchar(15) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `email`, `mobile`, `password`) VALUES
(1, 'hasan', 'hasan', 'hasan@gmail.com', '0991022263', '$2y$10$MNsGN1nBb9QIzNckpQ7R8u9FbIiG9228nk1CmBrx3vdQvXSCKH1qe'),
(2, 'laeth', 'laeth', 'laeth@gmail.com', '1234567890', '$2y$10$6kYJGcOgrBUaNysDrpOSI.YYYLjC.ABPsEeHT9fpaQNIvoi/Co.a.'),
(3, 'soso', 'soso', 'sarah@gmail.com', '7896541231', '123456789');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `article`
--
ALTER TABLE `article`
  ADD PRIMARY KEY (`article_id`);

--
-- Indexes for table `authorizations`
--
ALTER TABLE `authorizations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `lawyer_id` (`lawyer_id`);

--
-- Indexes for table `inquiries`
--
ALTER TABLE `inquiries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lawyers`
--
ALTER TABLE `lawyers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lawyers_accounts`
--
ALTER TABLE `lawyers_accounts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `lawyer_id` (`lawyer_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `article`
--
ALTER TABLE `article`
  MODIFY `article_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `authorizations`
--
ALTER TABLE `authorizations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `inquiries`
--
ALTER TABLE `inquiries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `lawyers`
--
ALTER TABLE `lawyers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `lawyers_accounts`
--
ALTER TABLE `lawyers_accounts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- قيود الجداول المُلقاة.
--

--
-- قيود الجداول `authorizations`
--
ALTER TABLE `authorizations`
  ADD CONSTRAINT `authorizations_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `authorizations_ibfk_2` FOREIGN KEY (`lawyer_id`) REFERENCES `lawyers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- قيود الجداول `lawyers_accounts`
--
ALTER TABLE `lawyers_accounts`
  ADD CONSTRAINT `lawyers_accounts_ibfk_1` FOREIGN KEY (`lawyer_id`) REFERENCES `lawyers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
