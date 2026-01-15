-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               5.7.33 - MySQL Community Server (GPL)
-- Server OS:                    Win64
-- HeidiSQL Version:             11.2.0.6213
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for perguruan_tinggi
CREATE DATABASE IF NOT EXISTS `perguruan_tinggi` /*!40100 DEFAULT CHARACTER SET latin1 */;
USE `perguruan_tinggi`;

-- Dumping structure for table perguruan_tinggi.alumni
CREATE TABLE IF NOT EXISTS `alumni` (
  `nim` varchar(10) NOT NULL,
  `nm_alumni` varchar(50) DEFAULT NULL,
  `prodi` varchar(50) DEFAULT NULL,
  `tmpt_lahir` varchar(50) DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `alamat` text,
  `no_hp` varchar(15) DEFAULT NULL,
  `thn_lulus` int(11) DEFAULT NULL,
  PRIMARY KEY (`nim`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Dumping data for table perguruan_tinggi.alumni: ~7 rows (approximately)
/*!40000 ALTER TABLE `alumni` DISABLE KEYS */;
INSERT INTO `alumni` (`nim`, `nm_alumni`, `prodi`, `tmpt_lahir`, `tgl_lahir`, `alamat`, `no_hp`, `thn_lulus`) VALUES
	('0911500142', 'Trihandoko', 'Teknik Informatika', 'Jebus', '2000-06-06', 'Jl. Depati Amir', '0812000006', 2022),
	('1011500096', 'Eza Budi Perkasa', 'Teknik Informatika', 'Muntok', '2000-12-12', 'Jl. Ahmad Yani', '0812000003', 2022),
	('1022300001', 'Septiawan', 'Manajemen Informatika', 'Toboali', '2002-01-01', 'Jl. Mayor Syafrie', '0812000005', 2024),
	('1111510082', 'Yura Johansen', 'Teknik Informatika', 'Pangkalpinang', '2001-11-20', 'Jl. Mentok', '0812000007', 2023),
	('1122121', 'wrew', 'Teknik Informatika', 'jln', '1997-01-14', '111111n', '2111', 2122),
	('1222501272', 'Annisa Melati', 'Sistem Informasi', 'Pangkalpinang', '2001-05-20', 'Jl. Merdeka No. 1', '0812000001', 2023),
	('1444300025', 'Berliana Hertianti', 'Sistem Informasi', 'Sungailiat', '2001-08-17', 'Jl. Sudirman No. 45', '0812000002', 2023);
/*!40000 ALTER TABLE `alumni` ENABLE KEYS */;

/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
