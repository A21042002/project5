-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 05, 2026 at 08:01 AM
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
-- Database: `empdb`
--

-- --------------------------------------------------------

--
-- Stand-in structure for view `emp_all_info`
-- (See below for the actual view)
--
CREATE TABLE `emp_all_info` (
`Eno` int(5)
,`emp_name` varchar(7)
,`emp_desig` varchar(7)
,`emp_salary` int(7)
,`emp_da` int(7)
,`emp_hra` int(7)
,`emp_tx` int(7)
,`emp_ttotal` int(7)
);

-- --------------------------------------------------------

--
-- Table structure for table `emp_desig`
--

CREATE TABLE `emp_desig` (
  `eno` int(5) NOT NULL,
  `desig` varchar(7) NOT NULL,
  `sal` int(7) NOT NULL,
  `tax` varchar(7) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_desig`
--

INSERT INTO `emp_desig` (`eno`, `desig`, `sal`, `tax`) VALUES
(101, 'acc', 12000, '0.02'),
(102, 'sal', 15000, '0.05'),
(103, 'mng', 17000, '0.07'),
(104, 'exu', 20000, '0.10');

-- --------------------------------------------------------

--
-- Table structure for table `emp_info`
--

CREATE TABLE `emp_info` (
  `eno` int(5) NOT NULL,
  `name` varchar(7) NOT NULL,
  `desig` varchar(7) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_info`
--

INSERT INTO `emp_info` (`eno`, `name`, `desig`) VALUES
(17, 'Abhishe', 'mng'),
(18, 'Ravi', 'sal'),
(19, 'rerh', 'mng'),
(20, 'nkjn', 'exu'),
(21, 'Vivek D', 'sal'),
(22, 'hardi', 'mng'),
(23, 'keval', 'acc'),
(24, 'gautam', 'acc'),
(25, 'joni', 'sal'),
(26, 'munna b', 'sal'),
(27, 'hihfl', 'sal'),
(28, 'joni', 'mng'),
(29, 'ab', 'acc'),
(30, 'rg', 'sal'),
(31, 'ab', 'mng');

--
-- Triggers `emp_info`
--
DELIMITER $$
CREATE TRIGGER `eemp` BEFORE DELETE ON `emp_info` FOR EACH ROW DELETE FROM `emp_sal` WHERE emp_sal.eno=(SELECT emp_info.eno FROM emp_info WHERE emp_info.eno=old.eno)
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `iemp` AFTER INSERT ON `emp_info` FOR EACH ROW INSERT INTO `emp_sal`(`eno`, `sal`, `da`, `hra`, `bonus`, `total`) VALUES (new.eno,(SELECT IF(emp_info.desig='acc',(SELECT emp_desig.sal FROM emp_desig WHERE emp_desig.eno=101),IF(emp_info.desig='sal',(SELECT emp_desig.sal FROM emp_desig WHERE emp_desig.eno=102),
IF(emp_info.desig='mng',(SELECT emp_desig.sal FROM emp_desig WHERE emp_desig.eno=103),IF(emp_info.desig='exu',(SELECT emp_desig.sal FROM emp_desig WHERE emp_desig.eno=104),0)))) FROM emp_info WHERE emp_info.eno=new.eno),(emp_sal.sal*0.05),(emp_sal.sal*0.10),(emp_sal.sal*0.12),(emp_sal.sal+emp_sal.da+emp_sal.hra+emp_sal.bonus))
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `uemp` AFTER UPDATE ON `emp_info` FOR EACH ROW UPDATE `emp_sal` SET `sal`=(SELECT IF(emp_info.desig='acc',(SELECT emp_desig.sal FROM emp_desig WHERE emp_desig.eno=101),IF(emp_info.desig='sal',(SELECT emp_desig.sal FROM emp_desig WHERE emp_desig.eno=102),
IF(emp_info.desig='mng',(SELECT emp_desig.sal FROM emp_desig WHERE emp_desig.eno=103),IF(emp_info.desig='exu',(SELECT emp_desig.sal FROM emp_desig WHERE emp_desig.eno=104),0)))) FROM emp_info WHERE emp_info.eno=new.eno),`da`=(emp_sal.sal*0.05),`hra`=(emp_sal.sal*0.10),`bonus`=(emp_sal.sal*0.12),`total`=(emp_sal.sal+emp_sal.da+emp_sal.hra+emp_sal.bonus) WHERE emp_sal.eno=(SELECT emp_info.eno FROM emp_info WHERE emp_info.eno=old.eno)
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `emp_sal`
--

CREATE TABLE `emp_sal` (
  `eno` int(5) NOT NULL,
  `sal` int(7) NOT NULL,
  `da` int(7) NOT NULL,
  `hra` int(7) NOT NULL,
  `bonus` int(7) NOT NULL,
  `total` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_sal`
--

INSERT INTO `emp_sal` (`eno`, `sal`, `da`, `hra`, `bonus`, `total`) VALUES
(17, 17000, 850, 1700, 2040, 21590),
(18, 15000, 750, 1500, 1800, 19050),
(19, 17000, 850, 1700, 2040, 21590),
(20, 20000, 1000, 2000, 2400, 25400),
(21, 15000, 750, 1500, 1800, 19050),
(22, 17000, 850, 1700, 2040, 21590),
(23, 12000, 600, 1200, 1440, 15240),
(24, 12000, 600, 1200, 1440, 15240),
(25, 15000, 750, 1500, 1800, 19050),
(26, 15000, 750, 1500, 1800, 19050),
(27, 15000, 750, 1500, 1800, 19050),
(28, 17000, 850, 1700, 2040, 21590),
(29, 12000, 600, 1200, 1440, 15240),
(30, 15000, 750, 1500, 1800, 19050),
(31, 17000, 850, 1700, 2040, 21590);

--
-- Triggers `emp_sal`
--
DELIMITER $$
CREATE TRIGGER `eempxx` BEFORE DELETE ON `emp_sal` FOR EACH ROW DELETE FROM `emp_tax` WHERE emp_tax.eno=(SELECT emp_sal.eno FROM emp_sal WHERE emp_sal.eno=old.eno)
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `iempxx` AFTER INSERT ON `emp_sal` FOR EACH ROW INSERT INTO `emp_tax`(`eno`, `tax`, `ttotal`) VALUES (new.eno,((SELECT emp_sal.total FROM emp_sal WHERE emp_sal.eno=new.eno)*                                     (SELECT 
IF(emp_info.desig='acc',
(SELECT emp_desig.tax FROM emp_desig WHERE emp_desig.eno=101),                                       IF(emp_info.desig='sal',                                   (SELECT emp_desig.tax FROM emp_desig WHERE emp_desig.eno=102),
IF(emp_info.desig='mng',
(SELECT emp_desig.tax FROM emp_desig WHERE emp_desig.eno=103),
IF(emp_info.desig='exu',
(SELECT emp_desig.tax FROM emp_desig WHERE emp_desig.eno=104),0)))) FROM emp_info WHERE emp_info.eno=new.eno)),((SELECT emp_sal.total FROM emp_sal WHERE emp_sal.eno=new.eno)-(emp_tax.tax)))
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `uempxxx` AFTER UPDATE ON `emp_sal` FOR EACH ROW UPDATE `emp_tax` SET `tax`=((SELECT emp_sal.total FROM emp_sal WHERE emp_sal.eno=new.eno)*                       (SELECT 
IF(emp_info.desig='acc',
(SELECT emp_desig.tax FROM emp_desig WHERE emp_desig.eno=101),                                       IF(emp_info.desig='sal',                                   (SELECT emp_desig.tax FROM emp_desig WHERE emp_desig.eno=102),
IF(emp_info.desig='mng',
(SELECT emp_desig.tax FROM emp_desig WHERE emp_desig.eno=103),
IF(emp_info.desig='exu',
(SELECT emp_desig.tax FROM emp_desig WHERE emp_desig.eno=104),0)))) FROM emp_info WHERE emp_info.eno=new.eno)),`ttotal`=((SELECT emp_sal.total FROM emp_sal WHERE emp_sal.eno=new.eno)-(emp_tax.tax)) WHERE emp_tax.eno=(SELECT emp_sal.eno FROM emp_sal WHERE emp_sal.eno=old.eno)
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `emp_tax`
--

CREATE TABLE `emp_tax` (
  `eno` int(5) NOT NULL,
  `tax` int(7) NOT NULL,
  `ttotal` int(7) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_tax`
--

INSERT INTO `emp_tax` (`eno`, `tax`, `ttotal`) VALUES
(17, 1511, 20079),
(18, 952, 18098),
(19, 1511, 20079),
(20, 2540, 22860),
(21, 952, 18098),
(22, 1511, 20079),
(23, 305, 14935),
(24, 305, 14935),
(25, 952, 18098),
(26, 952, 18098),
(27, 952, 18098),
(28, 1511, 20079),
(29, 305, 14935),
(30, 952, 18098),
(31, 1511, 20079);

-- --------------------------------------------------------

--
-- Structure for view `emp_all_info`
--
DROP TABLE IF EXISTS `emp_all_info`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `emp_all_info`  AS   (select `emp_info`.`eno` AS `Eno`,`emp_info`.`name` AS `emp_name`,`emp_info`.`desig` AS `emp_desig`,`emp_sal`.`sal` AS `emp_salary`,`emp_sal`.`da` AS `emp_da`,`emp_sal`.`hra` AS `emp_hra`,`emp_tax`.`tax` AS `emp_tx`,`emp_tax`.`ttotal` AS `emp_ttotal` from ((`emp_info` join `emp_sal`) join `emp_tax`) where `emp_info`.`eno` = `emp_sal`.`eno` and `emp_sal`.`eno` = `emp_tax`.`eno`)  ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `emp_desig`
--
ALTER TABLE `emp_desig`
  ADD PRIMARY KEY (`eno`);

--
-- Indexes for table `emp_info`
--
ALTER TABLE `emp_info`
  ADD PRIMARY KEY (`eno`);

--
-- Indexes for table `emp_sal`
--
ALTER TABLE `emp_sal`
  ADD PRIMARY KEY (`eno`);

--
-- Indexes for table `emp_tax`
--
ALTER TABLE `emp_tax`
  ADD PRIMARY KEY (`eno`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `emp_info`
--
ALTER TABLE `emp_info`
  MODIFY `eno` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `emp_sal`
--
ALTER TABLE `emp_sal`
  MODIFY `eno` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `emp_tax`
--
ALTER TABLE `emp_tax`
  MODIFY `eno` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `emp_sal`
--
ALTER TABLE `emp_sal`
  ADD CONSTRAINT `emp_sal_ibfk_1` FOREIGN KEY (`eno`) REFERENCES `emp_info` (`eno`);

--
-- Constraints for table `emp_tax`
--
ALTER TABLE `emp_tax`
  ADD CONSTRAINT `emp_tax_ibfk_1` FOREIGN KEY (`eno`) REFERENCES `emp_info` (`eno`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
