-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Loomise aeg: Dets 01, 2026 kell 09:07 EL
-- Serveri versioon: 10.4.32-MariaDB
-- PHP versioon: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Andmebaas: `video`
--

DELIMITER $$
--
-- Toimingud
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `spUlekanne` ()   BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transaction Rolled Back' AS Message;
    END;
    
    START TRANSACTION;

    UPDATE tblArveldusarve
    SET Saldo = Saldo + 200
    WHERE KontoId = 1 AND KliendiNr = 201;

    UPDATE tblHoiusarve
    SET Saldo = Saldo - 200
    WHERE KontoId = 1 AND KliendiNr = 201;

    COMMIT;
    SELECT 'Transaction Commited' AS Message;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `spUpdateAddress` ()   BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION, SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 'Transaction Rolled Back' AS Message;
    END;

    SET SESSION sql_mode = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

    START TRANSACTION;

    UPDATE tblMailingAddress
    SET City = 'LONDON'
    WHERE AddressId = 1 AND EmployeeNumber = 101;

    UPDATE tblPhysicalAddress
    SET City = 'LONDON LONDOOOOOOOOOOOOOOOOON'
    WHERE AddressId = 1 AND EmployeeNumber = 101;

    COMMIT;
    SELECT 'Transaction Commited' AS Message;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `tellimuseloomine` ()   BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transaction Rolled Back' AS Message;
    END;
    
    START TRANSACTION;

    UPDATE tblLadu 
    SET Kogus = Kogus + 200
    WHERE ToodeId = 1;

    UPDATE tblTellimus
    SET Kogus = Kogus + 200
    WHERE ToodeId  = 1;

    COMMIT;
    SELECT 'Transaction Commited' AS Message;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblarveldusarve`
--

CREATE TABLE `tblarveldusarve` (
  `KontoId` int(11) NOT NULL,
  `KliendiNr` int(11) DEFAULT NULL,
  `Omanik` varchar(30) DEFAULT NULL,
  `Saldo` decimal(10,2) DEFAULT NULL CHECK (`Saldo` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Andmete tõmmistamine tabelile `tblarveldusarve`
--

INSERT INTO `tblarveldusarve` (`KontoId`, `KliendiNr`, `Omanik`, `Saldo`) VALUES
(1, 201, 'Mari Maasikas', 200.00);

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblhoiusarve`
--

CREATE TABLE `tblhoiusarve` (
  `KontoId` int(11) NOT NULL,
  `KliendiNr` int(11) DEFAULT NULL,
  `Omanik` varchar(30) DEFAULT NULL,
  `Saldo` decimal(10,2) DEFAULT NULL CHECK (`Saldo` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Andmete tõmmistamine tabelile `tblhoiusarve`
--

INSERT INTO `tblhoiusarve` (`KontoId`, `KliendiNr`, `Omanik`, `Saldo`) VALUES
(1, 201, 'Mari Maasikas', 600.00);

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblladu`
--

CREATE TABLE `tblladu` (
  `ToodeId` int(11) NOT NULL,
  `Nimetus` varchar(50) DEFAULT NULL,
  `Kogus` int(11) DEFAULT NULL CHECK (`Kogus` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Andmete tõmmistamine tabelile `tblladu`
--

INSERT INTO `tblladu` (`ToodeId`, `Nimetus`, `Kogus`) VALUES
(1, 'Sülearvuti', 205);

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblmailingaddress`
--

CREATE TABLE `tblmailingaddress` (
  `AddressId` int(11) NOT NULL,
  `EmployeeNumber` int(11) DEFAULT NULL,
  `HouseNumber` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `StreetAddress` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `City` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `PostalCode` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Andmete tõmmistamine tabelile `tblmailingaddress`
--

INSERT INTO `tblmailingaddress` (`AddressId`, `EmployeeNumber`, `HouseNumber`, `StreetAddress`, `City`, `PostalCode`) VALUES
(1, 101, '#10', 'King Street', 'LONDON1', 'CR27DW');

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblphysicaladdress`
--

CREATE TABLE `tblphysicaladdress` (
  `AddressId` int(11) NOT NULL,
  `EmployeeNumber` int(11) DEFAULT NULL,
  `HouseNumber` varchar(50) DEFAULT NULL,
  `StreetAddress` varchar(50) DEFAULT NULL,
  `City` varchar(10) DEFAULT NULL,
  `PostalCode` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Andmete tõmmistamine tabelile `tblphysicaladdress`
--

INSERT INTO `tblphysicaladdress` (`AddressId`, `EmployeeNumber`, `HouseNumber`, `StreetAddress`, `City`, `PostalCode`) VALUES
(1, 101, '#10', 'King Street', 'LONDON LON', 'CR27DW');

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tbltellimus`
--

CREATE TABLE `tbltellimus` (
  `TellimusId` int(11) NOT NULL,
  `ToodeId` int(11) DEFAULT NULL,
  `KliendiNimi` varchar(50) DEFAULT NULL,
  `Kogus` int(11) DEFAULT NULL CHECK (`Kogus` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Andmete tõmmistamine tabelile `tbltellimus`
--

INSERT INTO `tbltellimus` (`TellimusId`, `ToodeId`, `KliendiNimi`, `Kogus`) VALUES
(101, 1, 'Jaan Tamm', 201);

--
-- Indeksid tõmmistatud tabelitele
--

--
-- Indeksid tabelile `tblarveldusarve`
--
ALTER TABLE `tblarveldusarve`
  ADD PRIMARY KEY (`KontoId`);

--
-- Indeksid tabelile `tblhoiusarve`
--
ALTER TABLE `tblhoiusarve`
  ADD PRIMARY KEY (`KontoId`);

--
-- Indeksid tabelile `tblladu`
--
ALTER TABLE `tblladu`
  ADD PRIMARY KEY (`ToodeId`);

--
-- Indeksid tabelile `tblmailingaddress`
--
ALTER TABLE `tblmailingaddress`
  ADD PRIMARY KEY (`AddressId`);

--
-- Indeksid tabelile `tblphysicaladdress`
--
ALTER TABLE `tblphysicaladdress`
  ADD PRIMARY KEY (`AddressId`);

--
-- Indeksid tabelile `tbltellimus`
--
ALTER TABLE `tbltellimus`
  ADD PRIMARY KEY (`TellimusId`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
