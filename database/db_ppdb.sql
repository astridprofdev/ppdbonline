-- phpMyAdmin SQL Dump
-- version 3.3.9
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Apr 19, 2026 at 05:50 AM
-- Server version: 5.5.8
-- PHP Version: 5.3.5

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `db_ppdb`
--
CREATE DATABASE `db_ppdb` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `db_ppdb`;

-- --------------------------------------------------------

--
-- Table structure for table `ppdb_adm_siswa`
--

CREATE TABLE IF NOT EXISTS `ppdb_adm_siswa` (
  `adm_id` int(11) NOT NULL AUTO_INCREMENT,
  `no_peserta` bigint(11) NOT NULL,
  `nama` varchar(50) COLLATE latin1_general_ci NOT NULL,
  `nisn` bigint(10) NOT NULL,
  `asal_skl` varchar(50) COLLATE latin1_general_ci NOT NULL,
  `email` varchar(50) COLLATE latin1_general_ci NOT NULL,
  `password` varchar(255) COLLATE latin1_general_ci DEFAULT NULL,
  `pass_view` varchar(50) COLLATE latin1_general_ci NOT NULL,
  `tgl_daftar` date DEFAULT NULL,
  `status` int(11) NOT NULL,
  `sts_verifikasi` int(11) NOT NULL DEFAULT '0',
  `sts_seleksi` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`adm_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci AUTO_INCREMENT=19 ;

--
-- Dumping data for table `ppdb_adm_siswa`
--

INSERT INTO `ppdb_adm_siswa` (`adm_id`, `no_peserta`, `nama`, `nisn`, `asal_skl`, `email`, `password`, `pass_view`, `tgl_daftar`, `status`, `sts_verifikasi`, `sts_seleksi`) VALUES
(1, 201204001, 'Wibowo Asmoro', 1234567899, 'SD Pajajaran 2', 'up2u.hack@yahoo.com', 'c970a080f0a0b344ef0385c5844fdb8a', 'yz012', '2012-04-17', 0, 1, 0),
(2, 201204002, 'Ainur Rofiq', 1233465789, 'SDN 12 Bandung', 'fxcs@yahoo.com', '992a6d18b2a148cf20d9014c3524aa11', '34567', '2012-04-17', 0, 1, 1),
(9, 201204004, 'Avika Mawar', 2157485264, 'SDN 6 Bandung', 'avika@gmail.com', '65fb0544e2bdfceda0dabe46ed51f61e', 'gIXkU', '2012-04-22', 0, 0, 0),
(10, 201205005, 'Wini Putri', 2589663212, 'SD Swasta bunga bangsa', 'wini@yahoo.com', '53d08bfd95c72737097cfd6f8959aab1', 'vO6Bh', '2012-05-26', 1, 1, 0),
(11, 201209005, 'Sarwo Prayitno', 1234567890, 'SDN Pasundan 6', 'up2u.hack@yahoo.com', '20bc43214fb501f76ddec99e197e3e63', 'nfrep', '2012-09-18', 1, 0, 0),
(12, 201209006, 'Andika Pratama', 2342354567, 'SDN 1 Bandung', 'andika@gmail.com', 'd42013b09af8814b229dbfc7570c718e', 'BGVxI', '2012-09-19', 0, 0, 0),
(13, 201302007, 'Genta Rahmat', 1234567865, 'SDN Bunga Bangsa', 'gentarahmat@gmail.com', '0727b0a22f6475ae42b0a198215c6e6a', '7ULFV', '2013-02-27', 0, 0, 0),
(14, 201606008, 'bambang supriadi', 9961354498, 'SD 13 DEPOK', 'bambanksupriadi@gmail.com', 'a94679024d2cbbf63564758b38b570e0', 'xkRtB', '2016-06-10', 0, 0, 0),
(15, 201606009, 'm jabal tursina', 9996123456, 'SDN 90 Jakarta', 'jabaltursina@gmail.com', 'f07cdb2d3c064fa3e8fc509fdd441d39', '5dhLG', '2016-06-11', 1, 0, 0),
(16, 201606010, 'amirul wahid', 9992839212, 'SDN 1 padang', 'aimiraraa@gmail.com', '56ddfaa31081be5dba0be078bf0ae94f', 'z13Gm', '2016-06-11', 0, 0, 0),
(18, 202604011, 'suga', 1234567893, 'SDN Jakarta', 'suga@gmail.com', '99edcbdf481c635117d84269273cc0f4', 'cW0f8', '2026-04-19', 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `ppdb_admin`
--

CREATE TABLE IF NOT EXISTS `ppdb_admin` (
  `admin_id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(40) COLLATE latin1_general_ci NOT NULL,
  `password` varchar(255) COLLATE latin1_general_ci NOT NULL,
  `name` int(11) NOT NULL,
  `alamat` varchar(100) COLLATE latin1_general_ci NOT NULL,
  `last_login` datetime NOT NULL,
  `islogin` int(11) NOT NULL,
  `isenable` int(11) NOT NULL,
  PRIMARY KEY (`admin_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci AUTO_INCREMENT=26 ;

--
-- Dumping data for table `ppdb_admin`
--

INSERT INTO `ppdb_admin` (`admin_id`, `username`, `password`, `name`, `alamat`, `last_login`, `islogin`, `isenable`) VALUES
(1, 'admin', '21232f297a57a5a743894a0e4a801fc3', 0, 'Siantar', '2026-04-19 10:49:31', 0, 1),
(22, 'astrid', '8ce5b08166e3a739b438bb5f541c18dc', 1, 'pematang siantar', '2012-05-26 23:15:24', 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `ppdb_bind`
--

CREATE TABLE IF NOT EXISTS `ppdb_bind` (
  `bind_id` int(11) NOT NULL AUTO_INCREMENT,
  `nisn` bigint(10) NOT NULL DEFAULT '0',
  `sem_1` int(3) DEFAULT NULL,
  `sem_2` int(3) DEFAULT NULL,
  `sem_3` int(3) DEFAULT NULL,
  `sem_4` int(3) DEFAULT NULL,
  `sem_5` int(3) DEFAULT NULL,
  `rata_rata` int(3) DEFAULT NULL,
  `sts_bind` int(11) DEFAULT NULL,
  PRIMARY KEY (`bind_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci AUTO_INCREMENT=19 ;

--
-- Dumping data for table `ppdb_bind`
--

INSERT INTO `ppdb_bind` (`bind_id`, `nisn`, `sem_1`, `sem_2`, `sem_3`, `sem_4`, `sem_5`, `rata_rata`, `sts_bind`) VALUES
(1, 1234567899, 100, 81, 76, 77, 77, 82, 1),
(2, 1233465789, 76, 77, 84, 88, 88, 83, 1),
(9, 2157485264, 77, 88, 88, 76, 76, 81, 1),
(10, 2589663212, 85, 88, 81, 89, 78, 84, 1),
(11, 1234567890, 88, 77, 84, 90, 78, 80, 1),
(12, 2342354567, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(13, 1234567865, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(14, 9961354498, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(15, 9996123456, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(16, 9992839212, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(17, 122393122, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(18, 1234567893, 80, 90, 90, 90, 90, 88, 1);

-- --------------------------------------------------------

--
-- Table structure for table `ppdb_bing`
--

CREATE TABLE IF NOT EXISTS `ppdb_bing` (
  `bing_id` int(11) NOT NULL AUTO_INCREMENT,
  `nisn` bigint(10) NOT NULL,
  `sem_1` int(3) DEFAULT NULL,
  `sem_2` int(3) DEFAULT NULL,
  `sem_3` int(3) DEFAULT NULL,
  `sem_4` int(3) DEFAULT NULL,
  `sem_5` int(3) DEFAULT NULL,
  `rata_rata` int(3) DEFAULT NULL,
  `sts_bing` int(11) DEFAULT NULL,
  PRIMARY KEY (`bing_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci AUTO_INCREMENT=19 ;

--
-- Dumping data for table `ppdb_bing`
--

INSERT INTO `ppdb_bing` (`bing_id`, `nisn`, `sem_1`, `sem_2`, `sem_3`, `sem_4`, `sem_5`, `rata_rata`, `sts_bing`) VALUES
(1, 1234567899, 85, 86, 84, 82, 77, 83, 1),
(2, 1233465789, 76, 76, 84, 80, 87, 81, 1),
(9, 2157485264, 75, 80, 80, 95, 100, 86, 1),
(10, 2589663212, 75, 86, 77, 80, 82, 80, 1),
(11, 1234567890, NULL, NULL, NULL, NULL, NULL, 85, 1),
(12, 2342354567, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(13, 1234567865, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(14, 9961354498, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(15, 9996123456, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(16, 9992839212, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(17, 122393122, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(18, 1234567893, 90, 90, 90, 90, 90, 90, 1);

-- --------------------------------------------------------

--
-- Table structure for table `ppdb_biodata`
--

CREATE TABLE IF NOT EXISTS `ppdb_biodata` (
  `bio_id` int(11) NOT NULL AUTO_INCREMENT,
  `nisn` bigint(10) NOT NULL,
  `nm_siswa` varchar(50) COLLATE latin1_general_ci DEFAULT NULL,
  `tmp_lahir` varchar(50) COLLATE latin1_general_ci DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `jns_kelamin` varchar(15) COLLATE latin1_general_ci DEFAULT NULL,
  `agama` varchar(20) COLLATE latin1_general_ci DEFAULT NULL,
  `ank_ke` int(11) DEFAULT NULL,
  `jml_saudara` int(11) DEFAULT NULL,
  `sts_siswa` varchar(25) COLLATE latin1_general_ci DEFAULT NULL,
  `hp_siswa` varchar(15) COLLATE latin1_general_ci DEFAULT NULL,
  `almt_siswa` varchar(255) COLLATE latin1_general_ci DEFAULT NULL,
  `tmpt_siswa` varchar(30) COLLATE latin1_general_ci DEFAULT NULL,
  `kendaraan` varchar(25) COLLATE latin1_general_ci DEFAULT NULL,
  `brt_badan` int(11) DEFAULT NULL,
  `tgi_badan` int(11) DEFAULT NULL,
  `gol_darah` varchar(2) COLLATE latin1_general_ci DEFAULT NULL,
  `asl_sekolah` varchar(50) COLLATE latin1_general_ci DEFAULT NULL,
  `almt_sekolah` varchar(255) COLLATE latin1_general_ci DEFAULT NULL,
  `kpl_sekolah` varchar(50) COLLATE latin1_general_ci DEFAULT NULL,
  `asl_kls_smp` varchar(5) COLLATE latin1_general_ci DEFAULT NULL,
  `tlp_skl` varchar(15) COLLATE latin1_general_ci DEFAULT NULL,
  `nm_ayah` varchar(50) COLLATE latin1_general_ci DEFAULT NULL,
  `nm_ibu` varchar(50) COLLATE latin1_general_ci DEFAULT NULL,
  `almt_ortu` varchar(255) COLLATE latin1_general_ci DEFAULT NULL,
  `hp_ortu` varchar(15) COLLATE latin1_general_ci DEFAULT NULL,
  `kerja_ayah` varchar(30) COLLATE latin1_general_ci DEFAULT NULL,
  `kerja_ibu` varchar(30) COLLATE latin1_general_ci DEFAULT NULL,
  `hasil_ortu` varchar(35) COLLATE latin1_general_ci DEFAULT NULL,
  `tgung_biaya` varchar(30) COLLATE latin1_general_ci DEFAULT NULL,
  `sts_bio` int(11) DEFAULT NULL,
  PRIMARY KEY (`bio_id`),
  UNIQUE KEY `nisn` (`nisn`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci AUTO_INCREMENT=19 ;

--
-- Dumping data for table `ppdb_biodata`
--

INSERT INTO `ppdb_biodata` (`bio_id`, `nisn`, `nm_siswa`, `tmp_lahir`, `tgl_lahir`, `jns_kelamin`, `agama`, `ank_ke`, `jml_saudara`, `sts_siswa`, `hp_siswa`, `almt_siswa`, `tmpt_siswa`, `kendaraan`, `brt_badan`, `tgi_badan`, `gol_darah`, `asl_sekolah`, `almt_sekolah`, `kpl_sekolah`, `asl_kls_smp`, `tlp_skl`, `nm_ayah`, `nm_ibu`, `almt_ortu`, `hp_ortu`, `kerja_ayah`, `kerja_ibu`, `hasil_ortu`, `tgung_biaya`, `sts_bio`) VALUES
(1, 1234567899, 'Wibowo Asmoro', 'Bandung', '1985-05-14', 'Pria', 'islam', 5, 5, 'Kandung', '081235488995', 'Jl. Reuma', 'Orang Tua', 'Mobil', 50, 165, 'A', 'SD Pajajaran 2', 'Jl. Sumatera', 'Upin Supini', '3 c', '0222578656', 'xxxx', 'yyyy', 'Jl. Reuma', '056318998532', 'Pensiun', 'IRT', '20000000', 'Orang Tua', 1),
(2, 1233465789, 'Ainur Rofiq', 'Bandung', '1984-02-11', 'Pria', 'islam', 5, 5, 'Kandung', '023265989826', 'Jl Antapani No. 21 Bandung', 'Orang Tua', 'Mobil', 70, 170, 'A', 'SDN 12 Bandung', 'Jl. Cikutra No. 1 Bandung', 'Akhmad Anshari', '3 F', '0225423453', 'Muhammad Rofiq', 'Siti Rufaidah', 'Jl. Antapani', '021654684321', 'Swasta', 'Ibu Rumah Tangga', '1500000', 'Orang Tua', 1),
(9, 2157485264, 'Avika Mawar', 'Bandung', '1985-08-07', 'Wanita', 'islam', 1, 1, 'Kandung', '078567575675', 'jl. jeruk purut', 'orang tua', 'Mobil', 45, 160, 'A', 'SDN 6 Bandung', 'Jl. apel mangga', 'FFFFFFFFFFFF', '3 c', '0224536563', 'GGGGGGGG', 'HHHHHHHHH', 'jl. jeruk purut', '067564634634', 'swasta', 'irt', '2500000', 'orang tua', 1),
(10, 2589663212, 'Wina Putri', 'Bandung', '1994-05-15', 'Wanita', 'islam', 5, 5, 'kandung', '083823131321', 'jl. bengkok', 'orang tua', 'angkot', 45, 155, 'a', 'SD Swasta bunga bangsa', 'jl. dago bengkok no 3', 'h. endang robes', '3 d', '0222586545', 'xxxxxx', 'yyyyyy', 'jl. bengkok', '021654542152', 'sdfsfsfsfsfsdf', 'dfgdgdgdgdg', '5646464646', 'ghfhfhfgh', 1),
(11, 1234567890, 'Sarwo Prayitno', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'SDN Pasundan 6', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(12, 2342354567, 'Andika Pratama', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'SDN 1 Bandung', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(13, 1234567865, 'Genta Rahmat', 'Bandung', '1994-02-15', 'Pria', 'islam', 2, 3, 'kandung', '08329780901', 'Jl. Sudirman No. 5 Bandung', 'Orang Tua', 'sepeda', 50, 170, 'ab', 'SDN Bunga Bangsa', 'Jl. KS. Tubun No. 71', 'Rudy Wiwaha', '3 C', '0225550940', 'Edy Prayitno', 'Susilawati', 'Jl. Sudirman No. 5', '08346763781', 'Wiraswasta', 'Ibu Rumah Tangga', '1000000', 'Orang Tua', 1),
(14, 9961354498, 'bambang supriadi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'SD 13 DEPOK', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(15, 9996123456, 'm jabal tursina', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'SDN 90 Jakarta', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(16, 9992839212, 'amirul wahid', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'SDN 1 padang', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(18, 1234567893, 'suga', 'medan', '1996-03-05', 'Pria', 'islam', 2, 4, 'kandung', '12345678976', 'medan', 'nenek', 'motor', 20, 156, 'a', 'SDN Jakarta', 'jakarta', 'udin', 'C3', '1234567897', 'ucok', 'lisa', 'medan', '12345678942', 'karyawan', 'irt', '10000000', '7000000', 1);

-- --------------------------------------------------------

--
-- Table structure for table `ppdb_info`
--

CREATE TABLE IF NOT EXISTS `ppdb_info` (
  `info_id` int(11) NOT NULL AUTO_INCREMENT,
  `info` text COLLATE latin1_general_ci NOT NULL,
  `aktif` int(11) NOT NULL,
  PRIMARY KEY (`info_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci AUTO_INCREMENT=2 ;

--
-- Dumping data for table `ppdb_info`
--

INSERT INTO `ppdb_info` (`info_id`, `info`, `aktif`) VALUES
(1, 'Penerimaan Peserta Didik Baru SMP TAMAN SISWA SUGARANG BAYU Tahun Ajaran 2026/2027 Telah Dimulai.', 1);

-- --------------------------------------------------------

--
-- Table structure for table `ppdb_ipa`
--

CREATE TABLE IF NOT EXISTS `ppdb_ipa` (
  `ipa_id` int(11) NOT NULL AUTO_INCREMENT,
  `nisn` bigint(10) NOT NULL,
  `sem_1` int(3) DEFAULT NULL,
  `sem_2` int(3) DEFAULT NULL,
  `sem_3` int(3) DEFAULT NULL,
  `sem_4` int(3) DEFAULT NULL,
  `sem_5` int(3) DEFAULT NULL,
  `rata_rata` int(3) DEFAULT NULL,
  `sts_ipa` int(11) NOT NULL,
  PRIMARY KEY (`ipa_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci AUTO_INCREMENT=19 ;

--
-- Dumping data for table `ppdb_ipa`
--

INSERT INTO `ppdb_ipa` (`ipa_id`, `nisn`, `sem_1`, `sem_2`, `sem_3`, `sem_4`, `sem_5`, `rata_rata`, `sts_ipa`) VALUES
(1, 1234567899, 76, 82, 86, 77, 84, 81, 1),
(2, 1233465789, 80, 82, 79, 87, 76, 81, 1),
(9, 2157485264, 80, 80, 80, 80, 80, 80, 1),
(10, 2589663212, 82, 82, 80, 76, 77, 79, 1),
(11, 1234567890, NULL, NULL, NULL, NULL, NULL, 78, 1),
(12, 2342354567, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(13, 1234567865, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(14, 9961354498, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(15, 9996123456, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(16, 9992839212, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(17, 122393122, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(18, 1234567893, 90, 90, 90, 90, 90, 90, 1);

-- --------------------------------------------------------

--
-- Table structure for table `ppdb_ips`
--

CREATE TABLE IF NOT EXISTS `ppdb_ips` (
  `ips_id` int(11) NOT NULL AUTO_INCREMENT,
  `nisn` bigint(10) NOT NULL,
  `sem_1` int(3) DEFAULT NULL,
  `sem_2` int(3) DEFAULT NULL,
  `sem_3` int(3) DEFAULT NULL,
  `sem_4` int(3) DEFAULT NULL,
  `sem_5` int(3) DEFAULT NULL,
  `rata_rata` int(3) DEFAULT NULL,
  `sts_ips` int(11) NOT NULL,
  PRIMARY KEY (`ips_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci AUTO_INCREMENT=19 ;

--
-- Dumping data for table `ppdb_ips`
--

INSERT INTO `ppdb_ips` (`ips_id`, `nisn`, `sem_1`, `sem_2`, `sem_3`, `sem_4`, `sem_5`, `rata_rata`, `sts_ips`) VALUES
(1, 1234567899, 98, 89, 78, 84, 82, 86, 1),
(2, 1233465789, 86, 85, 85, 85, 85, 85, 1),
(9, 2157485264, 77, 77, 77, 77, 77, 77, 1),
(10, 2589663212, 95, 86, 80, 80, 78, 84, 1),
(11, 1234567890, NULL, NULL, NULL, NULL, NULL, 88, 1),
(12, 2342354567, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(13, 1234567865, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(14, 9961354498, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(15, 9996123456, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(16, 9992839212, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(17, 122393122, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(18, 1234567893, 90, 90, 90, 90, 90, 90, 1);

-- --------------------------------------------------------

--
-- Table structure for table `ppdb_kontak`
--

CREATE TABLE IF NOT EXISTS `ppdb_kontak` (
  `ktk_id` int(11) NOT NULL AUTO_INCREMENT,
  `nama` varchar(50) COLLATE latin1_general_ci NOT NULL,
  `email` varchar(40) COLLATE latin1_general_ci NOT NULL,
  `subjek` varchar(40) COLLATE latin1_general_ci NOT NULL,
  `pesan` text COLLATE latin1_general_ci NOT NULL,
  `tggl` date NOT NULL,
  `aktif` int(11) NOT NULL,
  PRIMARY KEY (`ktk_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci AUTO_INCREMENT=10 ;

--
-- Dumping data for table `ppdb_kontak`
--

INSERT INTO `ppdb_kontak` (`ktk_id`, `nama`, `email`, `subjek`, `pesan`, `tggl`, `aktif`) VALUES
(1, 'opix', 'fxcs_dispose@yahoo.com', 'Alur PDB', 'Bagaimana bla bla bla', '2011-10-10', 1),
(2, 'Widya', 'widya@yahoo.com', 'Verifikasi', 'Bagaimana Cara Verifikasi?', '2011-10-11', 1),
(8, 'fxcs', 'fxcs@opix.com', 'maknyusss', 'minta sourcenya dung', '2012-03-27', 1),
(9, 'asdasd', 'asdasd@dfsfsf.dfgd', 'fgdgsdghsdhs', 'hsghsghghsdhg', '2012-04-16', 1);

-- --------------------------------------------------------

--
-- Table structure for table `ppdb_mat`
--

CREATE TABLE IF NOT EXISTS `ppdb_mat` (
  `mat_id` int(11) NOT NULL AUTO_INCREMENT,
  `nisn` bigint(10) NOT NULL,
  `sem_1` int(3) DEFAULT NULL,
  `sem_2` int(3) DEFAULT NULL,
  `sem_3` int(3) DEFAULT NULL,
  `sem_4` int(3) DEFAULT NULL,
  `sem_5` mediumint(3) DEFAULT NULL,
  `rata_rata` int(3) DEFAULT NULL,
  `sts_mat` int(11) DEFAULT NULL,
  PRIMARY KEY (`mat_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci AUTO_INCREMENT=19 ;

--
-- Dumping data for table `ppdb_mat`
--

INSERT INTO `ppdb_mat` (`mat_id`, `nisn`, `sem_1`, `sem_2`, `sem_3`, `sem_4`, `sem_5`, `rata_rata`, `sts_mat`) VALUES
(1, 1234567899, 75, 75, 78, 84, 94, 81, 1),
(2, 1233465789, 97, 75, 85, 81, 80, 84, 1),
(9, 2157485264, 76, 77, 78, 88, 88, 81, 1),
(10, 2589663212, 78, 77, 84, 85, 86, 82, 1),
(11, 1234567890, NULL, NULL, NULL, NULL, NULL, 81, 1),
(12, 2342354567, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(13, 1234567865, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(14, 9961354498, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(15, 9996123456, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(16, 9992839212, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(17, 122393122, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(18, 1234567893, 90, 90, 90, 90, 90, 90, 1);

-- --------------------------------------------------------

--
-- Table structure for table `ppdb_menu`
--

CREATE TABLE IF NOT EXISTS `ppdb_menu` (
  `main_id` int(5) NOT NULL AUTO_INCREMENT,
  `menu` varchar(50) CHARACTER SET latin1 COLLATE latin1_general_ci DEFAULT NULL,
  `link` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci DEFAULT NULL,
  `aktif` enum('Y','N') NOT NULL DEFAULT 'Y',
  `status_in` int(11) NOT NULL,
  `status_out` int(11) NOT NULL,
  PRIMARY KEY (`main_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=12 ;

--
-- Dumping data for table `ppdb_menu`
--

INSERT INTO `ppdb_menu` (`main_id`, `menu`, `link`, `aktif`, `status_in`, `status_out`) VALUES
(1, 'Home', '?module=home', 'Y', 1, 1),
(2, 'Daftar', '?module=daftar', 'Y', 0, 1),
(3, 'Pendaftar', '?module=pendaftar', 'Y', 1, 1),
(4, 'Pengumuman', '?module=pengumuman', 'N', 1, 1),
(5, 'Akun', '?module=akun', 'Y', 1, 0),
(6, 'Login', '?module=login', 'Y', 0, 1),
(8, 'Logout', '?module=logout', 'Y', 1, 0),
(7, 'Bantuan', '#', 'Y', 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `ppdb_submenu`
--

CREATE TABLE IF NOT EXISTS `ppdb_submenu` (
  `sub_id` int(5) NOT NULL AUTO_INCREMENT,
  `nama_sub` varchar(50) CHARACTER SET latin1 COLLATE latin1_general_ci DEFAULT NULL,
  `link_sub` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci DEFAULT NULL,
  `main_id` int(5) NOT NULL,
  PRIMARY KEY (`sub_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=13 ;

--
-- Dumping data for table `ppdb_submenu`
--

INSERT INTO `ppdb_submenu` (`sub_id`, `nama_sub`, `link_sub`, `main_id`) VALUES
(1, 'Lengkapi Biodata', '?module=biodata', 5),
(2, 'Nilai Rapor', '?module=rapor', 5),
(3, 'Cetak Dokumen', '?module=dokumen', 5),
(10, 'Alur PPDB', '?module=alur', 15),
(11, 'Persyaratan', '?module=syarat', 15),
(12, 'Kirim Pesan', '?module=pesan', 7);
