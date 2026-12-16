-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 13, 2026 at 06:40 PM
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
-- Database: `proizvodnja_semena_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `aktivna_materija`
--

CREATE TABLE `aktivna_materija` (
  `materija_id` int(11) NOT NULL,
  `naziv` varchar(100) NOT NULL,
  `cas_broj` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `aktivna_materija`
--

INSERT INTO `aktivna_materija` (`materija_id`, `naziv`, `cas_broj`) VALUES
(1, 'Fludioksonil', '131341-86-1'),
(2, 'Metalaksil-M', '70630-17-0'),
(3, 'Tiametoksam', '153719-23-4'),
(4, 'Tebukonazol', '107534-96-3'),
(5, 'Protiokonazol', '178928-70-6'),
(6, 'Azoksistrobin', '131860-33-8'),
(7, 'Karboksin', '5234-68-4'),
(8, 'Tiram', '137-26-8'),
(9, 'Imidakloprid', '138261-41-3'),
(10, 'Klotianidin', '210880-92-5');

-- --------------------------------------------------------

--
-- Table structure for table `faktura`
--

CREATE TABLE `faktura` (
  `faktura_id` int(11) NOT NULL,
  `broj_fakture` varchar(50) NOT NULL,
  `datum_izdavanja` date NOT NULL,
  `rok_placanja` date NOT NULL,
  `narudzbenica_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `faktura`
--

INSERT INTO `faktura` (`faktura_id`, `broj_fakture`, `datum_izdavanja`, `rok_placanja`, `narudzbenica_id`) VALUES
(1, 'FAK-2026-001', '2026-11-02', '2026-11-17', 1),
(2, 'FAK-2026-002', '2026-11-03', '2026-11-18', 2),
(3, 'FAK-2026-003', '2026-11-04', '2026-11-19', 3),
(4, 'FAK-2026-004', '2026-11-06', '2026-11-21', 4),
(5, 'FAK-2026-005', '2026-11-07', '2026-11-22', 5),
(6, 'FAK-2026-006', '2026-11-09', '2026-11-24', 6),
(7, 'FAK-2026-007', '2026-11-11', '2026-11-26', 7),
(8, 'FAK-2026-008', '2026-11-13', '2026-11-28', 8),
(9, 'FAK-2026-009', '2026-11-16', '2026-12-01', 9),
(10, 'FAK-2026-010', '2026-11-19', '2026-12-04', 10);

-- --------------------------------------------------------

--
-- Table structure for table `grad`
--

CREATE TABLE `grad` (
  `grad_id` int(11) NOT NULL,
  `postanski_broj` varchar(10) NOT NULL,
  `naziv` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `grad`
--

INSERT INTO `grad` (`grad_id`, `postanski_broj`, `naziv`) VALUES
(1, '11000', 'Beograd'),
(2, '21000', 'Novi Sad'),
(3, '24000', 'Subotica'),
(4, '23000', 'Zrenjanin'),
(5, '26000', 'Pančevo'),
(6, '25000', 'Sombor'),
(7, '22000', 'Sremska Mitrovica'),
(8, '18000', 'Niš'),
(9, '34000', 'Kragujevac'),
(10, '32000', 'Čačak');

-- --------------------------------------------------------

--
-- Table structure for table `kultura`
--

CREATE TABLE `kultura` (
  `kultura_id` int(11) NOT NULL,
  `naziv` varchar(100) NOT NULL,
  `opis` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kultura`
--

INSERT INTO `kultura` (`kultura_id`, `naziv`, `opis`) VALUES
(1, 'Kukuruz', 'Jara ratarska kultura visokog prinosa, koristi se za zrno i silažu.'),
(2, 'Pšenica', 'Ozima strna žitarica, osnovna hlebna kultura.'),
(3, 'Suncokret', 'Uljana kultura otporna na sušu.'),
(4, 'Soja', 'Mahunarka bogata proteinima i uljem.'),
(5, 'Ječam', 'Ozima i jara žitarica za pivarsku i stočnu upotrebu.'),
(6, 'Uljana repica', 'Ozima uljana kultura za proizvodnju ulja i biodizela.'),
(7, 'Šećerna repa', 'Industrijska kultura za proizvodnju šećera.'),
(8, 'Lucerka', 'Višegodišnja krmna biljka visokog kvaliteta.'),
(9, 'Ovas', 'Žitarica namenjena ishrani ljudi i stoke.'),
(10, 'Stočni grašak', 'Krmna mahunarka bogata biljnim proteinima.');

-- --------------------------------------------------------

--
-- Table structure for table `kupac`
--

CREATE TABLE `kupac` (
  `kupac_id` int(11) NOT NULL,
  `naziv` varchar(150) NOT NULL,
  `pib` varchar(9) DEFAULT NULL,
  `jmbg` varchar(13) DEFAULT NULL,
  `kontakt_telefon` varchar(30) NOT NULL,
  `email` varchar(100) NOT NULL,
  `adresa` varchar(200) NOT NULL,
  `grad_id` int(11) NOT NULL,
  `tip_kupca_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kupac`
--

INSERT INTO `kupac` (`kupac_id`, `naziv`, `pib`, `jmbg`, `kontakt_telefon`, `email`, `adresa`, `grad_id`, `tip_kupca_id`) VALUES
(1, 'Agroprodukt DOO', '104523891', NULL, '+381 11 2345678', 'nabavka@agroprodukt.rs', 'Bulevar Mihajla Pupina 10', 1, 1),
(2, 'Vojvodina Agrar AD', '108765432', NULL, '+381 21 4567890', 'office@vojvodinaagrar.rs', 'Futoška 42', 2, 1),
(3, 'Zlatno Klasje DOO', '109234567', NULL, '+381 24 5551234', 'kontakt@zlatnoklasje.rs', 'Korzo 15', 3, 1),
(4, 'Banat Seme Promet DOO', '105678912', NULL, '+381 23 5123456', 'prodaja@banatseme.rs', 'Kralja Petra I 28', 4, 1),
(5, 'Pančevo Agro Centar', '107891234', NULL, '+381 13 3456789', 'info@pancevoagro.rs', 'Vojvode Radomira Putnika 9', 5, 1),
(6, 'PG Milan Petrović', NULL, '1504982710023', '+381 64 1122334', 'milan.petrovic@gmail.com', 'Somborski put 74', 6, 3),
(7, 'PG Dragan Jovanović', NULL, '2208975800015', '+381 63 2233445', 'dragan.jovanovic@yahoo.com', 'Svetog Dimitrija 19', 7, 3),
(8, 'Marko Nikolić', NULL, '0311988730041', '+381 65 3344556', 'marko.nikolic88@gmail.com', 'Obrenovićeva 51', 8, 2),
(9, 'PG Stefan Đorđević', NULL, '1905990720038', '+381 62 4455667', 'stefan.djordjevic@gmail.com', 'Lepenčki bulevar 33', 9, 3),
(10, 'Morava Poljoprivreda DOO', '106543219', NULL, '+381 32 3712345', 'nabavka@moravapoljo.rs', 'Župana Stracimira 12', 10, 1),
(11, 'Srem Zito DOO', '103456789', NULL, '+381 22 6123456', 'office@sremzito.rs', 'Kralja Petra I 60', 7, 1),
(12, 'Nikola Stojanović', NULL, '1102985710099', '+381 64 9988776', 'nikola.stojanovic@gmail.com', 'Cara Dušana 104', 1, 2);

-- --------------------------------------------------------

--
-- Table structure for table `magacin`
--

CREATE TABLE `magacin` (
  `magacin_id` int(11) NOT NULL,
  `naziv` varchar(100) NOT NULL,
  `adresa` varchar(200) NOT NULL,
  `grad_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `magacin`
--

INSERT INTO `magacin` (`magacin_id`, `naziv`, `adresa`, `grad_id`) VALUES
(1, 'Centralni magacin Zemun Polje', 'Slobodana Bajića 1', 1),
(2, 'Magacin Rimski Šančevi', 'Maksima Gorkog 30', 2),
(3, 'Magacin Sever Subotica', 'Beogradski put 112', 3),
(4, 'Magacin Banat Zrenjanin', 'Industrijska zona bb', 4),
(5, 'Magacin Južni Banat', 'Bavaništanski put 45', 5),
(6, 'Magacin Zapadna Bačka', 'Staparski put 18', 6),
(7, 'Magacin Srem', 'Rumske čete 22', 7),
(8, 'Regionalni centar Niš', 'Bulevar 12. februara 80', 8),
(9, 'Magacin Šumadija', 'Kraljevačkog bataljona 14', 9),
(10, 'Magacin Morava Čačak', 'Bulevar oslobođenja 55', 10);

-- --------------------------------------------------------

--
-- Table structure for table `narudzbenica`
--

CREATE TABLE `narudzbenica` (
  `narudzbenica_id` int(11) NOT NULL,
  `broj_narudzbenice` varchar(50) NOT NULL,
  `datum_kreiranja` datetime NOT NULL,
  `status_id` int(11) NOT NULL,
  `kupac_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `narudzbenica`
--

INSERT INTO `narudzbenica` (`narudzbenica_id`, `broj_narudzbenice`, `datum_kreiranja`, `status_id`, `kupac_id`) VALUES
(1, 'NAR-2026-001', '2026-11-01 09:15:00', 4, 1),
(2, 'NAR-2026-002', '2026-11-02 10:30:00', 4, 2),
(3, 'NAR-2026-003', '2026-11-03 11:45:00', 4, 3),
(4, 'NAR-2026-004', '2026-11-05 08:20:00', 4, 4),
(5, 'NAR-2026-005', '2026-11-06 14:10:00', 4, 5),
(6, 'NAR-2026-006', '2026-11-08 13:00:00', 4, 6),
(7, 'NAR-2026-007', '2026-11-10 09:50:00', 4, 7),
(8, 'NAR-2026-008', '2026-11-12 15:25:00', 4, 8),
(9, 'NAR-2026-009', '2026-11-15 10:05:00', 4, 9),
(10, 'NAR-2026-010', '2026-11-18 12:40:00', 4, 10),
(11, 'NAR-2026-011', '2026-11-22 11:15:00', 3, 11),
(12, 'NAR-2026-012', '2026-11-25 16:00:00', 1, 12);

-- --------------------------------------------------------

--
-- Table structure for table `semenska_serija`
--

CREATE TABLE `semenska_serija` (
  `serija_id` int(11) NOT NULL,
  `broj_serije` varchar(50) NOT NULL,
  `godina_berbe` int(11) NOT NULL,
  `datum_pakovanja` date NOT NULL,
  `pocetna_kolicina_kg` decimal(10,2) NOT NULL,
  `sorta_id` int(11) NOT NULL,
  `tretman_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `semenska_serija`
--

INSERT INTO `semenska_serija` (`serija_id`, `broj_serije`, `godina_berbe`, `datum_pakovanja`, `pocetna_kolicina_kg`, `sorta_id`, `tretman_id`) VALUES
(1, 'SER-2026-001', 2026, '2026-10-05', 15000.00, 1, 3),
(2, 'SER-2026-002', 2026, '2026-10-08', 12500.00, 2, 10),
(3, 'SER-2026-003', 2026, '2026-09-15', 20000.00, 3, 4),
(4, 'SER-2026-004', 2026, '2026-09-20', 18000.00, 4, 4),
(5, 'SER-2026-005', 2026, '2026-10-12', 8500.00, 5, 5),
(6, 'SER-2026-006', 2026, '2026-10-14', 9200.00, 6, 1),
(7, 'SER-2026-007', 2026, '2026-10-18', 11000.00, 7, 6),
(8, 'SER-2026-008', 2026, '2026-10-20', 10500.00, 8, NULL),
(9, 'SER-2026-009', 2026, '2026-09-10', 14000.00, 9, 8),
(10, 'SER-2026-010', 2026, '2026-08-25', 6000.00, 10, 2),
(11, 'SER-2026-011', 2026, '2026-10-25', 5500.00, 11, 7),
(12, 'SER-2026-012', 2026, '2026-10-28', 4000.00, 12, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sertifikat_kvaliteta`
--

CREATE TABLE `sertifikat_kvaliteta` (
  `sertifikat_id` int(11) NOT NULL,
  `broj_sertifikata` varchar(50) NOT NULL,
  `datum_analize` date NOT NULL,
  `klijavost_procenat` decimal(5,2) NOT NULL,
  `cistoca_procenat` decimal(5,2) NOT NULL,
  `vlaga_procenat` decimal(5,2) NOT NULL,
  `serija_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sertifikat_kvaliteta`
--

INSERT INTO `sertifikat_kvaliteta` (`sertifikat_id`, `broj_sertifikata`, `datum_analize`, `klijavost_procenat`, `cistoca_procenat`, `vlaga_procenat`, `serija_id`) VALUES
(1, 'SERT-2026-101', '2026-10-06', 96.50, 99.20, 12.10, 1),
(2, 'SERT-2026-102', '2026-10-09', 95.80, 99.10, 12.40, 2),
(3, 'SERT-2026-103', '2026-09-16', 94.20, 98.90, 11.80, 3),
(4, 'SERT-2026-104', '2026-09-21', 95.00, 99.00, 11.90, 4),
(5, 'SERT-2026-105', '2026-10-13', 92.40, 98.70, 8.50, 5),
(6, 'SERT-2026-106', '2026-10-15', 93.10, 98.80, 8.20, 6),
(7, 'SERT-2026-107', '2026-10-19', 91.50, 99.30, 11.20, 7),
(8, 'SERT-2026-108', '2026-10-21', 90.80, 99.10, 11.50, 8),
(9, 'SERT-2026-109', '2026-09-11', 94.60, 98.50, 12.00, 9),
(10, 'SERT-2026-110', '2026-08-26', 93.90, 99.40, 7.80, 10),
(11, 'SERT-2026-111', '2026-10-26', 92.00, 99.00, 10.10, 11),
(12, 'SERT-2026-112', '2026-10-29', 89.50, 98.20, 9.90, 12);

-- --------------------------------------------------------

--
-- Table structure for table `sorta`
--

CREATE TABLE `sorta` (
  `sorta_id` int(11) NOT NULL,
  `naziv` varchar(100) NOT NULL,
  `fao_grupa` varchar(20) DEFAULT NULL,
  `kultura_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sorta`
--

INSERT INTO `sorta` (`sorta_id`, `naziv`, `fao_grupa`, `kultura_id`) VALUES
(1, 'ZP 434', 'FAO 400', 1),
(2, 'ZP 606', 'FAO 600', 1),
(3, 'NS 40S', NULL, 2),
(4, 'Simonida', NULL, 2),
(5, 'NS Sumo 1', NULL, 3),
(6, 'Dukat', NULL, 3),
(7, 'Sava', NULL, 4),
(8, 'Rubin', NULL, 4),
(9, 'Nonius', NULL, 5),
(10, 'Zorica', NULL, 6),
(11, 'KWS Serenada', NULL, 7),
(12, 'NS Banat', NULL, 8);

-- --------------------------------------------------------

--
-- Table structure for table `status_narudzbenice`
--

CREATE TABLE `status_narudzbenice` (
  `status_id` int(11) NOT NULL,
  `naziv` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `status_narudzbenice`
--

INSERT INTO `status_narudzbenice` (`status_id`, `naziv`) VALUES
(4, 'Isporučena'),
(1, 'Na čekanju'),
(5, 'Otkazana'),
(2, 'Potvrđena'),
(3, 'U pripremi');

-- --------------------------------------------------------

--
-- Table structure for table `stavka_narudzbenice`
--

CREATE TABLE `stavka_narudzbenice` (
  `narudzbenica_id` int(11) NOT NULL,
  `serija_id` int(11) NOT NULL,
  `magacin_id` int(11) NOT NULL,
  `kolicina_kg` decimal(10,2) NOT NULL,
  `cena_po_kg` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stavka_narudzbenice`
--

INSERT INTO `stavka_narudzbenice` (`narudzbenica_id`, `serija_id`, `magacin_id`, `kolicina_kg`, `cena_po_kg`) VALUES
(1, 1, 1, 1200.00, 420.00),
(1, 2, 1, 800.00, 450.00),
(2, 3, 2, 2500.00, 95.00),
(2, 4, 2, 1500.00, 98.00),
(3, 5, 3, 1000.00, 680.00),
(4, 6, 4, 900.00, 650.00),
(5, 4, 5, 2000.00, 98.00),
(6, 7, 6, 600.00, 145.00),
(7, 8, 7, 500.00, 140.00),
(8, 9, 8, 1200.00, 88.00),
(9, 10, 9, 400.00, 520.00),
(10, 11, 10, 350.00, 790.00),
(10, 12, 1, 200.00, 610.00),
(11, 1, 2, 1000.00, 420.00),
(12, 3, 2, 500.00, 95.00);

-- --------------------------------------------------------

--
-- Table structure for table `tip_kupca`
--

CREATE TABLE `tip_kupca` (
  `tip_kupca_id` int(11) NOT NULL,
  `naziv` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tip_kupca`
--

INSERT INTO `tip_kupca` (`tip_kupca_id`, `naziv`) VALUES
(2, 'Fizičko lice'),
(3, 'Poljoprivredno gazdinstvo'),
(1, 'Pravno lice');

-- --------------------------------------------------------

--
-- Table structure for table `tretman`
--

CREATE TABLE `tretman` (
  `tretman_id` int(11) NOT NULL,
  `naziv` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tretman`
--

INSERT INTO `tretman` (`tretman_id`, `naziv`) VALUES
(8, 'Dvokomponentni fungicid Duo'),
(2, 'Fungicidna zaštita Plus'),
(1, 'Fungicidna zaštita Standard'),
(5, 'Insekticidni tretman Suncokret'),
(3, 'Kombinovani tretman Kukuruz Pro'),
(7, 'Napredni tretman Repa Shield'),
(6, 'Osnovni tretman Soja'),
(10, 'Premium kompletna zaštita'),
(9, 'Tretman protiv žičara Force'),
(4, 'Zaštita strnih žita Max');

-- --------------------------------------------------------

--
-- Table structure for table `tretman_aktivna_materija`
--

CREATE TABLE `tretman_aktivna_materija` (
  `tretman_id` int(11) NOT NULL,
  `materija_id` int(11) NOT NULL,
  `koncentracija_g_l` decimal(8,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tretman_aktivna_materija`
--

INSERT INTO `tretman_aktivna_materija` (`tretman_id`, `materija_id`, `koncentracija_g_l`) VALUES
(1, 1, 25.00),
(1, 2, 10.00),
(2, 1, 30.00),
(2, 6, 15.00),
(3, 1, 25.00),
(3, 3, 350.00),
(4, 4, 60.00),
(4, 5, 100.00),
(5, 9, 600.00),
(6, 7, 200.00),
(6, 8, 200.00),
(7, 10, 400.00),
(8, 2, 35.00),
(9, 3, 300.00),
(10, 1, 25.00),
(10, 5, 80.00);

-- --------------------------------------------------------

--
-- Table structure for table `uplata`
--

CREATE TABLE `uplata` (
  `uplata_id` int(11) NOT NULL,
  `broj_uplate` varchar(50) NOT NULL,
  `datum_uplate` date NOT NULL,
  `iznos` decimal(12,2) NOT NULL,
  `nacin_placanja` varchar(50) NOT NULL,
  `faktura_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `uplata`
--

INSERT INTO `uplata` (`uplata_id`, `broj_uplate`, `datum_uplate`, `iznos`, `nacin_placanja`, `faktura_id`) VALUES
(1, 'UPL-2026-001', '2026-11-05', 500000.00, 'Virmanski', 1),
(2, 'UPL-2026-002', '2026-11-14', 364000.00, 'Virmanski', 1),
(3, 'UPL-2026-003', '2026-11-10', 384500.00, 'Virmanski', 2),
(4, 'UPL-2026-004', '2026-11-08', 400000.00, 'Virmanski', 3),
(5, 'UPL-2026-005', '2026-11-18', 280000.00, 'Virmanski', 3),
(6, 'UPL-2026-006', '2026-11-15', 585000.00, 'Virmanski', 4),
(7, 'UPL-2026-007', '2026-11-16', 196000.00, 'Virmanski', 5),
(8, 'UPL-2026-008', '2026-11-12', 87000.00, 'Gotovina', 6),
(9, 'UPL-2026-009', '2026-11-15', 70000.00, 'Platna kartica', 7),
(10, 'UPL-2026-010', '2026-11-20', 105600.00, 'Gotovina', 8),
(11, 'UPL-2026-011', '2026-11-25', 208000.00, 'Virmanski', 9),
(12, 'UPL-2026-012', '2026-12-01', 398500.00, 'Virmanski', 10);

-- --------------------------------------------------------

--
-- Table structure for table `zaliha_magacina`
--

CREATE TABLE `zaliha_magacina` (
  `magacin_id` int(11) NOT NULL,
  `serija_id` int(11) NOT NULL,
  `kolicina_kg` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `zaliha_magacina`
--

INSERT INTO `zaliha_magacina` (`magacin_id`, `serija_id`, `kolicina_kg`) VALUES
(1, 1, 8000.00),
(1, 2, 6500.00),
(1, 12, 4000.00),
(2, 1, 7000.00),
(2, 3, 12000.00),
(2, 4, 10000.00),
(3, 2, 6000.00),
(3, 5, 8500.00),
(4, 3, 8000.00),
(4, 6, 9200.00),
(5, 4, 8000.00),
(6, 7, 11000.00),
(7, 8, 10500.00),
(8, 9, 14000.00),
(9, 10, 6000.00),
(10, 11, 5500.00);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `aktivna_materija`
--
ALTER TABLE `aktivna_materija`
  ADD PRIMARY KEY (`materija_id`),
  ADD UNIQUE KEY `uq_materija_naziv` (`naziv`);

--
-- Indexes for table `faktura`
--
ALTER TABLE `faktura`
  ADD PRIMARY KEY (`faktura_id`),
  ADD UNIQUE KEY `uq_faktura_broj` (`broj_fakture`),
  ADD UNIQUE KEY `uq_faktura_narudzbenica` (`narudzbenica_id`);

--
-- Indexes for table `grad`
--
ALTER TABLE `grad`
  ADD PRIMARY KEY (`grad_id`),
  ADD UNIQUE KEY `uq_grad_postanski_broj` (`postanski_broj`);

--
-- Indexes for table `kultura`
--
ALTER TABLE `kultura`
  ADD PRIMARY KEY (`kultura_id`),
  ADD UNIQUE KEY `uq_kultura_naziv` (`naziv`);

--
-- Indexes for table `kupac`
--
ALTER TABLE `kupac`
  ADD PRIMARY KEY (`kupac_id`),
  ADD UNIQUE KEY `uq_kupac_email` (`email`),
  ADD UNIQUE KEY `uq_kupac_pib` (`pib`),
  ADD UNIQUE KEY `uq_kupac_jmbg` (`jmbg`),
  ADD KEY `fk_kupac_grad_idx` (`grad_id`),
  ADD KEY `fk_kupac_tip_idx` (`tip_kupca_id`);

--
-- Indexes for table `magacin`
--
ALTER TABLE `magacin`
  ADD PRIMARY KEY (`magacin_id`),
  ADD KEY `fk_magacin_grad_idx` (`grad_id`);

--
-- Indexes for table `narudzbenica`
--
ALTER TABLE `narudzbenica`
  ADD PRIMARY KEY (`narudzbenica_id`),
  ADD UNIQUE KEY `uq_narudzbenica_broj` (`broj_narudzbenice`),
  ADD KEY `fk_narudzbenica_kupac_idx` (`kupac_id`),
  ADD KEY `fk_narudzbenica_status_idx` (`status_id`);

--
-- Indexes for table `semenska_serija`
--
ALTER TABLE `semenska_serija`
  ADD PRIMARY KEY (`serija_id`),
  ADD UNIQUE KEY `uq_serija_broj_serije` (`broj_serije`),
  ADD KEY `fk_serija_sorta_idx` (`sorta_id`),
  ADD KEY `fk_serija_tretman_idx` (`tretman_id`);

--
-- Indexes for table `sertifikat_kvaliteta`
--
ALTER TABLE `sertifikat_kvaliteta`
  ADD PRIMARY KEY (`sertifikat_id`),
  ADD UNIQUE KEY `uq_sertifikat_broj` (`broj_sertifikata`),
  ADD KEY `fk_sertifikat_serija_idx` (`serija_id`);

--
-- Indexes for table `sorta`
--
ALTER TABLE `sorta`
  ADD PRIMARY KEY (`sorta_id`),
  ADD UNIQUE KEY `uq_sorta_kultura_naziv` (`kultura_id`,`naziv`),
  ADD KEY `fk_sorta_kultura_idx` (`kultura_id`);

--
-- Indexes for table `status_narudzbenice`
--
ALTER TABLE `status_narudzbenice`
  ADD PRIMARY KEY (`status_id`),
  ADD UNIQUE KEY `uq_status_naziv` (`naziv`);

--
-- Indexes for table `stavka_narudzbenice`
--
ALTER TABLE `stavka_narudzbenice`
  ADD PRIMARY KEY (`narudzbenica_id`,`serija_id`),
  ADD KEY `fk_stavka_serija_idx` (`serija_id`),
  ADD KEY `fk_stavka_magacin_idx` (`magacin_id`);

--
-- Indexes for table `tip_kupca`
--
ALTER TABLE `tip_kupca`
  ADD PRIMARY KEY (`tip_kupca_id`),
  ADD UNIQUE KEY `uq_tip_kupca_naziv` (`naziv`);

--
-- Indexes for table `tretman`
--
ALTER TABLE `tretman`
  ADD PRIMARY KEY (`tretman_id`),
  ADD UNIQUE KEY `uq_tretman_naziv` (`naziv`);

--
-- Indexes for table `tretman_aktivna_materija`
--
ALTER TABLE `tretman_aktivna_materija`
  ADD PRIMARY KEY (`tretman_id`,`materija_id`),
  ADD KEY `fk_tam_materija_idx` (`materija_id`);

--
-- Indexes for table `uplata`
--
ALTER TABLE `uplata`
  ADD PRIMARY KEY (`uplata_id`),
  ADD UNIQUE KEY `uq_uplata_broj` (`broj_uplate`),
  ADD KEY `fk_uplata_faktura_idx` (`faktura_id`);

--
-- Indexes for table `zaliha_magacina`
--
ALTER TABLE `zaliha_magacina`
  ADD PRIMARY KEY (`magacin_id`,`serija_id`),
  ADD KEY `fk_zaliha_serija_idx` (`serija_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `aktivna_materija`
--
ALTER TABLE `aktivna_materija`
  MODIFY `materija_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `faktura`
--
ALTER TABLE `faktura`
  MODIFY `faktura_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `grad`
--
ALTER TABLE `grad`
  MODIFY `grad_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `kultura`
--
ALTER TABLE `kultura`
  MODIFY `kultura_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `kupac`
--
ALTER TABLE `kupac`
  MODIFY `kupac_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `magacin`
--
ALTER TABLE `magacin`
  MODIFY `magacin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `narudzbenica`
--
ALTER TABLE `narudzbenica`
  MODIFY `narudzbenica_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `semenska_serija`
--
ALTER TABLE `semenska_serija`
  MODIFY `serija_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `sertifikat_kvaliteta`
--
ALTER TABLE `sertifikat_kvaliteta`
  MODIFY `sertifikat_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `sorta`
--
ALTER TABLE `sorta`
  MODIFY `sorta_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `status_narudzbenice`
--
ALTER TABLE `status_narudzbenice`
  MODIFY `status_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tip_kupca`
--
ALTER TABLE `tip_kupca`
  MODIFY `tip_kupca_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tretman`
--
ALTER TABLE `tretman`
  MODIFY `tretman_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `uplata`
--
ALTER TABLE `uplata`
  MODIFY `uplata_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `faktura`
--
ALTER TABLE `faktura`
  ADD CONSTRAINT `fk_faktura_narudzbenica` FOREIGN KEY (`narudzbenica_id`) REFERENCES `narudzbenica` (`narudzbenica_id`) ON UPDATE CASCADE;

--
-- Constraints for table `kupac`
--
ALTER TABLE `kupac`
  ADD CONSTRAINT `fk_kupac_grad` FOREIGN KEY (`grad_id`) REFERENCES `grad` (`grad_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_kupac_tip` FOREIGN KEY (`tip_kupca_id`) REFERENCES `tip_kupca` (`tip_kupca_id`) ON UPDATE CASCADE;

--
-- Constraints for table `magacin`
--
ALTER TABLE `magacin`
  ADD CONSTRAINT `fk_magacin_grad` FOREIGN KEY (`grad_id`) REFERENCES `grad` (`grad_id`) ON UPDATE CASCADE;

--
-- Constraints for table `narudzbenica`
--
ALTER TABLE `narudzbenica`
  ADD CONSTRAINT `fk_narudzbenica_kupac` FOREIGN KEY (`kupac_id`) REFERENCES `kupac` (`kupac_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_narudzbenica_status` FOREIGN KEY (`status_id`) REFERENCES `status_narudzbenice` (`status_id`) ON UPDATE CASCADE;

--
-- Constraints for table `semenska_serija`
--
ALTER TABLE `semenska_serija`
  ADD CONSTRAINT `fk_serija_sorta` FOREIGN KEY (`sorta_id`) REFERENCES `sorta` (`sorta_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_serija_tretman` FOREIGN KEY (`tretman_id`) REFERENCES `tretman` (`tretman_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `sertifikat_kvaliteta`
--
ALTER TABLE `sertifikat_kvaliteta`
  ADD CONSTRAINT `fk_sertifikat_serija` FOREIGN KEY (`serija_id`) REFERENCES `semenska_serija` (`serija_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `sorta`
--
ALTER TABLE `sorta`
  ADD CONSTRAINT `fk_sorta_kultura` FOREIGN KEY (`kultura_id`) REFERENCES `kultura` (`kultura_id`) ON UPDATE CASCADE;

--
-- Constraints for table `stavka_narudzbenice`
--
ALTER TABLE `stavka_narudzbenice`
  ADD CONSTRAINT `fk_stavka_magacin` FOREIGN KEY (`magacin_id`) REFERENCES `magacin` (`magacin_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_stavka_narudzbenica` FOREIGN KEY (`narudzbenica_id`) REFERENCES `narudzbenica` (`narudzbenica_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_stavka_serija` FOREIGN KEY (`serija_id`) REFERENCES `semenska_serija` (`serija_id`) ON UPDATE CASCADE;

--
-- Constraints for table `tretman_aktivna_materija`
--
ALTER TABLE `tretman_aktivna_materija`
  ADD CONSTRAINT `fk_tam_materija` FOREIGN KEY (`materija_id`) REFERENCES `aktivna_materija` (`materija_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_tam_tretman` FOREIGN KEY (`tretman_id`) REFERENCES `tretman` (`tretman_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `uplata`
--
ALTER TABLE `uplata`
  ADD CONSTRAINT `fk_uplata_faktura` FOREIGN KEY (`faktura_id`) REFERENCES `faktura` (`faktura_id`) ON UPDATE CASCADE;

--
-- Constraints for table `zaliha_magacina`
--
ALTER TABLE `zaliha_magacina`
  ADD CONSTRAINT `fk_zaliha_magacin` FOREIGN KEY (`magacin_id`) REFERENCES `magacin` (`magacin_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_zaliha_serija` FOREIGN KEY (`serija_id`) REFERENCES `semenska_serija` (`serija_id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
