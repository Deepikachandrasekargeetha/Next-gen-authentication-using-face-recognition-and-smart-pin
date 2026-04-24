-- phpMyAdmin SQL Dump
-- version 2.11.6
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Apr 07, 2023 at 08:15 AM
-- Server version: 5.0.51
-- PHP Version: 5.2.6

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `1illusionmlutidb`
--

-- --------------------------------------------------------

--
-- Table structure for table `beneficiarytb`
--

CREATE TABLE `beneficiarytb` (
  `id` bigint(250) NOT NULL auto_increment,
  `UserName` varchar(250) NOT NULL,
  `AccName` varchar(250) NOT NULL,
  `AccountNo` varchar(250) NOT NULL,
  `IfscCode` varchar(250) NOT NULL,
  `BankName` varchar(250) NOT NULL,
  `Address` varchar(2000) NOT NULL,
  PRIMARY KEY  (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=2 ;

--
-- Dumping data for table `beneficiarytb`
--

INSERT INTO `beneficiarytb` (`id`, `UserName`, `AccName`, `AccountNo`, `IfscCode`, `BankName`, `Address`) VALUES
(1, 'priya', 'ishu', '254356', 'SBI09874', 'SBI', 'trichy');

-- --------------------------------------------------------

--
-- Table structure for table `multitb`
--

CREATE TABLE `multitb` (
  `id` bigint(10) NOT NULL auto_increment,
  `Account` varchar(250) NOT NULL,
  `UserName` varchar(250) NOT NULL,
  `status` varchar(250) NOT NULL,
  PRIMARY KEY  (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=5 ;

--
-- Dumping data for table `multitb`
--

INSERT INTO `multitb` (`id`, `Account`, `UserName`, `status`) VALUES
(1, '8765432345765656', 'sangeeth', 'Active'),
(2, '8765432345765656', 'san', 'Active'),
(3, '1234567890123', 'siddiq', 'Active'),
(4, '1234567890123', 'priya', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `regtb`
--

CREATE TABLE `regtb` (
  `id` bigint(50) NOT NULL auto_increment,
  `Name` varchar(250) NOT NULL,
  `Age` varchar(250) NOT NULL,
  `Mobile` varchar(250) NOT NULL,
  `Email` varchar(250) NOT NULL,
  `Address` varchar(500) NOT NULL,
  `AccountNo` varchar(250) NOT NULL,
  `UserName` varchar(250) NOT NULL,
  `Password` varchar(250) NOT NULL,
  `Pin` varchar(250) NOT NULL,
  `Status` varchar(250) NOT NULL,
  `Balance` decimal(20,2) NOT NULL,
  PRIMARY KEY  (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=6 ;

--
-- Dumping data for table `regtb`
--

INSERT INTO `regtb` (`id`, `Name`, `Age`, `Mobile`, `Email`, `Address`, `AccountNo`, `UserName`, `Password`, `Pin`, `Status`, `Balance`) VALUES
(1, 'sangeeth Kumar', '20', '9486365535', 'sangeeth5535@gmail.com', 'No 16, Samnath Plaza, Madurai Main Road, Melapudhur', '948636553535789', 'san', 'san', '1234', 'Active', '0.00'),
(2, 'priya', '21', '6382913757', 'priyadharshini3370@gmail.com', '45,kumbakonam', '26767688', 'priya', 'kathir', '1234', 'Active', '2000.00'),
(4, 'sangeeth', '20', '9486365535', 'sangeeth5535@gmail.com', 'no', '8765432345765656', 'sangeeth', 'sangeeth', '1234', 'Active', '0.00'),
(5, 'siddiq', '20', '7395889223', 'asarsiddiq08@gmail.com', 'trichy', '1234567890123', 'siddiq', '123', '1234', 'Active', '0.00');

-- --------------------------------------------------------

--
-- Table structure for table `temptb`
--

CREATE TABLE `temptb` (
  `id` bigint(10) NOT NULL auto_increment,
  `AccountNo` varchar(250) NOT NULL,
  `UserName` varchar(250) NOT NULL,
  `OTP` varchar(250) NOT NULL,
  PRIMARY KEY  (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=2 ;

--
-- Dumping data for table `temptb`
--

INSERT INTO `temptb` (`id`, `AccountNo`, `UserName`, `OTP`) VALUES
(1, '1234567890123', 'priya', '6916');

-- --------------------------------------------------------

--
-- Table structure for table `transtb`
--

CREATE TABLE `transtb` (
  `id` bigint(20) NOT NULL auto_increment,
  `UserName` varchar(250) NOT NULL,
  `AccountNo` varchar(250) NOT NULL,
  `BName` varchar(250) NOT NULL,
  `BAccountNo` varchar(250) NOT NULL,
  `Currency` varchar(250) NOT NULL,
  `Date` varchar(250) NOT NULL,
  `Hash1` varchar(250) NOT NULL,
  `Hash2` varchar(250) NOT NULL,
  `Type` varchar(250) NOT NULL,
  PRIMARY KEY  (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=4 ;

--
-- Dumping data for table `transtb`
--

INSERT INTO `transtb` (`id`, `UserName`, `AccountNo`, `BName`, `BAccountNo`, `Currency`, `Date`, `Hash1`, `Hash2`, `Type`) VALUES
(1, 'priya', '26767688', 'priya', '26767688', '10000', '2023-Apr-07', '0', '126DC9663D1775C97D97D40228A2D84EE695CEDFE533073983BA6595AD758A93', 'Deposit'),
(2, 'priya', '26767688', 'ishu', '254356', '4000', '2023-Apr-07', '126DC9663D1775C97D97D40228A2D84EE695CEDFE533073983BA6595AD758A93', '1E661D55BE56BCF42FDE71FE6D1C9D48D450C4BBC167A3AD5599DBD30C0D8778', 'Transaction'),
(3, 'priya', '26767688', 'priya', '26767688', '4000', '2023-Apr-07', '1E661D55BE56BCF42FDE71FE6D1C9D48D450C4BBC167A3AD5599DBD30C0D8778', '00457D3133F9FC326931C71C04081F8BB9E658B2CADB41D055FB65C5CECF2D08', 'Withdraw');
