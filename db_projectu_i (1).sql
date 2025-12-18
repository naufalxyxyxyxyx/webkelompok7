-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 18, 2025 at 06:02 AM
-- Server version: 8.0.41
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_projectu_i`
--

-- --------------------------------------------------------

--
-- Table structure for table `order_detail`
--

CREATE TABLE `order_detail` (
  `id_detail` int NOT NULL,
  `id_pesanan` int DEFAULT NULL,
  `id_produk` int DEFAULT NULL,
  `nama_produk` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `jumlah` int DEFAULT NULL,
  `harga` decimal(10,2) DEFAULT NULL,
  `subtotal` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_detail`
--

INSERT INTO `order_detail` (`id_detail`, `id_pesanan`, `id_produk`, `nama_produk`, `jumlah`, `harga`, `subtotal`) VALUES
(10, 28, 7, 'Two Way Cake Glad2Glow', 1, 89000.00, 89000),
(11, 29, 6, 'Foundation Maybelline', 1, 175000.00, 175000);

-- --------------------------------------------------------

--
-- Table structure for table `pesanan`
--

CREATE TABLE `pesanan` (
  `id_pesanan` int NOT NULL,
  `id_user` int NOT NULL,
  `total` int NOT NULL,
  `tanggal` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `status` varchar(30) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Proses'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pesanan`
--

INSERT INTO `pesanan` (`id_pesanan`, `id_user`, `total`, `tanggal`, `status`) VALUES
(28, 16, 89000, '2025-12-18 01:19:27', 'Proses'),
(29, 22, 175000, '2025-12-18 01:29:49', 'Proses');

-- --------------------------------------------------------

--
-- Table structure for table `produk`
--

CREATE TABLE `produk` (
  `id_produk` int NOT NULL,
  `nama_produk` varchar(150) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `harga` int DEFAULT NULL,
  `gambar` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `kategori` enum('Makeup','Skincare') COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `produk`
--

INSERT INTO `produk` (`id_produk`, `nama_produk`, `harga`, `gambar`, `kategori`) VALUES
(5, 'Lipstick Matte Maybelline', 140000, 'lipstick.jpg', 'Makeup'),
(6, 'Foundation Maybelline', 175000, 'foundation.jpg', 'Makeup'),
(7, 'Two Way Cake Glad2Glow', 89000, 'TWC.jpg', 'Makeup'),
(8, 'Blush On Barrenblis', 70000, 'blushon.jpg', 'Makeup'),
(9, 'Mascara Maybelline', 100000, 'mascara.jpg', 'Makeup'),
(10, 'Eyeliner Dior', 429000, 'eyeliner.jpg', 'Makeup'),
(11, 'Toner CosRX', 200000, 'toner.jpg', 'Skincare'),
(12, 'Serum Anua', 300000, 'serum.jpg', 'Skincare'),
(13, 'Moisturizer Skintific', 125000, 'moist.jpg', 'Skincare'),
(14, 'Face Wash Skintific', 139000, 'fw.jpg', 'Skincare'),
(15, 'Sunscreen Facetology', 90000, 'sunscreen.jpg', 'Skincare'),
(16, 'Masker Glad2Glow', 30000, 'masker.jpg', 'Skincare');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id_user` int NOT NULL,
  `photo` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `role` enum('admin','user') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id_user`, `photo`, `email`, `username`, `password`, `role`) VALUES
(3, '', 'anin@gmail.com', 'ninin', '$2y$10$xrlIgYHk1YP6wWnbKOHZYOOFqix8lJWkCxE2P.u.jmA', 'user'),
(4, '', 'kkkkkkkk@gmail.com', 'NNN', '$2y$10$lUWltpQ6/jJRJWBJSfja5ey3uahXKGw0xrX31CV7dKS', 'user'),
(7, '', 'azizahidayah13@gmail.com', 'azizah', '$2y$10$poXUCdUmFOL958J4fUQr2OCrx.0Wfz55RhpjerEuDW6', 'user'),
(9, '', 'anin@gmail.com', 'anine', '$2y$10$kmUII0daupc/JlZx1h3/qOtu/99D0wQByH8wC7QMkMg', 'user'),
(10, '', 'isnayabelummandi@gmail.com', 'naya', '$2y$10$E9QrHgFUS9EKkspa6sWkDOf9N6r3NdlDkgEP1w7OWR6', 'user'),
(11, '', 'dianwwgwgw@gmail.com', 'sekar', '$2y$10$PDZvTKTla2LnSg3TFWF2vOtbp/2l/wXNBzhp5RF9gi6', 'user'),
(12, '', 'nayacantik@gmail.com', 'naya', '$2y$10$oK//q4WAu1ScYpxXEAX0z.Xqpp1ABsTFLjaayRORj07', 'user'),
(14, '', 'aaaaaaaaaaaaa@gmail.com', 'addin', '$2y$10$UJGURuT599ClEp6lfJHNi..AfzZOhb8anEXNWPhexik7ouKnDCdVq', 'user'),
(15, '', 'aziahhjxnhks@gmail.com', 'zozo', '$2y$10$WghrbVPr5WiRa2rrphAwy.x4BtwX46SVy2TZaLhBvfiSMthSlbxpG', 'user'),
(16, 'zize_1766017516_WhatsApp Image 2025-12-18 at 07.23.06_a3944341.jpg', 'azizseee@gmail.com', 'zize', '$2y$10$yYuUika5rJisVbKh4V46EuzdKZrZ5xSHNRRIfe7hstXd7uonBdyUq', 'user'),
(17, '', 'azizah12@gmail.com', 'azizah', '$2y$10$KGiMxeVPk6KHzKgXY88DpOAjoi5SVn.pEzWmai.yqKLNtVoJkaL9G', 'user'),
(18, 'azizaaa_1765952048_pp kucing.jpg', 'azizahhhh12@gmail.com', 'azizaaa', '$2y$10$GydYZx54iVESVzz77jnnhOMIEdAtdMLShthbOj8Vo4xjMCIR9lG02', 'user'),
(19, '', 'admin@gmail.com', 'admin', '$2y$10$RshfG6srJxsDDo5TbF1WF.kWMBDbdDUsxDu0H4PGRpLiLFtKjl3X2', 'admin'),
(20, '', 'azizahidayah13@gmail.com', 'azizahhh', '$2y$10$dp6xGzykjB0B2ESLvz.z2eNDgIlXqaD9nh3XS/YqKI.ATwZ1cVr/O', 'user'),
(21, '', 'azizahidayah13@gmail.com', 'zozo', '$2y$10$2hyLhWMAz3NhUmBljR6LkONbl8U/9ElY9U1SDkcPt14gbRnWxi136', 'user'),
(22, 'Naufal _1766021365_WIN_20251218_08_29_00_Pro.jpg', 'naufal123@gmail.com', 'Naufal ', '$2y$10$LpziVKRQxOKc17/sQ7kOK.0UDIXFKuPIJ3ETGsIGW9lvqYDTAX/vm', 'user');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `order_detail`
--
ALTER TABLE `order_detail`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `id_order` (`id_pesanan`);

--
-- Indexes for table `pesanan`
--
ALTER TABLE `pesanan`
  ADD PRIMARY KEY (`id_pesanan`);

--
-- Indexes for table `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id_produk`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `order_detail`
--
ALTER TABLE `order_detail`
  MODIFY `id_detail` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `pesanan`
--
ALTER TABLE `pesanan`
  MODIFY `id_pesanan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `produk`
--
ALTER TABLE `produk`
  MODIFY `id_produk` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
