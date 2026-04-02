-- phpMyAdmin SQL Dump
-- version 3.5.1
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Mar 08, 2017 at 05:47 AM
-- Server version: 5.5.24-log
-- PHP Version: 5.4.3

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `moni_enterprises`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_users`
--

CREATE TABLE IF NOT EXISTS `admin_users` (
  `username` varchar(32) NOT NULL DEFAULT '',
  `password` varchar(128) NOT NULL DEFAULT '',
  `last_logon` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `no_logon` int(11) NOT NULL DEFAULT '0',
  `fname` varchar(32) NOT NULL DEFAULT '',
  `lname` varchar(32) NOT NULL DEFAULT '',
  `address` varchar(255) NOT NULL DEFAULT '',
  `usertype` int(1) NOT NULL DEFAULT '0',
  `email` varchar(64) NOT NULL DEFAULT '',
  `image` varchar(255) NOT NULL DEFAULT '',
  `added_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`username`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin_users`
--

INSERT INTO `admin_users` (`username`, `password`, `last_logon`, `no_logon`, `fname`, `lname`, `address`, `usertype`, `email`, `image`, `added_on`, `modified_on`) VALUES
('himadri.aavictoria', '5pzaAzOs9YG/z/3m9vQCKrKRDIfOSMl+uHZwqPOUfi8=', '2014-12-13 16:03:24', 6, 'Himadri Shekhar', 'Roy', 'Barasat', 0, 'himadri.s.roy@ansysoft.com', '', '2014-12-02 19:46:53', '0000-00-00 00:00:00'),
('safikul', 'wx+4NRpG2gm7BtCIRUbnXxduLPJxyMFgITPWsj4wmQw=', '2017-03-04 14:37:15', 716, 'Safikul', 'Islam', 'Berhampore', 0, 'safikulislam@gmail.com', 'SAFIKUL-ISLAM-safikulW0Z49.jpg', '2014-12-15 10:10:42', '2015-03-08 14:29:26'),
('bappa', 'SnMqorWr2DcA+4adlbsJUh76KUv9EQGcGo7gU4Sq1Kg=', '0000-00-00 00:00:00', 0, 'Safikul', 'Islam', 'Barasat', 0, 'tuiih@gmail.com', '41HC7cVn7bL-bappaIOOGC.jpg', '2015-02-08 17:36:05', '0000-00-00 00:00:00'),
('Monihul', 'Iws9+pX4av8bt5EauKDE8hau+ZASIFAk51tVhpve7EE=', '2015-03-08 22:09:26', 1, 'Monihul', 'Moni', 'Barasat', 0, 'monihul@gmail.com', '', '2015-03-08 22:08:17', '0000-00-00 00:00:00'),
('mahabubar', 'fLGAAi5Ixl7F6ATLo/R0ldRYSWT4LoYSDmHlSTUo7JY=', '0000-00-00 00:00:00', 0, 'mahabubar', 'rahaman', 'kadambagachi', 0, 'mahbubrhaman@gmail.com', '', '2015-05-07 19:47:50', '0000-00-00 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `alter_particular`
--

CREATE TABLE IF NOT EXISTS `alter_particular` (
  `alt_id` int(15) NOT NULL AUTO_INCREMENT,
  `pp_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `design_no` varchar(35) NOT NULL,
  `labour_id` int(11) NOT NULL,
  `particular` varchar(35) NOT NULL,
  `quantity` int(3) NOT NULL,
  `pay_per_piece` decimal(8,2) NOT NULL,
  `total_pay` decimal(8,2) NOT NULL,
  `labour` varchar(40) NOT NULL,
  `alter_cause` varchar(300) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(30) NOT NULL,
  PRIMARY KEY (`alt_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=16 ;

--
-- Dumping data for table `alter_particular`
--

INSERT INTO `alter_particular` (`alt_id`, `pp_id`, `order_id`, `design_no`, `labour_id`, `particular`, `quantity`, `pay_per_piece`, `total_pay`, `labour`, `alter_cause`, `added_on`, `added_by`) VALUES
(13, 0, 1233, '5445', 10, 'suit', 2, '11.00', '22.00', '', 'test', '2016-03-28', ''),
(14, 0, 21, '2342', 6, 'blouse', 4, '34.00', '136.00', '', '', '2016-04-28', ''),
(15, 0, 22, '5445', 9, 'suit', 22, '12.00', '264.00', '', '', '2016-04-28', '');

-- --------------------------------------------------------

--
-- Table structure for table `alter_rate`
--

CREATE TABLE IF NOT EXISTS `alter_rate` (
  `arate_id` int(11) NOT NULL AUTO_INCREMENT,
  `design_no` varchar(32) NOT NULL,
  `particulars` varchar(60) NOT NULL,
  `particular_rate` decimal(8,2) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`arate_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=20 ;

--
-- Dumping data for table `alter_rate`
--

INSERT INTO `alter_rate` (`arate_id`, `design_no`, `particulars`, `particular_rate`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(8, '65432', 'Blause', '12.00', '2015-09-29', '', '0000-00-00', ''),
(9, '23421', 'Suit', '50.00', '2015-09-29', '', '0000-00-00', ''),
(10, '56743', 'Blause', '15.00', '2015-09-29', '', '0000-00-00', ''),
(11, '20022', 'Blause', '16.00', '2015-09-29', '', '0000-00-00', ''),
(12, '1234', 'Blause', '12.00', '2015-09-29', '', '0000-00-00', ''),
(13, '20022', 'Suit', '110.00', '2015-10-06', '', '0000-00-00', ''),
(14, '99999', 'Dopatta', '50.00', '2015-10-06', '', '0000-00-00', ''),
(15, '2344', 'Blause', '50.00', '2015-10-06', '', '0000-00-00', ''),
(16, 'SA4289', 'Blause', '12.00', '2015-12-24', '', '0000-00-00', ''),
(17, '11223', 'Blause', '12.00', '2016-02-09', '', '0000-00-00', ''),
(18, '12233', 'Dopatta', '21.00', '2016-02-16', '', '0000-00-00', ''),
(19, '767', 'Dopatta', '786.00', '2016-04-13', '', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `attendance_list`
--

CREATE TABLE IF NOT EXISTS `attendance_list` (
  `att_id` int(12) NOT NULL AUTO_INCREMENT,
  `aadhaar_no` varchar(50) NOT NULL,
  `entry_attendance` int(1) NOT NULL,
  `exit_attendance` int(1) NOT NULL,
  `entry_time` datetime NOT NULL,
  `exit_time` datetime NOT NULL,
  `amonth` varchar(20) NOT NULL,
  `ayear` varchar(20) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(60) NOT NULL,
  PRIMARY KEY (`att_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=13 ;

--
-- Dumping data for table `attendance_list`
--

INSERT INTO `attendance_list` (`att_id`, `aadhaar_no`, `entry_attendance`, `exit_attendance`, `entry_time`, `exit_time`, `amonth`, `ayear`, `added_on`, `added_by`) VALUES
(10, 'AD378', 1, 1, '2016-12-19 17:32:26', '2016-12-19 17:33:26', 'Dec', '2016', '2016-12-19', ''),
(11, '984278', 1, 1, '2016-12-19 18:19:32', '2016-12-19 18:33:22', 'Dec', '2016', '2016-12-19', ''),
(12, '762981', 1, 1, '2016-12-19 18:36:52', '2016-12-19 18:37:28', 'Dec', '2016', '2016-12-19', '');

-- --------------------------------------------------------

--
-- Table structure for table `colour_mst`
--

CREATE TABLE IF NOT EXISTS `colour_mst` (
  `colour_id` int(11) NOT NULL AUTO_INCREMENT,
  `colour_name` varchar(30) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(60) NOT NULL,
  PRIMARY KEY (`colour_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=6 ;

--
-- Dumping data for table `colour_mst`
--

INSERT INTO `colour_mst` (`colour_id`, `colour_name`, `added_on`, `added_by`) VALUES
(1, 'N.BLUE', '2016-12-26', 'safikul'),
(2, 'RED', '2016-12-26', 'safikul'),
(3, 'RANI', '2016-12-26', 'safikul'),
(4, 'FIROJI', '2016-12-26', 'safikul'),
(5, 'T.BLUE', '2016-12-26', 'safikul');

-- --------------------------------------------------------

--
-- Table structure for table `colour_table`
--

CREATE TABLE IF NOT EXISTS `colour_table` (
  `colour_id` int(11) NOT NULL AUTO_INCREMENT,
  `sample_id` int(11) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `fabric_name` varchar(60) NOT NULL,
  `colour_name` varchar(20) NOT NULL,
  `color_ratio` varchar(300) NOT NULL,
  `color_ratio_value` varchar(300) NOT NULL,
  `remarks` text NOT NULL,
  `upload_video` varchar(200) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`colour_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `computer_table`
--

CREATE TABLE IF NOT EXISTS `computer_table` (
  `computer_id` int(11) NOT NULL AUTO_INCREMENT,
  `status_id` int(11) NOT NULL,
  `order_id` varchar(32) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `store_managerId` int(11) NOT NULL,
  `employeeId` varchar(32) NOT NULL,
  `status` varchar(50) NOT NULL,
  `bill_no` varchar(32) NOT NULL,
  `colour` varchar(60) NOT NULL,
  `computer_design_no` varchar(200) NOT NULL,
  `quantity` int(11) NOT NULL,
  `total_stich` int(100) NOT NULL,
  `stich_rate` decimal(5,2) NOT NULL,
  `labour_cost` decimal(6,2) NOT NULL,
  `others_cost` decimal(6,2) NOT NULL,
  `work_time` text NOT NULL,
  `remarks` text NOT NULL,
  `order_date` date NOT NULL,
  `target_date` date NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(60) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(60) NOT NULL,
  `complete` varchar(32) NOT NULL,
  `final_result` varchar(32) NOT NULL,
  PRIMARY KEY (`computer_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=13 ;

--
-- Dumping data for table `computer_table`
--

INSERT INTO `computer_table` (`computer_id`, `status_id`, `order_id`, `design_no`, `store_managerId`, `employeeId`, `status`, `bill_no`, `colour`, `computer_design_no`, `quantity`, `total_stich`, `stich_rate`, `labour_cost`, `others_cost`, `work_time`, `remarks`, `order_date`, `target_date`, `added_on`, `added_by`, `modified_on`, `modified_by`, `complete`, `final_result`) VALUES
(7, 46, '79', 'ZZZA', 315, '333', 'Computer', '2', 'N.BLUE', 'ZZZA', 0, 0, '0.00', '0.00', '0.00', '', '', '2017-01-23', '2017-01-27', '2017-01-23', '', '2017-01-23', 'V25022015-1001', '3', 'Complete'),
(8, 46, '79', 'ZZZA', 315, '333', 'Computer', '3', 'N.BLUE', '', 4, 0, '0.00', '0.00', '0.00', '', '', '2017-01-31', '2017-02-02', '2017-01-31', '', '0000-00-00', '', '', 'Incomplete'),
(9, 47, '80', 'ZZZC', 315, '333', 'Computer', '4', 'RED', '', 10, 0, '0.00', '0.00', '0.00', '', '', '2017-01-31', '2017-02-02', '2017-01-31', '', '0000-00-00', '', '', 'Incomplete'),
(10, 47, '80', 'ZZZC', 315, '333', 'Computer', '5', 'FIROJI', 'ZZZC(1)', 0, 0, '0.00', '0.00', '0.00', '', '', '2017-02-28', '2017-03-02', '2017-02-28', '', '2017-02-28', 'V25022015-1001', '3', 'Complete'),
(11, 46, '79', 'ZZZA', 315, '333', 'Computer', '6', 'RANI', 'ZZZA1', 10, 0, '0.00', '0.00', '0.00', '', '', '2017-03-01', '2017-03-04', '2017-03-01', '', '0000-00-00', '', '', ''),
(12, 46, '79', 'ZZZA', 315, '333', 'Computer', '6', 'RED', 'ZZZA(2)', 3, 0, '0.00', '0.00', '0.00', '', '', '2017-03-01', '2017-03-04', '2017-03-01', '', '0000-00-00', '', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `countries`
--

CREATE TABLE IF NOT EXISTS `countries` (
  `countries_id` int(11) NOT NULL AUTO_INCREMENT,
  `countries_name` varchar(64) NOT NULL DEFAULT '',
  `countries_iso_code_2` char(2) NOT NULL DEFAULT '',
  `countries_iso_code_3` char(3) NOT NULL DEFAULT '',
  `address_format_id` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`countries_id`),
  KEY `IDX_COUNTRIES_NAME` (`countries_name`),
  FULLTEXT KEY `full_index_country` (`countries_name`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=253 ;

--
-- Dumping data for table `countries`
--

INSERT INTO `countries` (`countries_id`, `countries_name`, `countries_iso_code_2`, `countries_iso_code_3`, `address_format_id`) VALUES
(1, 'Afghanistan', 'AF', 'AFG', 1),
(2, 'Albania', 'AL', 'ALB', 1),
(3, 'Algeria', 'DZ', 'DZA', 1),
(4, 'American Samoa', 'AS', 'ASM', 1),
(5, 'Andorra', 'AD', 'AND', 1),
(6, 'Angola', 'AO', 'AGO', 1),
(7, 'Anguilla', 'AI', 'AIA', 1),
(8, 'Antarctica', 'AQ', 'ATA', 1),
(9, 'Antigua and Barbuda', 'AG', 'ATG', 1),
(10, 'Argentina', 'AR', 'ARG', 1),
(11, 'Armenia', 'AM', 'ARM', 1),
(12, 'Aruba', 'AW', 'ABW', 1),
(13, 'Australia', 'AU', 'AUS', 1),
(14, 'Austria', 'AT', 'AUT', 5),
(15, 'Azerbaijan', 'AZ', 'AZE', 1),
(16, 'Bahamas', 'BS', 'BHS', 1),
(17, 'Bahrain', 'BH', 'BHR', 1),
(18, 'Bangladesh', 'BD', 'BGD', 1),
(19, 'Barbados', 'BB', 'BRB', 1),
(20, 'Belarus', 'BY', 'BLR', 1),
(21, 'Belgium', 'BE', 'BEL', 1),
(22, 'Belize', 'BZ', 'BLZ', 1),
(23, 'Benin', 'BJ', 'BEN', 1),
(24, 'Bermuda', 'BM', 'BMU', 1),
(25, 'Bhutan', 'BT', 'BTN', 1),
(26, 'Bolivia', 'BO', 'BOL', 1),
(27, 'Bosnia and Herzegowina', 'BA', 'BIH', 1),
(28, 'Botswana', 'BW', 'BWA', 1),
(29, 'Bouvet Island', 'BV', 'BVT', 1),
(30, 'Brazil', 'BR', 'BRA', 1),
(31, 'British Indian Ocean Territory', 'IO', 'IOT', 1),
(32, 'Brunei Darussalam', 'BN', 'BRN', 1),
(33, 'Bulgaria', 'BG', 'BGR', 1),
(34, 'Burkina Faso', 'BF', 'BFA', 1),
(35, 'Burundi', 'BI', 'BDI', 1),
(36, 'Cambodia', 'KH', 'KHM', 1),
(37, 'Cameroon', 'CM', 'CMR', 1),
(38, 'Canada', 'CA', 'CAN', 1),
(39, 'Cape Verde', 'CV', 'CPV', 1),
(40, 'Cayman Islands', 'KY', 'CYM', 1),
(41, 'Central African Republic', 'CF', 'CAF', 1),
(42, 'Chad', 'TD', 'TCD', 1),
(43, 'Chile', 'CL', 'CHL', 1),
(44, 'China', 'CN', 'CHN', 1),
(45, 'Christmas Island', 'CX', 'CXR', 1),
(46, 'Cocos (Keeling) Islands', 'CC', 'CCK', 1),
(47, 'Colombia', 'CO', 'COL', 1),
(48, 'Comoros', 'KM', 'COM', 1),
(49, 'Congo', 'CG', 'COG', 1),
(50, 'Cook Islands', 'CK', 'COK', 1),
(51, 'Costa Rica', 'CR', 'CRI', 1),
(52, 'Cote D''Ivoire', 'CI', 'CIV', 1),
(53, 'Croatia', 'HR', 'HRV', 1),
(54, 'Cuba', 'CU', 'CUB', 1),
(55, 'Cyprus', 'CY', 'CYP', 1),
(56, 'Czech Republic', 'CZ', 'CZE', 1),
(57, 'Denmark', 'DK', 'DNK', 1),
(58, 'Djibouti', 'DJ', 'DJI', 1),
(59, 'Dominica', 'DM', 'DMA', 1),
(60, 'Dominican Republic', 'DO', 'DOM', 1),
(61, 'East Timor', 'TP', 'TMP', 1),
(62, 'Ecuador', 'EC', 'ECU', 1),
(63, 'Egypt', 'EG', 'EGY', 1),
(64, 'El Salvador', 'SV', 'SLV', 1),
(65, 'Equatorial Guinea', 'GQ', 'GNQ', 1),
(66, 'Eritrea', 'ER', 'ERI', 1),
(67, 'Estonia', 'EE', 'EST', 1),
(68, 'Ethiopia', 'ET', 'ETH', 1),
(69, 'Falkland Islands (Malvinas)', 'FK', 'FLK', 1),
(70, 'Faroe Islands', 'FO', 'FRO', 1),
(71, 'Fiji', 'FJ', 'FJI', 1),
(72, 'Finland', 'FI', 'FIN', 1),
(73, 'France', 'FR', 'FRA', 1),
(74, 'France, Metropolitan', 'FX', 'FXX', 1),
(75, 'French Guiana', 'GF', 'GUF', 1),
(76, 'French Polynesia', 'PF', 'PYF', 1),
(77, 'French Southern Territories', 'TF', 'ATF', 1),
(78, 'Gabon', 'GA', 'GAB', 1),
(79, 'Gambia', 'GM', 'GMB', 1),
(80, 'Georgia', 'GE', 'GEO', 1),
(81, 'Germany', 'DE', 'DEU', 5),
(82, 'Ghana', 'GH', 'GHA', 1),
(83, 'Gibraltar', 'GI', 'GIB', 1),
(84, 'Greece', 'GR', 'GRC', 1),
(85, 'Greenland', 'GL', 'GRL', 1),
(86, 'Grenada', 'GD', 'GRD', 1),
(87, 'Guadeloupe', 'GP', 'GLP', 1),
(88, 'Guam', 'GU', 'GUM', 1),
(89, 'Guatemala', 'GT', 'GTM', 1),
(90, 'Guinea', 'GN', 'GIN', 1),
(91, 'Guinea-bissau', 'GW', 'GNB', 1),
(92, 'Guyana', 'GY', 'GUY', 1),
(93, 'Haiti', 'HT', 'HTI', 1),
(94, 'Heard and Mc Donald Islands', 'HM', 'HMD', 1),
(95, 'Honduras', 'HN', 'HND', 1),
(96, 'Hong Kong', 'HK', 'HKG', 1),
(97, 'Hungary', 'HU', 'HUN', 1),
(98, 'Iceland', 'IS', 'ISL', 1),
(99, 'India', 'IN', 'IND', 1),
(100, 'Indonesia', 'ID', 'IDN', 1),
(101, 'Iran (Islamic Republic of)', 'IR', 'IRN', 1),
(102, 'Iraq', 'IQ', 'IRQ', 1),
(103, 'Ireland', 'IE', 'IRL', 1),
(104, 'Israel', 'IL', 'ISR', 1),
(105, 'Italy', 'IT', 'ITA', 1),
(106, 'Jamaica', 'JM', 'JAM', 1),
(107, 'Japan', 'JP', 'JPN', 1),
(108, 'Jordan', 'JO', 'JOR', 1),
(109, 'Kazakhstan', 'KZ', 'KAZ', 1),
(110, 'Kenya', 'KE', 'KEN', 1),
(111, 'Kiribati', 'KI', 'KIR', 1),
(112, 'Korea, Democratic People''s Republic of', 'KP', 'PRK', 1),
(113, 'Korea, Republic of', 'KR', 'KOR', 1),
(114, 'Kuwait', 'KW', 'KWT', 1),
(115, 'Kyrgyzstan', 'KG', 'KGZ', 1),
(116, 'Lao People''s Democratic Republic', 'LA', 'LAO', 1),
(117, 'Latvia', 'LV', 'LVA', 1),
(118, 'Lebanon', 'LB', 'LBN', 1),
(119, 'Lesotho', 'LS', 'LSO', 1),
(120, 'Liberia', 'LR', 'LBR', 1),
(121, 'Libyan Arab Jamahiriya', 'LY', 'LBY', 1),
(122, 'Liechtenstein', 'LI', 'LIE', 1),
(123, 'Lithuania', 'LT', 'LTU', 1),
(124, 'Luxembourg', 'LU', 'LUX', 1),
(125, 'Macau', 'MO', 'MAC', 1),
(126, 'Macedonia', 'MK', 'MKD', 1),
(127, 'Madagascar', 'MG', 'MDG', 1),
(128, 'Malawi', 'MW', 'MWI', 1),
(129, 'Malaysia', 'MY', 'MYS', 1),
(130, 'Maldives', 'MV', 'MDV', 1),
(131, 'Mali', 'ML', 'MLI', 1),
(132, 'Malta', 'MT', 'MLT', 1),
(133, 'Marshall Islands', 'MH', 'MHL', 1),
(134, 'Martinique', 'MQ', 'MTQ', 1),
(135, 'Mauritania', 'MR', 'MRT', 1),
(136, 'Mauritius', 'MU', 'MUS', 1),
(137, 'Mayotte', 'YT', 'MYT', 1),
(138, 'Mexico', 'MX', 'MEX', 1),
(139, 'Micronesia, Federated States of', 'FM', 'FSM', 1),
(140, 'Moldova, Republic of', 'MD', 'MDA', 1),
(141, 'Monaco', 'MC', 'MCO', 1),
(142, 'Mongolia', 'MN', 'MNG', 1),
(143, 'Montserrat', 'MS', 'MSR', 1),
(144, 'Morocco', 'MA', 'MAR', 1),
(145, 'Mozambique', 'MZ', 'MOZ', 1),
(146, 'Myanmar', 'MM', 'MMR', 1),
(147, 'Namibia', 'NA', 'NAM', 1),
(148, 'Nauru', 'NR', 'NRU', 1),
(149, 'Nepal', 'NP', 'NPL', 1),
(150, 'Netherlands', 'NL', 'NLD', 1),
(151, 'Netherlands Antilles', 'AN', 'ANT', 1),
(152, 'New Caledonia', 'NC', 'NCL', 1),
(153, 'New Zealand', 'NZ', 'NZL', 1),
(154, 'Nicaragua', 'NI', 'NIC', 1),
(155, 'Niger', 'NE', 'NER', 1),
(156, 'Nigeria', 'NG', 'NGA', 1),
(157, 'Niue', 'NU', 'NIU', 1),
(158, 'Norfolk Island', 'NF', 'NFK', 1),
(159, 'Northern Mariana Islands', 'MP', 'MNP', 1),
(160, 'Norway', 'NO', 'NOR', 1),
(161, 'Oman', 'OM', 'OMN', 1),
(162, 'Pakistan', 'PK', 'PAK', 1),
(163, 'Palau', 'PW', 'PLW', 1),
(164, 'Panama', 'PA', 'PAN', 1),
(165, 'Papua New Guinea', 'PG', 'PNG', 1),
(166, 'Paraguay', 'PY', 'PRY', 1),
(167, 'Peru', 'PE', 'PER', 1),
(168, 'Philippines', 'PH', 'PHL', 1),
(169, 'Pitcairn', 'PN', 'PCN', 1),
(170, 'Poland', 'PL', 'POL', 1),
(171, 'Portugal', 'PT', 'PRT', 1),
(172, 'Puerto Rico', 'PR', 'PRI', 1),
(173, 'Qatar', 'QA', 'QAT', 1),
(174, 'Reunion', 'RE', 'REU', 1),
(175, 'Romania', 'RO', 'ROM', 1),
(176, 'Russian Federation', 'RU', 'RUS', 1),
(177, 'Rwanda', 'RW', 'RWA', 1),
(178, 'Saint Kitts and Nevis', 'KN', 'KNA', 1),
(179, 'Saint Lucia', 'LC', 'LCA', 1),
(180, 'Saint Vincent and the Grenadines', 'VC', 'VCT', 1),
(181, 'Samoa', 'WS', 'WSM', 1),
(182, 'San Marino', 'SM', 'SMR', 1),
(183, 'Sao Tome and Principe', 'ST', 'STP', 1),
(184, 'Saudi Arabia', 'SA', 'SAU', 1),
(185, 'Senegal', 'SN', 'SEN', 1),
(186, 'Seychelles', 'SC', 'SYC', 1),
(187, 'Sierra Leone', 'SL', 'SLE', 1),
(188, 'Singapore', 'SG', 'SGP', 4),
(189, 'Slovakia (Slovak Republic)', 'SK', 'SVK', 1),
(190, 'Slovenia', 'SI', 'SVN', 1),
(191, 'Solomon Islands', 'SB', 'SLB', 1),
(192, 'Somalia', 'SO', 'SOM', 1),
(193, 'South Africa', 'ZA', 'ZAF', 1),
(194, 'South Georgia + South Sandwich Islands', 'GS', 'SGS', 1),
(195, 'Spain', 'ES', 'ESP', 3),
(196, 'Sri Lanka', 'LK', 'LKA', 1),
(197, 'St. Helena', 'SH', 'SHN', 1),
(198, 'St. Pierre and Miquelon', 'PM', 'SPM', 1),
(199, 'Sudan', 'SD', 'SDN', 1),
(200, 'Suriname', 'SR', 'SUR', 1),
(201, 'Svalbard and Jan Mayen Islands', 'SJ', 'SJM', 1),
(202, 'Swaziland', 'SZ', 'SWZ', 1),
(203, 'Sweden', 'SE', 'SWE', 1),
(204, 'Switzerland', 'CH', 'CHE', 1),
(205, 'Syrian Arab Republic', 'SY', 'SYR', 1),
(206, 'Taiwan', 'TW', 'TWN', 1),
(207, 'Tajikistan', 'TJ', 'TJK', 1),
(208, 'Tanzania, United Republic of', 'TZ', 'TZA', 1),
(209, 'Thailand', 'TH', 'THA', 1),
(210, 'Togo', 'TG', 'TGO', 1),
(211, 'Tokelau', 'TK', 'TKL', 1),
(212, 'Tonga', 'TO', 'TON', 1),
(213, 'Trinidad and Tobago', 'TT', 'TTO', 1),
(214, 'Tunisia', 'TN', 'TUN', 1),
(215, 'Turkey', 'TR', 'TUR', 1),
(216, 'Turkmenistan', 'TM', 'TKM', 1),
(217, 'Turks and Caicos Islands', 'TC', 'TCA', 1),
(218, 'Tuvalu', 'TV', 'TUV', 1),
(219, 'Uganda', 'UG', 'UGA', 1),
(220, 'Ukraine', 'UA', 'UKR', 1),
(221, 'United Arab Emirates', 'AE', 'ARE', 1),
(222, 'United Kingdom', 'GB', 'GBR', 1),
(223, 'United States', 'US', 'USA', 2),
(224, 'United States Minor Outlying Islands', 'UM', 'UMI', 1),
(225, 'Uruguay', 'UY', 'URY', 1),
(226, 'Uzbekistan', 'UZ', 'UZB', 1),
(227, 'Vanuatu', 'VU', 'VUT', 1),
(228, 'Vatican City State (Holy See)', 'VA', 'VAT', 1),
(229, 'Venezuela', 'VE', 'VEN', 1),
(230, 'Viet Nam', 'VN', 'VNM', 1),
(231, 'Virgin Islands (British)', 'VG', 'VGB', 1),
(232, 'Virgin Islands (U.S.)', 'VI', 'VIR', 1),
(233, 'Wallis and Futuna Islands', 'WF', 'WLF', 1),
(234, 'Western Sahara', 'EH', 'ESH', 1),
(235, 'Yemen', 'YE', 'YEM', 1),
(236, 'Yugoslavia', 'YU', 'YUG', 1),
(237, 'Zaire', 'ZR', 'ZAR', 1),
(238, 'Zambia', 'ZM', 'ZMB', 1),
(239, 'Zimbabwe', 'ZW', 'ZWE', 1);

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE IF NOT EXISTS `customer` (
  `customer_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_type_id` int(3) NOT NULL DEFAULT '1',
  `member_id` varchar(32) NOT NULL DEFAULT '0',
  `user_name` varchar(64) NOT NULL DEFAULT '',
  `email` varchar(96) NOT NULL DEFAULT '',
  `password` varchar(128) NOT NULL DEFAULT '',
  `fname` varchar(32) NOT NULL DEFAULT '',
  `lname` varchar(32) NOT NULL DEFAULT '',
  `gender` enum('male','female','na') NOT NULL DEFAULT 'na',
  `dob` date NOT NULL DEFAULT '0000-00-00',
  `status` enum('a','d') NOT NULL DEFAULT 'a',
  `image` varchar(128) NOT NULL DEFAULT '',
  `brief` varchar(255) NOT NULL DEFAULT '',
  `description` text NOT NULL,
  `organization` varchar(128) NOT NULL DEFAULT '',
  `featured` enum('Y','N') NOT NULL DEFAULT 'N',
  `profession` varchar(32) NOT NULL DEFAULT '',
  `sort_order` int(3) NOT NULL DEFAULT '0',
  `verification_no` varchar(64) DEFAULT NULL,
  `acc_verified` enum('Y','N') NOT NULL DEFAULT 'N',
  `verified_by` varchar(128) DEFAULT NULL,
  `verified_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `discount_offered` float(4,2) NOT NULL DEFAULT '0.00',
  `workas` varchar(20) NOT NULL,
  PRIMARY KEY (`customer_id`),
  FULLTEXT KEY `full_index_cus` (`fname`,`lname`,`user_name`,`image`,`brief`,`description`,`organization`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=337 ;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`customer_id`, `customer_type_id`, `member_id`, `user_name`, `email`, `password`, `fname`, `lname`, `gender`, `dob`, `status`, `image`, `brief`, `description`, `organization`, `featured`, `profession`, `sort_order`, `verification_no`, `acc_verified`, `verified_by`, `verified_on`, `discount_offered`, `workas`) VALUES
(315, 7, '4', 'Safikul', 'safikul@gmail.com', '6MXVRfgpdTR5EDP8zeUs7/3ZtOSwuJVHszPt6fNbf2w=', 'Bappa', 'Sk', 'male', '1988-04-09', 'a', '', '', '', '', 'Y', '', 1, 'V25022015-1001', 'Y', '', '2015-02-25 23:15:49', 0.00, 'In House'),
(316, 5, '5', 'Bappa', 'safikulislam@gmail.com', 'xkz1tHO0HVIvwQy6FjLEy+yiZ+Xlv+K0CDvK5Wv9Z4o=', 'bappa', 'Sk', 'male', '1988-04-09', 'a', 'Tulips-316KVIQP.jpg', '', '', '', 'Y', '', 2, 'V25022015-1316', 'Y', '', '2015-02-26 00:20:45', 0.00, 'In House'),
(317, 6, '6', 'KUDDUS', 'kadambagachi@gmail.com', 'jrzdtXKyF9dBg0fpkDovP+39AyM6p+1wP1fyVpZVDdY=', 'kuddus', 'ali', 'na', '0000-00-00', 'a', '', '', '', '', 'Y', 'manual', 3, 'V15032015-131', 'Y', '', '2015-03-21 16:42:17', 0.00, 'In House'),
(321, 5, '5', 'Mukul', 'mukul@gmail.com', 'kkKR8vb1Vm7+Adbv010fo7j+qBxLZg1uGk57sOTDH44=', 'Mukul', 'Md', 'na', '0000-00-00', 'a', '', '', '', '', 'Y', '', 4, 'V22032015-1318', 'Y', '', '2015-03-22 10:03:01', 0.00, 'In House'),
(322, 8, '8', 'Najrul', 'najrul@gmail.com', 'TzalA7/O5n8/XGBecKGIrsSU261N2wLR/RYNxmUXCaQ=', 'najrul', 'Islam', 'na', '0000-00-00', 'a', '', '', '', '', 'Y', '', 5, 'V07052015-1322', 'Y', '', '2015-05-07 20:13:10', 0.00, 'In House'),
(323, 9, '9', 'Aksar', 'aksar@gmail.com', '59xPjRVVtMPLZD2CHN/J5kP2Yg9ZzW5OBdZvoKNnRv8=', 'AKSAR', 'Md', 'na', '0000-00-00', 'a', '', '', '', '', 'Y', '', 6, 'V07052015-1323', 'Y', '', '2015-05-07 20:20:10', 0.00, 'In House'),
(324, 10, '10', 'John', 'info@gmail.com', 'MMTzZ0cH7tyjbrNkSzb2VTw+AENn+4vyrgFcgysofKY=', 'John', 'Hger', 'na', '0000-00-00', 'a', '', '', '', 'Moni enterprises', 'Y', 'Orderer', 7, 'V01062015-1324', 'Y', '', '2015-06-01 22:46:45', 0.00, 'In House'),
(325, 7, '7', 'Bappa', 'bappa@gmail.com', 'LQZlXueG4FPVC4NZEoXKu3k5QF30ayZJzvaB61SeLhg=', 'Safikul', 'Islam', 'na', '0000-00-00', 'a', '', '', '', 'Moni enterprises', 'Y', 'product manager', 8, 'V07062015-1325', 'Y', '', '2015-06-07 22:16:57', 0.00, 'In House'),
(326, 11, '11', 'Bappa', 'tuiih@gmail.com', 'JVu+/VtbYNxA9Qxwq7UXLNsxD/SqdMAfn83nfuDTyug=', 'Safikul', 'Islam', 'na', '0000-00-00', 'a', '', '', '', '', 'Y', '', 9, 'V24082015-1326', 'Y', '', '2015-08-24 23:18:25', 0.00, 'In House'),
(327, 15, '15', 'manoj', 'tuiih12@gmail.com', 'PhuPyZkBnUP9TOo2obf978P4BLxl0eFuJD9qki+N7uM=', 'manoj', 'Sk', 'na', '0000-00-00', 'a', '', '', '', '', 'Y', '', 10, 'V26082015-1327', 'Y', '', '2015-08-26 15:40:44', 0.00, 'In House'),
(328, 6, '6', 'Mattjon', 'matt@gmail.com', '+1wCDu67RpBYBw291/Uy7cB6lDPa+8gkXYJRiE/VozI=', 'matt', 'jonson', 'na', '0000-00-00', 'a', '', '', '', '', 'Y', '', 11, 'V28082015-1328', 'Y', '', '2015-08-29 00:19:26', 0.00, 'In House'),
(329, 8, '8', 'absgr', 'absgr@gmail.com', 'BIoUU2eKLkmTZZnB5IJoM1gV8os69w9Sq1FlyGLeHSU=', 'asg', 'br', 'na', '0000-00-00', 'a', '', '', '', '', 'Y', '', 12, 'V19092015-1329', 'Y', '', '2015-09-19 20:43:53', 0.00, 'In House'),
(330, 16, '16', 'awsde', 'asedr@gmail.com', 'd0hNk2Kp40WLRnsbU1Upc87NnZQx+/V8jFsBsAwxWdg=', 'aser', 'der', 'na', '0000-00-00', 'a', '', '', '', '', 'Y', '', 13, 'V20092015-1330', 'Y', '', '2015-09-20 09:28:40', 0.00, 'In House'),
(331, 17, '17', 'Packer 1', 'trgeyu@gmail.com', 'Twx6ZdnUeQ+CVssT38qh6fRrw3r/pRs4lfpa3yKg7NY=', 'trhdj', 'bhsj', 'na', '0000-00-00', 'a', '', '', '', '', 'Y', '', 14, 'V20092015-1331', 'Y', '', '2015-09-20 09:29:57', 0.00, 'In House'),
(332, 15, '15', 'John', 'john@gmail.com', 'JMxIFrtLWTEFoOr4qyRhdDOhQoQ3a7tr2zOKV1BsgJY=', 'john', 'jack', 'na', '0000-00-00', 'a', '', '', '', '', 'Y', '', 15, 'V29092015-1332', 'Y', '', '2015-09-30 00:04:28', 0.00, 'In House'),
(333, 13, '13', 'John', 'johnpage@gmail.com', '5/ud2UBzx0OYFZGktojISAM3BSQjfNzwSpctQMDQjVk=', 'john', 'Islam', 'na', '0000-00-00', 'a', '', '', '', '', 'Y', '', 16, 'V08102015-1333', 'Y', '', '2015-10-09 00:05:41', 0.00, 'In House'),
(334, 14, '14', 'matt', 'mattew@gmail.com', '4GIs+JZW8q7FRK4forXOxttE15QGoIHY0I1lYVcWCQM=', 'matt', 'page', 'na', '0000-00-00', 'a', '', '', '', '', 'Y', '', 17, 'V08102015-1334', 'Y', '', '2015-10-09 00:22:29', 0.00, 'In House'),
(335, 12, '12', 'John', 'nbgf@gmail.com', 'Cz5C+gvnV2U2EkCwNg65R478p6jMyh78iBuhK5rfXCY=', 'john', 'br', 'na', '0000-00-00', 'a', '', '', '', 'Newsforshopping', 'Y', '', 18, 'V03112015-1335', 'Y', '', '2015-11-03 23:47:38', 0.00, 'In House'),
(336, 10, '10', 'Bappa', 'bappask@gmail.com', 'N8ImyprH8WPmZ8GaFogZTNl5Z9TN/zm1oA5V/G+HQeo=', 'Bappa1', 'Sk', 'male', '1988-04-09', 'a', '', '', '', '', 'Y', '', 19, 'V22082016-1336', 'Y', '', '2016-08-23 00:08:28', 0.00, 'In House');

-- --------------------------------------------------------

--
-- Table structure for table `customer_address`
--

CREATE TABLE IF NOT EXISTS `customer_address` (
  `customer_id` int(11) NOT NULL AUTO_INCREMENT,
  `address1` varchar(64) NOT NULL DEFAULT '',
  `address2` varchar(64) DEFAULT NULL,
  `address3` varchar(64) DEFAULT NULL,
  `town_id` varchar(123) NOT NULL,
  `county_id` int(11) NOT NULL DEFAULT '0',
  `province_id` varchar(123) NOT NULL,
  `postal_code` varchar(16) NOT NULL DEFAULT '',
  `countries_id` varchar(123) NOT NULL,
  `phone1` varchar(20) NOT NULL DEFAULT '',
  `phone2` varchar(20) DEFAULT NULL,
  `fax` varchar(20) DEFAULT NULL,
  `mobile` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`customer_id`),
  FULLTEXT KEY `full_index_address` (`address1`,`address2`,`address3`,`postal_code`,`phone1`,`phone2`,`fax`,`mobile`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=337 ;

--
-- Dumping data for table `customer_address`
--

INSERT INTO `customer_address` (`customer_id`, `address1`, `address2`, `address3`, `town_id`, `county_id`, `province_id`, `postal_code`, `countries_id`, `phone1`, `phone2`, `fax`, `mobile`) VALUES
(315, 'Barasat', '', '', '0', 0, '0', '1233', '99', '98316365356', '', '', '2341668'),
(316, 'Barasat', '', '', '0', 0, '0', '1233', '99', '98316365356', '', '', ''),
(317, 'kadambagachi', '', '', '', 0, '0', '70015', '99', '9836664676', '', '', '9836664676'),
(321, 'Kadam Gachi,Barasat', '', '', '', 0, '0', '700125', '99', '7890096655', '', '', '7890096655'),
(322, 'sohai', '', '', '', 0, '0', '700125', '99', '8513007253', '', '', '8513007253'),
(323, 'kadambagachi', '', '', '', 0, '0', '700125', '99', '8513007253', '', '', '8513007253'),
(324, 'Barasat', '', '', '', 0, '0', '700125', '99', '98316365356', '', '', '8513007253'),
(325, 'Barasat', '', '', '', 0, '0', '700125', '99', '98316365356', '', '123', '8513007253'),
(326, 'Barasat', '', '', '', 0, '0', '1233', '99', '98316365356', '', '', ''),
(327, 'Barasat', '', '', '', 0, '0', '1233', '99', '98316365356', '', '003345', ''),
(328, 'Barasat', '', '', '', 0, '0', '1233', '99', '98316365356', '', '', ''),
(329, 'kolkata', '', '', '', 0, '0', '477282', '99', '6736422', '', '389', '57389'),
(330, 'Barasat', '', '', '', 0, '0', '885', '99', '6736422', '', '', '57389'),
(331, 'Barasat', '', '', '', 0, '0', '885', '99', '6736422', '', '', '57389'),
(332, 'Barasat', '', '', '', 0, '0', '885', '99', '6736422', '', '', '57389'),
(333, 'Barasat', '', '', '', 0, '0', '477282', '99', '6736422', '', '', '57389'),
(334, 'Barasat', '', '', '', 0, '0', '885', '99', '6736422', '', '', '57389'),
(335, 'Barasat', '', '', '', 0, '0', '885', '10', '6736422', '', '389', ''),
(336, 'Kolkata', '', '', '0', 0, '0', '700124', '99', '9831697684', '', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `customer_info`
--

CREATE TABLE IF NOT EXISTS `customer_info` (
  `info_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) NOT NULL DEFAULT '0',
  `no_logon` int(11) NOT NULL DEFAULT '0',
  `last_logon` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `added_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`info_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=337 ;

--
-- Dumping data for table `customer_info`
--

INSERT INTO `customer_info` (`info_id`, `customer_id`, `no_logon`, `last_logon`, `added_on`, `modified_on`) VALUES
(315, 315, 355, '2017-03-04 14:23:29', '2015-02-25 23:15:49', '0000-00-00 00:00:00'),
(316, 316, 76, '2016-10-16 19:54:14', '2015-02-26 00:20:45', '0000-00-00 00:00:00'),
(317, 317, 3, '2015-03-15 21:48:25', '2015-03-15 21:38:49', '2015-03-21 16:42:17'),
(321, 321, 2, '2015-03-22 10:03:56', '2015-03-22 10:03:01', '0000-00-00 00:00:00'),
(322, 322, 1, '2015-05-07 20:13:10', '2015-05-07 20:13:10', '0000-00-00 00:00:00'),
(323, 323, 1, '2015-05-07 20:20:10', '2015-05-07 20:20:10', '0000-00-00 00:00:00'),
(324, 324, 49, '2016-02-08 00:33:16', '2015-06-01 22:46:45', '0000-00-00 00:00:00'),
(325, 325, 1, '2015-06-07 22:16:57', '2015-06-07 22:16:57', '0000-00-00 00:00:00'),
(326, 326, 1, '2015-08-24 23:18:25', '2015-08-24 23:18:25', '0000-00-00 00:00:00'),
(327, 327, 1, '2015-08-26 15:40:45', '2015-08-26 15:40:45', '0000-00-00 00:00:00'),
(328, 328, 1, '2015-08-29 00:19:26', '2015-08-29 00:19:26', '0000-00-00 00:00:00'),
(329, 329, 1, '2015-09-19 20:43:53', '2015-09-19 20:43:53', '0000-00-00 00:00:00'),
(330, 330, 1, '2015-09-20 09:28:40', '2015-09-20 09:28:40', '0000-00-00 00:00:00'),
(331, 331, 1, '2015-09-20 09:29:57', '2015-09-20 09:29:57', '0000-00-00 00:00:00'),
(332, 332, 1, '2015-09-30 00:04:28', '2015-09-30 00:04:28', '0000-00-00 00:00:00'),
(333, 333, 1, '2015-10-09 00:05:41', '2015-10-09 00:05:41', '0000-00-00 00:00:00'),
(334, 334, 1, '2015-10-09 00:22:29', '2015-10-09 00:22:29', '0000-00-00 00:00:00'),
(335, 335, 1, '2015-11-03 23:47:38', '2015-11-03 23:47:38', '0000-00-00 00:00:00'),
(336, 336, 91, '2017-01-12 10:23:43', '2016-08-23 00:08:28', '0000-00-00 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `customer_type`
--

CREATE TABLE IF NOT EXISTS `customer_type` (
  `customer_type_id` int(3) NOT NULL AUTO_INCREMENT,
  `parent_id` int(5) NOT NULL DEFAULT '0',
  `cus_type` varchar(64) NOT NULL,
  `cus_type_code` varchar(16) NOT NULL,
  `remarks` mediumtext,
  `images` varchar(255) DEFAULT NULL,
  `added_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`customer_type_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=22 ;

--
-- Dumping data for table `customer_type`
--

INSERT INTO `customer_type` (`customer_type_id`, `parent_id`, `cus_type`, `cus_type_code`, `remarks`, `images`, `added_on`, `modified_on`) VALUES
(4, 0, 'Manager', '', '', NULL, '2015-02-25 23:13:43', '0000-00-00 00:00:00'),
(5, 0, 'store_manager', '', '', NULL, '2015-02-26 00:19:36', '0000-00-00 00:00:00'),
(6, 0, 'acountent', '', '', NULL, '2015-03-15 21:35:18', '0000-00-00 00:00:00'),
(7, 0, 'product_manager', '', '', NULL, '2015-03-16 02:59:22', '0000-00-00 00:00:00'),
(8, 0, 'Dyear', '', '', NULL, '2015-05-07 20:11:14', '2015-06-05 20:56:13'),
(9, 0, 'Cutting Master', '', '', NULL, '2015-05-07 20:17:58', '0000-00-00 00:00:00'),
(10, 0, 'rozelle_orderer', '', '', NULL, '2015-06-01 22:44:39', '0000-00-00 00:00:00'),
(11, 0, 'Hand', '', '', NULL, '2015-08-24 23:10:28', '0000-00-00 00:00:00'),
(12, 0, 'Manual', '', '', NULL, '2015-08-26 00:55:10', '0000-00-00 00:00:00'),
(13, 0, 'Computer', '', '', NULL, '2015-08-26 00:57:06', '0000-00-00 00:00:00'),
(14, 0, 'Kali Cutting', '', '', NULL, '2015-08-26 00:57:46', '0000-00-00 00:00:00'),
(15, 0, 'Final Stiching', '', '', NULL, '2015-08-26 00:58:15', '0000-00-00 00:00:00'),
(16, 0, 'Iron', '', '', NULL, '2015-08-26 00:58:44', '0000-00-00 00:00:00'),
(17, 0, 'Paking', '', '', NULL, '2015-08-26 00:59:00', '0000-00-00 00:00:00'),
(18, 0, 'mepdoc admin', '', '', NULL, '2016-11-08 11:07:15', '0000-00-00 00:00:00'),
(19, 0, 'mepdoc user', '', '', NULL, '2016-11-08 11:08:16', '0000-00-00 00:00:00'),
(20, 6, 'Acc Manager', '', '', NULL, '2016-11-21 12:07:41', '0000-00-00 00:00:00'),
(21, 13, 'test.', '', '', NULL, '2016-11-21 12:51:04', '0000-00-00 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `design_categories`
--

CREATE TABLE IF NOT EXISTS `design_categories` (
  `cat_id` int(8) NOT NULL AUTO_INCREMENT,
  `categories_name` varchar(200) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(60) NOT NULL,
  PRIMARY KEY (`cat_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=10 ;

--
-- Dumping data for table `design_categories`
--

INSERT INTO `design_categories` (`cat_id`, `categories_name`, `added_on`, `added_by`) VALUES
(1, 'Anarkali', '2016-12-28', 'safikul'),
(2, 'Western', '2016-12-28', 'safikul'),
(3, 'State Pattern', '2016-12-28', 'safikul'),
(4, 'Sarara', '2016-12-28', 'safikul'),
(5, 'Kurti', '2016-12-28', 'safikul'),
(6, 'Jacket Pattern', '2016-12-28', 'safikul'),
(7, 'Princes Jacket', '2016-12-28', 'safikul'),
(8, 'Kurti Pattern', '2016-12-28', 'safikul'),
(9, 'Garara Suit', '2016-12-28', 'safikul');

-- --------------------------------------------------------

--
-- Table structure for table `dyeing_table`
--

CREATE TABLE IF NOT EXISTS `dyeing_table` (
  `dyeing_id` int(11) NOT NULL AUTO_INCREMENT,
  `status_id` int(11) NOT NULL,
  `order_id` varchar(32) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `store_managerId` int(11) NOT NULL,
  `employeeId` varchar(32) NOT NULL,
  `bill_no` varchar(32) NOT NULL,
  `status` varchar(50) NOT NULL,
  `fabric_type` varchar(60) NOT NULL,
  `quantity` int(11) NOT NULL,
  `colour` varchar(60) NOT NULL,
  `remarks` text NOT NULL,
  `order_date` date NOT NULL,
  `target_date` date NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(60) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(60) NOT NULL,
  `complete` int(11) NOT NULL,
  `final_result` varchar(32) NOT NULL,
  PRIMARY KEY (`dyeing_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=10 ;

--
-- Dumping data for table `dyeing_table`
--

INSERT INTO `dyeing_table` (`dyeing_id`, `status_id`, `order_id`, `design_no`, `store_managerId`, `employeeId`, `bill_no`, `status`, `fabric_type`, `quantity`, `colour`, `remarks`, `order_date`, `target_date`, `added_on`, `added_by`, `modified_on`, `modified_by`, `complete`, `final_result`) VALUES
(3, 46, '79', 'ZZZA', 315, '322', '15', 'Dyeing', 'Jorjet', 10, 'N.BLUE', '', '2017-01-23', '2017-01-26', '2017-01-23', 'Safikul', '0000-00-00', '', 0, 'Incomplete'),
(4, 47, '80', 'ZZZC', 315, '322', '16', 'Dyeing', 'Art', 0, 'N.BLUE', '', '2017-02-03', '2017-02-04', '2017-02-03', 'Safikul', '2017-02-15', 'V25022015-1001', 10, 'Complete'),
(5, 47, '80', 'ZZZC', 315, '322', '17', 'Dyeing', 'Art', 0, 'N.BLUE', '', '2017-02-03', '2017-02-05', '2017-02-03', 'Safikul', '2017-02-15', 'V25022015-1001', 10, 'Complete'),
(6, 47, '80', 'ZZZC', 315, '322', '18', 'Dyeing', 'Art', 0, 'N.BLUE', '', '2017-02-03', '2017-02-05', '2017-02-03', 'Safikul', '2017-02-15', 'V25022015-1001', 10, 'Complete'),
(7, 47, '80', 'ZZZC', 315, '322', '19', 'Dyeing', 'Art Georgette', 0, 'N.BLUE', '', '2017-02-03', '2017-02-05', '2017-02-03', 'Safikul', '2017-02-15', 'V25022015-1001', 10, 'Complete'),
(8, 47, '80', 'ZZZC', 315, '322', '20', 'Dyeing', 'Art Georgette', 0, 'N.BLUE', '', '2017-02-03', '2017-02-09', '2017-02-03', 'Safikul', '2017-02-15', 'V25022015-1001', 30, 'Complete'),
(9, 49, '82', '4672', 315, '322', '', 'Dyeing', 'Art Georgette', 0, '', '2017-02-15', '2017-02-18', '0000-00-00', '2017-02-15', '', '2017-02-15', 'V25022015-1001', 10, 'Complete');

-- --------------------------------------------------------

--
-- Table structure for table `dye_rate_chart`
--

CREATE TABLE IF NOT EXISTS `dye_rate_chart` (
  `drate_chart_id` int(50) NOT NULL AUTO_INCREMENT,
  `worker_type` varchar(32) NOT NULL,
  `fabric_name` varchar(32) NOT NULL,
  `rate` decimal(8,2) NOT NULL,
  `work_time` float NOT NULL,
  `remarks` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`drate_chart_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=12 ;

--
-- Dumping data for table `dye_rate_chart`
--

INSERT INTO `dye_rate_chart` (`drate_chart_id`, `worker_type`, `fabric_name`, `rate`, `work_time`, `remarks`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(3, 'In House', 'Jorjet', '22.00', 1.2, '', '2016-01-01', '', '0000-00-00', ''),
(4, 'In House', 'wool', '25.00', 1, '', '2016-01-01', '', '0000-00-00', ''),
(8, 'In House', 'test fab', '20.00', 1, '', '2017-01-18', '', '0000-00-00', ''),
(9, 'Vendor', 'wool', '20.00', 1, '', '2017-01-18', '', '0000-00-00', ''),
(10, 'Vendor', 'Art Georgette', '10.00', 0, '', '2017-02-03', '', '0000-00-00', ''),
(11, 'In House', 'Art Georgette', '5.00', 0, '', '2017-02-03', '', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `email_subscriber`
--

CREATE TABLE IF NOT EXISTS `email_subscriber` (
  `subscriber_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) NOT NULL DEFAULT '0',
  `cat_id` smallint(3) NOT NULL DEFAULT '1',
  `email` varchar(96) NOT NULL DEFAULT '',
  `fname` varchar(50) NOT NULL DEFAULT '',
  `lname` varchar(50) NOT NULL DEFAULT '',
  `company` varchar(128) NOT NULL DEFAULT '',
  `phone` varchar(20) NOT NULL DEFAULT '',
  `added_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `status` enum('a','d') NOT NULL DEFAULT 'a',
  `verification_no` varchar(64) DEFAULT NULL,
  `acc_verified` enum('Y','N') NOT NULL DEFAULT 'Y',
  `verified_by` varchar(128) DEFAULT NULL,
  `verified_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`subscriber_id`),
  FULLTEXT KEY `full_index_subs` (`email`,`fname`,`lname`,`company`,`phone`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=21 ;

-- --------------------------------------------------------

--
-- Table structure for table `employee`
--

CREATE TABLE IF NOT EXISTS `employee` (
  `emp_id` int(11) NOT NULL AUTO_INCREMENT,
  `emp_type_id` int(3) NOT NULL DEFAULT '1',
  `emp_name` varchar(164) NOT NULL DEFAULT '',
  `emp_mobile` varchar(14) NOT NULL,
  `email` varchar(96) NOT NULL DEFAULT '',
  `adhar_no` varchar(30) NOT NULL,
  `password` varchar(128) NOT NULL DEFAULT '',
  `fname` varchar(100) NOT NULL DEFAULT '',
  `lname` varchar(50) NOT NULL DEFAULT '',
  `guardian` varchar(120) NOT NULL DEFAULT '',
  `marital_status` enum('married','unmarried','na') NOT NULL DEFAULT 'na',
  `gender` enum('male','female','na') NOT NULL DEFAULT 'na',
  `dob` date NOT NULL DEFAULT '0000-00-00',
  `photo_img` varchar(128) NOT NULL DEFAULT '',
  `adhar_img` varchar(255) NOT NULL DEFAULT '',
  `votar_img` varchar(255) NOT NULL DEFAULT '',
  `factory` varchar(128) NOT NULL DEFAULT '',
  `work_under` varchar(128) NOT NULL DEFAULT '',
  `worker_type` varchar(20) NOT NULL,
  `sort_order` int(3) NOT NULL DEFAULT '0',
  `acc_verified` enum('Y','N') NOT NULL DEFAULT 'N',
  `verified_by` varchar(128) DEFAULT NULL,
  `verified_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `status` enum('a','d') NOT NULL DEFAULT 'a',
  `total_income` decimal(20,2) NOT NULL,
  `added_by` varchar(100) NOT NULL,
  `added_on` date NOT NULL,
  `modified_by` varchar(100) NOT NULL,
  `modified_on` date NOT NULL,
  PRIMARY KEY (`emp_id`),
  FULLTEXT KEY `full_index_cus` (`fname`,`lname`,`emp_name`,`photo_img`,`factory`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=13 ;

--
-- Dumping data for table `employee`
--

INSERT INTO `employee` (`emp_id`, `emp_type_id`, `emp_name`, `emp_mobile`, `email`, `adhar_no`, `password`, `fname`, `lname`, `guardian`, `marital_status`, `gender`, `dob`, `photo_img`, `adhar_img`, `votar_img`, `factory`, `work_under`, `worker_type`, `sort_order`, `acc_verified`, `verified_by`, `verified_on`, `status`, `total_income`, `added_by`, `added_on`, `modified_by`, `modified_on`) VALUES
(6, 5, 'Safikul Islam', '9831697684', 'newsforshopping@gmail.com', 'AD378', 'h9TAVFP5Xq+wirtFo+FttsTcGo9eOnRK/ZqryvmaeXs=', 'Safikul', 'Islam', 'Mostafa sk', 'unmarried', 'male', '1998-11-21', 'SAFIKUL-ISLAM-6CILQT.jpg', 'logonfs-6WNEXH.png', 'logo2-6HZU52.PNG', 'monienterprises', '', 'inhouse', 0, 'N', '', '0000-00-00 00:00:00', 'a', '0.00', 'Safikul Islam', '2016-11-21', '', '0000-00-00'),
(7, 18, 'Safikul Sk', '8759034233', 'webtechhelp.org@gmail.com', '67234988', 'Aq6FBxjA5I0aC7Dxkvhj2C4qIVMYpwuTwv4cDkuKQ9c=', 'Bappa', 'Sk', 'Mostafa sk', 'unmarried', 'male', '1992-11-09', 'alaska-810433_1920-7WRCTG.jpg', 'beach-772809_1920-79OU9I.jpg', 'nepal-1309205_1920-7ZP3IS.jpg', 'hmdad', '', 'inhouse', 0, 'N', '', '0000-00-00 00:00:00', 'a', '0.00', 'Bappa Sk', '2016-11-25', '', '0000-00-00'),
(8, 16, 'Farman', '9051661648', 'farman@gmail.com', '762981', 'ysoTht/PbnAJDUUH/NMZBLW7NWp/TgJ/TLvCZzjdcnI=', 'Farman', 'Ali', 'Nowajesh ali', 'married', 'male', '1980-12-10', '2-8HWBSO.jpeg', '1816725_1479702328235-86W1OW.jpg', '1812863_1480955495280-8RJTM1.jpg', 'hmdad', '', 'inhouse', 0, 'N', '', '0000-00-00 00:00:00', 'a', '0.00', 'Farman', '2016-12-13', '', '0000-00-00'),
(9, 24, 'Dyer 1', '8172076625', 'dyer1@gmail.com', '984278', 'b9AMVqkg8L3bC4QcRXMxPpOmaH5AR5iUEEP5fJGynh8=', 'Dyer', '123', 'Dyer76', 'married', 'male', '1988-12-23', '003-(1)-9KY00T.jpg', '004-(1)-9FBJJ3.jpg', '003-(1)-9QIF91.jpg', 'hmdad', '', 'inhouse', 0, 'N', '', '0000-00-00 00:00:00', 'a', '0.00', 'Dyer 1', '2016-12-13', '', '0000-00-00'),
(10, 21, 'Hand1', '9182745367', 'hand1@gmail.com', '4245567', 'CIxSU2YUjXzhwizQrX123E4G6rY2Bou46t25p6ICtkw=', 'Hand1', '123', 'Hand2567', 'married', 'male', '1988-12-23', '003-(2)-109OR4A.jpg', '007-(1)-1031GSR.jpg', '004_594x261-10T2CII.jpg', 'hmdad', '', 'inhouse', 0, 'N', '', '0000-00-00 00:00:00', 'a', '0.00', 'Hand1', '2016-12-13', '', '0000-00-00'),
(11, 22, 'Manual1', '9734437888', 'manual1@gmail.com', '42675432', '4snlSjoeSCpTC4Q7rfpDoN7PKN1zDnctc+S0eEy2vWU=', 'Manual', '12577', 'Manual2567', 'married', 'male', '1988-12-08', '003-(2)-118IAH8.jpg', '007-11KE1EA.jpg', '004-11JVTWJ.jpg', 'hmdad', '', 'inhouse', 0, 'N', '', '0000-00-00 00:00:00', 'a', '0.00', 'Manual1', '2016-12-13', '', '0000-00-00'),
(12, 23, 'Computer1', '9843113452', 'computer1@gmail.com', '2348213', 'UtQRj7j/O5w0IZiAu7M5gp8+N78wgXNDBAFSoFh7hr8=', 'Computer', '165', 'Computer2551', 'married', 'male', '1988-12-23', '003-(1)-12255RZ.jpg', '001-12C72O4.jpg', '004-12ROLI5.jpg', 'hmdad', '', 'inhouse', 0, 'N', '', '0000-00-00 00:00:00', 'a', '0.00', 'Computer1', '2016-12-13', '', '0000-00-00');

-- --------------------------------------------------------

--
-- Table structure for table `emp_address`
--

CREATE TABLE IF NOT EXISTS `emp_address` (
  `emp_id` int(11) NOT NULL AUTO_INCREMENT,
  `address1` varchar(64) NOT NULL DEFAULT '',
  `address2` varchar(64) DEFAULT NULL,
  `address3` varchar(64) DEFAULT NULL,
  `town` varchar(123) NOT NULL,
  `postal_code` varchar(16) NOT NULL DEFAULT '',
  `country` varchar(12) NOT NULL,
  PRIMARY KEY (`emp_id`),
  FULLTEXT KEY `full_index_address` (`address1`,`address2`,`address3`,`postal_code`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=13 ;

--
-- Dumping data for table `emp_address`
--

INSERT INTO `emp_address` (`emp_id`, `address1`, `address2`, `address3`, `town`, `postal_code`, `country`) VALUES
(7, 'Barasat, Kolkata', '', '', 'Barasat', '700124', 'India'),
(6, 'Barasat, Kolkata', 'kolkata', '', 'Barasat', '700124', 'India'),
(8, 'Jagadighata', '', '', 'Barasat', '700124', 'India'),
(9, 'Barasat, Kolkata', '', '', 'Barasat', '700124', 'India'),
(10, 'Barasat, Kolkata', '', '', 'Barasat', '700124', 'India'),
(11, 'Barasat, Kolkata', '', '', 'Barasat', '700124', 'India'),
(12, 'Barasat, Kolkata', 'barast', '', 'Barasat', '700124', 'India');

-- --------------------------------------------------------

--
-- Table structure for table `emp_advance`
--

CREATE TABLE IF NOT EXISTS `emp_advance` (
  `adv_id` int(11) NOT NULL AUTO_INCREMENT,
  `pb_id` int(11) NOT NULL,
  `adv_amount` decimal(8,2) NOT NULL,
  `remarks` varchar(300) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(60) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(60) NOT NULL,
  PRIMARY KEY (`adv_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=3 ;

--
-- Dumping data for table `emp_advance`
--

INSERT INTO `emp_advance` (`adv_id`, `pb_id`, `adv_amount`, `remarks`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 4, '1000.00', '', '2016-12-12', 'safikul', '0000-00-00', ''),
(2, 4, '2000.00', '', '2016-12-13', 'safikul', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `emp_duty_salary`
--

CREATE TABLE IF NOT EXISTS `emp_duty_salary` (
  `sal_id` int(11) NOT NULL AUTO_INCREMENT,
  `pb_id` int(11) NOT NULL,
  `total_duty` int(3) NOT NULL,
  `salary` decimal(8,2) NOT NULL,
  `adv_withdraw` decimal(8,2) NOT NULL,
  `remarks` varchar(300) NOT NULL,
  `added_on` datetime NOT NULL,
  `added_by` varchar(60) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(60) NOT NULL,
  PRIMARY KEY (`sal_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=9 ;

--
-- Dumping data for table `emp_duty_salary`
--

INSERT INTO `emp_duty_salary` (`sal_id`, `pb_id`, `total_duty`, `salary`, `adv_withdraw`, `remarks`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 4, 6, '1000.00', '0.00', '', '2016-12-10 00:00:00', 'safikul', '0000-00-00', ''),
(2, 4, 10, '3000.00', '0.00', '', '2016-12-10 00:00:00', 'safikul', '0000-00-00', ''),
(3, 4, 6, '2000.00', '0.00', '<p>hi..</p>', '2016-12-10 15:56:26', 'safikul', '0000-00-00', ''),
(4, 4, 10, '2000.00', '1000.00', '<p>hi..</p>', '2016-12-12 10:17:48', 'safikul', '0000-00-00', ''),
(5, 4, 2, '1500.00', '500.00', '', '2016-12-12 10:30:15', 'safikul', '0000-00-00', ''),
(6, 4, 1, '500.00', '500.00', '', '2016-12-12 10:32:06', 'safikul', '0000-00-00', ''),
(7, 4, 20, '9500.00', '500.00', '', '2016-12-13 09:50:58', 'safikul', '0000-00-00', ''),
(8, 5, 30, '19500.00', '500.00', '', '2016-12-13 12:18:17', 'safikul', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `emp_payment`
--

CREATE TABLE IF NOT EXISTS `emp_payment` (
  `payment_id` int(11) NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) NOT NULL,
  `detailsofpay` varchar(164) DEFAULT NULL,
  `pay_amount` varchar(64) DEFAULT NULL,
  `cheque_no` varchar(40) NOT NULL,
  `payment_type` varchar(20) NOT NULL,
  `apply_by` varchar(83) DEFAULT NULL,
  `checked_by` varchar(50) NOT NULL,
  `payment_by` varchar(60) NOT NULL,
  `apply_date` date NOT NULL,
  `pay_approved` varchar(6) NOT NULL,
  `approved_date` datetime NOT NULL,
  `payment_date` datetime NOT NULL,
  `pay_status` varchar(16) NOT NULL,
  PRIMARY KEY (`payment_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=12 ;

--
-- Dumping data for table `emp_payment`
--

INSERT INTO `emp_payment` (`payment_id`, `emp_id`, `detailsofpay`, `pay_amount`, `cheque_no`, `payment_type`, `apply_by`, `checked_by`, `payment_by`, `apply_date`, `pay_approved`, `approved_date`, `payment_date`, `pay_status`) VALUES
(11, 6, 'software deveopment', '200000', '', 'Cash', 'safikul', 'safikul', '', '2016-12-08', 'YES', '2016-12-09 15:33:22', '0000-00-00 00:00:00', 'Pending');

-- --------------------------------------------------------

--
-- Table structure for table `emp_payment_book`
--

CREATE TABLE IF NOT EXISTS `emp_payment_book` (
  `pb_id` int(11) NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) NOT NULL,
  `total_duty` int(11) NOT NULL,
  `due_amount` decimal(8,2) NOT NULL,
  `advance_amount` decimal(8,2) NOT NULL,
  `esalary` decimal(8,2) NOT NULL,
  `eoffer` decimal(8,2) NOT NULL,
  `efood` decimal(3,2) NOT NULL,
  `current_income` decimal(8,2) NOT NULL,
  `current_payment` decimal(8,2) NOT NULL,
  `remarks` varchar(200) NOT NULL,
  `added_on` datetime NOT NULL,
  `added_by` varchar(60) NOT NULL,
  `modified_on` datetime NOT NULL,
  `modified_by` varchar(60) NOT NULL,
  PRIMARY KEY (`pb_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=6 ;

--
-- Dumping data for table `emp_payment_book`
--

INSERT INTO `emp_payment_book` (`pb_id`, `emp_id`, `total_duty`, `due_amount`, `advance_amount`, `esalary`, `eoffer`, `efood`, `current_income`, `current_payment`, `remarks`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(4, 7, 20, '1000.00', '2500.00', '9500.00', '0.00', '0.00', '10500.00', '10000.00', '<p>hi..</p>', '2016-12-09 15:20:34', 'safikul', '2016-12-13 10:05:26', 'safikul'),
(5, 8, 30, '2000.00', '500.00', '19500.00', '0.00', '0.00', '21500.00', '10000.00', '', '2016-12-13 12:11:35', 'safikul', '2016-12-13 12:18:17', 'safikul');

-- --------------------------------------------------------

--
-- Table structure for table `emp_payment_dtls`
--

CREATE TABLE IF NOT EXISTS `emp_payment_dtls` (
  `payment_id` int(16) NOT NULL AUTO_INCREMENT,
  `pb_id` int(11) NOT NULL,
  `total_duty` int(3) NOT NULL,
  `payable` decimal(8,2) NOT NULL,
  `payment_via` varchar(30) NOT NULL,
  `pay_amount` decimal(8,2) NOT NULL,
  `ctno` varchar(40) NOT NULL,
  `remarks` varchar(250) NOT NULL,
  `added_on` datetime NOT NULL,
  `added_by` varchar(60) NOT NULL,
  `modified_on` datetime NOT NULL,
  `modified_by` varchar(40) NOT NULL,
  PRIMARY KEY (`payment_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=8 ;

--
-- Dumping data for table `emp_payment_dtls`
--

INSERT INTO `emp_payment_dtls` (`payment_id`, `pb_id`, `total_duty`, `payable`, `payment_via`, `pay_amount`, `ctno`, `remarks`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(2, 4, 0, '0.00', 'Cash', '2000.00', 'TS261654', '<p>hi..</p>', '2016-12-10 11:34:54', 'safikul', '0000-00-00 00:00:00', ''),
(3, 4, 0, '0.00', 'Cash', '1000.00', '', '', '2016-12-10 11:41:02', 'safikul', '0000-00-00 00:00:00', ''),
(4, 4, 0, '0.00', 'Cash', '3000.00', '', '', '2016-12-10 11:41:50', 'safikul', '0000-00-00 00:00:00', ''),
(5, 4, 12, '3000.00', 'Cash', '2000.00', '', '', '2016-12-10 12:48:28', 'safikul', '0000-00-00 00:00:00', ''),
(6, 4, 1, '11000.00', 'Cash', '10000.00', '', '', '2016-12-13 09:49:26', 'safikul', '0000-00-00 00:00:00', ''),
(7, 5, 24, '12000.00', 'Cash', '10000.00', '', '', '2016-12-13 12:13:24', 'safikul', '0000-00-00 00:00:00', '');

-- --------------------------------------------------------

--
-- Table structure for table `emp_salary`
--

CREATE TABLE IF NOT EXISTS `emp_salary` (
  `esal_id` int(11) NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) NOT NULL,
  `salary` decimal(8,2) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(60) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(60) NOT NULL,
  PRIMARY KEY (`esal_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `emp_type`
--

CREATE TABLE IF NOT EXISTS `emp_type` (
  `emp_type_id` int(3) NOT NULL AUTO_INCREMENT,
  `parent_id` int(5) NOT NULL DEFAULT '0',
  `employee_type` varchar(64) NOT NULL,
  `emp_type_code` varchar(16) NOT NULL,
  `images` varchar(255) DEFAULT NULL,
  `remarks` varchar(300) NOT NULL,
  `added_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`emp_type_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=60 ;

--
-- Dumping data for table `emp_type`
--

INSERT INTO `emp_type` (`emp_type_id`, `parent_id`, `employee_type`, `emp_type_code`, `images`, `remarks`, `added_on`, `modified_on`) VALUES
(2, 0, 'Manager', '', NULL, '', '2016-11-21 14:53:03', '0000-00-00 00:00:00'),
(3, 0, 'Ass. Manager', '', NULL, '', '2016-11-21 14:53:20', '0000-00-00 00:00:00'),
(4, 2, 'Ass. Manager', '', NULL, '', '2016-11-21 15:03:56', '0000-00-00 00:00:00'),
(5, 4, 'test..', '', NULL, '', '2016-11-21 15:04:40', '0000-00-00 00:00:00'),
(15, 0, 'Sample Department', '', NULL, '', '2016-11-21 16:43:20', '0000-00-00 00:00:00'),
(16, 15, 'Fashion Designer', '', NULL, '', '2016-11-21 16:46:43', '0000-00-00 00:00:00'),
(17, 15, 'Asst. Fashion Designer', '', NULL, '', '2016-11-21 16:47:39', '0000-00-00 00:00:00'),
(18, 15, 'Design Drawing Master', '', NULL, '', '2016-11-21 16:48:31', '0000-00-00 00:00:00'),
(19, 15, 'Puncher Designer', '', NULL, '', '2016-11-21 16:49:03', '0000-00-00 00:00:00'),
(20, 15, 'Pattern Master', '', NULL, '', '2016-11-21 17:14:12', '0000-00-00 00:00:00'),
(21, 15, 'Stitching Master', '', NULL, '', '2016-11-21 17:16:50', '0000-00-00 00:00:00'),
(22, 15, 'Manual Computer Employee', '', NULL, '', '2016-11-21 23:59:39', '0000-00-00 00:00:00'),
(23, 15, 'Computer Operator', '', NULL, '', '2016-11-22 00:00:36', '0000-00-00 00:00:00'),
(24, 15, 'Dyear', '', NULL, '', '2016-11-22 00:01:12', '0000-00-00 00:00:00'),
(25, 0, 'Production', '', NULL, '', '2016-11-22 00:02:32', '0000-00-00 00:00:00'),
(26, 25, 'Production Manager', '', NULL, '', '2016-11-22 00:03:13', '0000-00-00 00:00:00'),
(27, 25, 'Asst. Production Manager', '', NULL, '', '2016-11-22 00:03:57', '0000-00-00 00:00:00'),
(28, 25, 'Hand Employee', '', NULL, '', '2016-11-22 00:05:30', '0000-00-00 00:00:00'),
(29, 25, 'Hand Supervisor', '', NULL, '', '2016-11-22 00:06:15', '0000-00-00 00:00:00'),
(30, 25, 'Manual Employee', '', NULL, '', '2016-11-22 00:06:45', '0000-00-00 00:00:00'),
(31, 25, 'Computer Supervisor', '', NULL, '', '2016-11-22 00:07:42', '0000-00-00 00:00:00'),
(32, 25, 'Computer Operator(Seniour)', '', NULL, '', '2016-11-22 00:08:29', '0000-00-00 00:00:00'),
(33, 25, 'Computer Operator(Juniour)', '', NULL, '', '2016-11-22 00:08:58', '0000-00-00 00:00:00'),
(34, 25, 'Computer Alter Employee', '', NULL, '', '2016-11-22 00:09:44', '0000-00-00 00:00:00'),
(35, 25, 'Stitching Supervisor', '', NULL, '', '2016-11-22 00:10:32', '0000-00-00 00:00:00'),
(36, 25, 'Cutting Master', '', NULL, '', '2016-11-22 00:11:11', '0000-00-00 00:00:00'),
(37, 25, 'Cutting Supervisor', '', NULL, '', '2016-11-22 00:11:32', '0000-00-00 00:00:00'),
(38, 25, 'Quality Incharge Manager', '', NULL, '', '2016-11-22 00:12:37', '0000-00-00 00:00:00'),
(39, 0, 'Stock Section', '', NULL, '', '2016-11-22 00:13:27', '0000-00-00 00:00:00'),
(40, 39, 'stock Manager', '', NULL, '', '2016-11-22 00:14:07', '0000-00-00 00:00:00'),
(41, 39, 'Dispatch Manager', '', NULL, '', '2016-11-22 00:14:41', '0000-00-00 00:00:00'),
(42, 39, 'Data Entry Operator', '', NULL, '', '2016-11-22 00:15:20', '0000-00-00 00:00:00'),
(43, 0, 'Sell Section', '', NULL, '', '2016-11-22 00:16:48', '0000-00-00 00:00:00'),
(44, 43, 'Senior Sales Advisor', '', NULL, '', '2016-11-22 00:17:59', '0000-00-00 00:00:00'),
(45, 43, 'Sales Manager', '', NULL, '', '2016-11-22 00:18:38', '0000-00-00 00:00:00'),
(46, 43, 'Asst. Sales Manager', '', NULL, '', '2016-11-22 00:19:28', '0000-00-00 00:00:00'),
(47, 43, 'Sales Executive', '', NULL, '', '2016-11-22 00:20:23', '0000-00-00 00:00:00'),
(48, 0, 'Electrical Maintenance', '', NULL, '', '2016-11-22 13:13:09', '0000-00-00 00:00:00'),
(49, 48, 'Electrical Site Maintenance', '', NULL, '', '2016-11-22 13:17:11', '0000-00-00 00:00:00'),
(51, 48, 'Electrical Maintenance Helper', '', NULL, '', '2016-11-22 13:18:23', '0000-00-00 00:00:00'),
(53, 0, 'Network', '', NULL, '', '2016-11-22 15:16:37', '0000-00-00 00:00:00'),
(54, 53, 'Network Maintenance Helper', '', NULL, '', '2016-11-22 15:17:22', '0000-00-00 00:00:00'),
(55, 0, 'Account', '', NULL, '', '2016-11-23 16:51:26', '0000-00-00 00:00:00'),
(56, 55, 'Accountant', '', NULL, '', '2016-11-23 16:53:33', '0000-00-00 00:00:00'),
(57, 55, 'Asst. Accountant', '', NULL, '', '2016-11-23 16:54:10', '0000-00-00 00:00:00'),
(58, 55, 'Cashier', '', NULL, '', '2016-11-23 16:54:39', '0000-00-00 00:00:00'),
(59, 15, 'Photoshop Designer', '', NULL, '', '2016-11-23 16:56:06', '0000-00-00 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `fabric`
--

CREATE TABLE IF NOT EXISTS `fabric` (
  `fabric_id` int(11) NOT NULL AUTO_INCREMENT,
  `fabric_name` varchar(60) NOT NULL,
  `fab_type` varchar(60) NOT NULL,
  `fab_unit` varchar(30) NOT NULL,
  `c_stock` int(11) NOT NULL,
  `lastdate` date NOT NULL,
  `remark` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(50) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(50) NOT NULL,
  `image` varchar(250) NOT NULL,
  PRIMARY KEY (`fabric_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=11 ;

--
-- Dumping data for table `fabric`
--

INSERT INTO `fabric` (`fabric_id`, `fabric_name`, `fab_type`, `fab_unit`, `c_stock`, `lastdate`, `remark`, `added_on`, `added_by`, `modified_on`, `modified_by`, `image`) VALUES
(7, 'fabric1', '', 'cm', 100, '2016-10-17', '', '2016-10-17', 'safikul', '2016-10-17', 'safikul', ''),
(8, 'fabric2', '', 'cm', 200, '2016-10-17', '', '2016-10-17', 'safikul', '2016-10-17', 'safikul', ''),
(9, 'fabric3', '', 'm', 180, '2017-02-07', '', '2016-10-17', 'safikul', '2017-02-07', 'safikul', ''),
(10, 'Taffeta', 'Fabric', 'meter', 300, '2017-02-11', '', '2017-02-06', 'safikul', '2017-02-11', 'Safikul', 'concrete_seamless-10TAVP5.png');

-- --------------------------------------------------------

--
-- Table structure for table `fabric_in`
--

CREATE TABLE IF NOT EXISTS `fabric_in` (
  `fabric_in_id` int(11) NOT NULL AUTO_INCREMENT,
  `fabric_name` varchar(60) NOT NULL,
  `fab_amount` int(11) NOT NULL,
  `receive_by` varchar(120) NOT NULL,
  `company_id` int(8) NOT NULL,
  `from_w` varchar(60) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `totalamount` decimal(10,2) NOT NULL,
  `bill_no` varchar(60) NOT NULL,
  `remark` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(50) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(50) NOT NULL,
  `image` varchar(200) NOT NULL,
  PRIMARY KEY (`fabric_in_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=41 ;

--
-- Dumping data for table `fabric_in`
--

INSERT INTO `fabric_in` (`fabric_in_id`, `fabric_name`, `fab_amount`, `receive_by`, `company_id`, `from_w`, `price`, `totalamount`, `bill_no`, `remark`, `added_on`, `added_by`, `modified_on`, `modified_by`, `image`) VALUES
(25, 'fabric1', 100, '', 1, 'Kolkata', '10.00', '1000.00', '', '<p>test...</p>', '2016-10-17', 'safikul', '0000-00-00', '', ''),
(26, 'fabric2', 200, '', 1, 'Kolkata', '20.00', '4000.00', '', '<p>test...</p>', '2016-10-17', 'safikul', '0000-00-00', '', ''),
(27, 'fabric3', 300, '', 2, 'barasat', '10.00', '3000.00', '', '<p>test...</p>', '2016-10-17', 'safikul', '0000-00-00', '', ''),
(28, 'fabric3', 200, 'Safikul', 1, 'barasat', '12.00', '2400.00', 'b3171', '', '2017-02-06', '', '0000-00-00', '', ''),
(29, 'fabric3', 27, 'Safikul', 2, 'barasat', '12.00', '324.00', '3171', '', '2017-02-06', '', '0000-00-00', '', ''),
(30, 'fabric3', 27, 'Safikul', 2, 'barasat', '12.00', '324.00', '3171', '', '2017-02-06', '', '0000-00-00', '', ''),
(31, 'fabric3', 50, 'Safikul', 2, 'barasat', '12.00', '600.00', '3171', '', '2017-02-06', '', '0000-00-00', '', ''),
(32, 'fabric3', 30, 'Safikul', 1, 'barasat', '15.00', '450.00', '3171', '', '2017-02-06', '', '0000-00-00', '', ''),
(33, 'fabric3', 100, 'Safikul', 1, 'barasat', '20.00', '2000.00', '3171', '', '2017-02-06', '', '0000-00-00', '', ''),
(34, 'Taffeta', 30, 'Safikul', 1, 'barasat', '12.00', '360.00', '3171', '', '2017-02-06', 'safikul', '0000-00-00', '', ''),
(35, 'Taffeta', 40, 'Safikul', 2, 'Kolkata', '10.00', '400.00', 'b2642', '', '2017-02-06', 'safikul', '0000-00-00', '', ''),
(36, 'Taffeta', 300, 'Safikul', 1, 'Kolkata', '20.00', '6000.00', 'b5323', '', '2017-02-06', 'safikul', '0000-00-00', '', ''),
(37, 'Taffeta', 30, 'Safikul', 1, 'Kolkata', '20.00', '600.00', '3171', '', '2017-02-06', 'safikul', '0000-00-00', '', 'beautiful_business_cell-3756SV7.jpg'),
(38, 'fabric3', 100, 'Safikul', 1, 'Kolkata', '20.00', '2000.00', '3171', '', '2017-02-07', 'safikul', '0000-00-00', '', '1812863_1480955495280-38FR0ZS.jpg'),
(39, 'Taffeta', 1, 'Safikul', 1, 'barasat', '20.00', '20.00', '3171', '', '2017-02-07', 'safikul', '0000-00-00', '', '-39WKU1S.'),
(40, 'Taffeta', 27, 'Safikul', 2, 'barasat', '10.00', '270.00', '3171', '', '2017-02-11', 'Safikul', '0000-00-00', '', '-40FRGL0.');

-- --------------------------------------------------------

--
-- Table structure for table `fabric_out`
--

CREATE TABLE IF NOT EXISTS `fabric_out` (
  `fabric_out_id` int(11) NOT NULL AUTO_INCREMENT,
  `fabric_id` int(11) NOT NULL,
  `bill_no` varchar(32) NOT NULL,
  `design_no` varchar(30) NOT NULL,
  `fab_amount` int(11) NOT NULL,
  `purpose` varchar(30) NOT NULL,
  `receive_by` varchar(120) NOT NULL,
  `remark` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(50) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(50) NOT NULL,
  PRIMARY KEY (`fabric_out_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=6 ;

--
-- Dumping data for table `fabric_out`
--

INSERT INTO `fabric_out` (`fabric_out_id`, `fabric_id`, `bill_no`, `design_no`, `fab_amount`, `purpose`, `receive_by`, `remark`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 10, '234', '', 50, 'Production', '9', '', '2017-02-07', 'safikul', '0000-00-00', ''),
(2, 10, '', 'ZZZA', 50, 'Sample', '8', '', '2017-02-07', 'safikul', '0000-00-00', ''),
(3, 9, '', 'ZZZC', 20, 'Sample', '8', '', '2017-02-07', 'safikul', '0000-00-00', ''),
(4, 10, '1266', '', 52, 'Production', '9', '<p>Return</p>', '2017-02-07', 'safikul', '0000-00-00', ''),
(5, 10, '456', '', 27, 'Production', '8', '', '2017-02-11', 'Safikul', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `factory`
--

CREATE TABLE IF NOT EXISTS `factory` (
  `factory_id` int(6) NOT NULL AUTO_INCREMENT,
  `factory_name` varchar(200) NOT NULL,
  `address1` varchar(200) NOT NULL,
  `address2` varchar(200) NOT NULL,
  `state` varchar(30) NOT NULL,
  `post_code` int(8) NOT NULL,
  `cemail` varchar(100) NOT NULL,
  `cphon` varchar(13) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(80) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(80) NOT NULL,
  PRIMARY KEY (`factory_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=5 ;

--
-- Dumping data for table `factory`
--

INSERT INTO `factory` (`factory_id`, `factory_name`, `address1`, `address2`, `state`, `post_code`, `cemail`, `cphon`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 'Monienterprises', '', '', '', 0, '', '', '2016-12-01', 'Safikul', '0000-00-00', ''),
(2, 'HMDA. Dyeing', '', '', '', 0, '', '', '2016-12-01', 'Safikul', '0000-00-00', ''),
(3, 'Rozelle', '', '', '', 0, '', '', '2016-12-01', 'Safikul', '0000-00-00', ''),
(4, 'Sadia Enterprises', 'Islampur (Near AMP Hospital)', 'Kadambagachi, Barasat, Kolkata', 'West Bengal', 700125, 'monisadia@gmail.com', '033-25527025', '2016-12-01', 'Safikul', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `final_stich`
--

CREATE TABLE IF NOT EXISTS `final_stich` (
  `final_stich_id` int(11) NOT NULL AUTO_INCREMENT,
  `status_id` int(11) NOT NULL,
  `order_id` varchar(32) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `store_managerId` int(11) NOT NULL,
  `employeeId` varchar(32) NOT NULL,
  `status` varchar(50) NOT NULL,
  `bill_no` varchar(32) NOT NULL,
  `colour` varchar(60) NOT NULL,
  `quantity` int(11) NOT NULL,
  `material_name` varchar(60) NOT NULL,
  `material_amount` decimal(6,2) NOT NULL,
  `others_cost` decimal(6,2) NOT NULL,
  `remarks` text NOT NULL,
  `order_date` date NOT NULL,
  `target_date` date NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(60) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(60) NOT NULL,
  `complete` varchar(32) NOT NULL,
  `final_result` varchar(32) NOT NULL,
  PRIMARY KEY (`final_stich_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=7 ;

--
-- Dumping data for table `final_stich`
--

INSERT INTO `final_stich` (`final_stich_id`, `status_id`, `order_id`, `design_no`, `store_managerId`, `employeeId`, `status`, `bill_no`, `colour`, `quantity`, `material_name`, `material_amount`, `others_cost`, `remarks`, `order_date`, `target_date`, `added_on`, `added_by`, `modified_on`, `modified_by`, `complete`, `final_result`) VALUES
(1, 46, '79', 'ZZZA', 315, '327', 'Final Stiching', '2', 'N.BLUE', 0, '', '0.00', '0.00', '', '2017-01-23', '2017-01-26', '2017-01-23', '', '2017-01-24', 'V25022015-1001', '3', 'Complete'),
(2, 46, '79', 'ZZZA', 315, '327', 'Final Stiching', '2', 'RED', 9, '', '0.00', '0.00', '', '2017-01-23', '2017-01-26', '2017-01-23', '', '2017-02-04', 'V25022015-1001', '3', 'Running'),
(3, 47, '80', 'ZZZC', 315, '327', 'Final Stiching', '3', 'RED', 4, '', '0.00', '0.00', '', '2017-02-03', '2017-02-09', '2017-02-03', '', '2017-02-13', 'V25022015-1001', '16', 'Running'),
(4, 47, '80', 'ZZZC', 315, '327', 'Final Stiching', '5', 'RANI', 2, '', '0.00', '0.00', '', '2017-02-13', '2017-02-15', '2017-02-13', '', '2017-02-14', 'V25022015-1001', '6', 'Running'),
(5, 46, '79', 'ZZZA', 315, '327', 'Final Stiching', '6', 'N.BLUE', 2, '', '0.00', '0.00', '', '2017-02-14', '2017-02-15', '2017-02-14', '', '2017-02-17', 'V25022015-1001', '1', 'Running'),
(6, 47, '80', 'ZZZC', 315, '332', 'Final Stiching', '7', 'RANI', 4, '', '0.00', '0.00', '', '2017-02-17', '2017-02-20', '2017-02-17', '', '0000-00-00', '', '', 'Incomplete');

-- --------------------------------------------------------

--
-- Table structure for table `final_stich_bill`
--

CREATE TABLE IF NOT EXISTS `final_stich_bill` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `final_stich_id` int(11) NOT NULL,
  `bill_no` varchar(11) NOT NULL,
  `added_on` date NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `final_stich_details`
--

CREATE TABLE IF NOT EXISTS `final_stich_details` (
  `final_stich_dtlid` int(11) NOT NULL AUTO_INCREMENT,
  `final_stich_id` int(11) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `emp_name` varchar(32) NOT NULL,
  `particular` varchar(32) NOT NULL,
  `amount` int(11) NOT NULL,
  `work_price` decimal(8,2) NOT NULL,
  `p_status` varchar(32) NOT NULL,
  `added_on` date NOT NULL,
  `modified_on` date NOT NULL,
  PRIMARY KEY (`final_stich_dtlid`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=61 ;

--
-- Dumping data for table `final_stich_details`
--

INSERT INTO `final_stich_details` (`final_stich_dtlid`, `final_stich_id`, `design_no`, `emp_id`, `emp_name`, `particular`, `amount`, `work_price`, `p_status`, `added_on`, `modified_on`) VALUES
(49, 1, 'ZZZA', 13, 'test labour AA', 'N.BLUE', 4, '440.00', 'unpaid', '2017-01-24', '0000-00-00'),
(50, 1, 'ZZZA', 6, 'Bappa', 'N.BLUE', 3, '330.00', 'unpaid', '2017-01-24', '0000-00-00'),
(51, 2, 'ZZZA', 13, 'test labour AA', 'RED', 1, '110.00', 'unpaid', '2017-01-24', '0000-00-00'),
(52, 3, 'ZZZC', 6, 'Bappa', '1', 4, '640.00', 'unpaid', '2017-02-04', '0000-00-00'),
(53, 3, 'ZZZC', 6, 'Bappa', 'Churi Pant', 4, '160.00', 'unpaid', '2017-02-04', '0000-00-00'),
(54, 3, 'ZZZC', 6, 'Bappa', 'Dupatta', 4, '80.00', 'unpaid', '2017-02-04', '0000-00-00'),
(55, 2, 'ZZZA', 6, 'Bappa', 'Anakali', 2, '240.00', 'unpaid', '2017-02-04', '0000-00-00'),
(56, 3, 'ZZZC', 6, 'Bappa', 'Churi Pant', 4, '160.00', 'unpaid', '2017-02-13', '0000-00-00'),
(57, 4, 'ZZZC', 13, 'test labour AA', 'Anakali', 2, '240.00', 'unpaid', '2017-02-13', '0000-00-00'),
(58, 4, 'ZZZC', 12, 'test labour', 'Churi Pant', 2, '80.00', 'unpaid', '2017-02-13', '0000-00-00'),
(59, 4, 'ZZZC', 6, 'Bappa', 'Anakali', 2, '240.00', 'unpaid', '2017-02-14', '0000-00-00'),
(60, 5, 'ZZZA', 13, 'test labour AA', 'Anakali', 1, '120.00', 'unpaid', '2017-02-17', '0000-00-00');

-- --------------------------------------------------------

--
-- Table structure for table `goods_return`
--

CREATE TABLE IF NOT EXISTS `goods_return` (
  `greturn_id` int(11) NOT NULL AUTO_INCREMENT,
  `stock_id` int(11) NOT NULL,
  `greturn` int(11) NOT NULL,
  `grcolour` varchar(32) NOT NULL,
  `party_code` int(20) NOT NULL,
  `remarks` text NOT NULL,
  `ready_gd` int(11) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(30) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(30) NOT NULL,
  PRIMARY KEY (`greturn_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=49 ;

--
-- Dumping data for table `goods_return`
--

INSERT INTO `goods_return` (`greturn_id`, `stock_id`, `greturn`, `grcolour`, `party_code`, `remarks`, `ready_gd`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(34, 22, 1, 'Blue', 3, '', 0, '2016-12-19', '', '0000-00-00', ''),
(35, 22, 2, 'Blue', 3, '', 0, '2016-12-19', '', '0000-00-00', ''),
(36, 22, 1, 'Blue', 3, '', 0, '2016-12-19', '', '0000-00-00', ''),
(37, 22, 1, 'Blue', 3, '', 0, '2016-12-19', '', '0000-00-00', ''),
(38, 22, 1, 'Black', 3, '', 0, '2016-12-19', '', '0000-00-00', ''),
(39, 22, 12, 'Black', 3, '', 0, '2016-12-19', '', '0000-00-00', ''),
(40, 21, 0, 'Blue', 3, '', 1, '2016-12-19', '', '2016-12-19', ''),
(41, 21, 0, 'Blue', 3, '', 1, '2016-12-19', '', '2016-12-19', ''),
(42, 21, 1, 'Blue', 3, '', 0, '2016-12-19', '', '0000-00-00', ''),
(47, 23, 0, 'Blue', 3, '', 1, '2016-12-19', '', '2016-12-19', ''),
(48, 23, 0, 'Blue', 3, '', 1, '2016-12-19', '', '2016-12-19', '');

-- --------------------------------------------------------

--
-- Table structure for table `hand_rate_chart`
--

CREATE TABLE IF NOT EXISTS `hand_rate_chart` (
  `id` int(50) NOT NULL AUTO_INCREMENT,
  `design_no` varchar(32) NOT NULL,
  `worker_type` varchar(32) NOT NULL,
  `particular_name` varchar(32) NOT NULL,
  `rate` decimal(4,1) NOT NULL,
  `other_cost` decimal(4,1) NOT NULL,
  `work_time` float NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=8 ;

--
-- Dumping data for table `hand_rate_chart`
--

INSERT INTO `hand_rate_chart` (`id`, `design_no`, `worker_type`, `particular_name`, `rate`, `other_cost`, `work_time`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(2, '2323', 'In House Labour', 'blouse', '1.0', '1.0', 1, '2016-01-03', '', '0000-00-00', ''),
(3, '2323', 'Vendor', 'suit', '1.0', '1.0', 1, '2016-01-03', '', '0000-00-00', ''),
(4, '2332', 'In House Labour', 'suit', '1.0', '1.0', 0, '2016-04-13', '', '0000-00-00', ''),
(5, '2332', 'In House Labour', 'blouse', '1.0', '1.0', 0, '2016-04-13', '', '0000-00-00', ''),
(6, '65432', 'In House Labour', 'suit', '683.0', '10.0', 0, '2016-04-13', '', '0000-00-00', ''),
(7, '23421', 'In House Labour', 'blouse', '999.9', '5.0', 0, '2016-04-13', '', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `hand_table`
--

CREATE TABLE IF NOT EXISTS `hand_table` (
  `hand_id` int(11) NOT NULL AUTO_INCREMENT,
  `status_id` int(11) NOT NULL,
  `order_id` varchar(32) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `store_managerId` int(11) NOT NULL,
  `employeeId` varchar(32) NOT NULL,
  `status` varchar(50) NOT NULL,
  `bill_no` varchar(32) NOT NULL,
  `colour` varchar(60) NOT NULL,
  `quantity` int(11) NOT NULL,
  `material_name` varchar(60) NOT NULL,
  `material_amount` decimal(8,2) NOT NULL,
  `material_cost` decimal(6,2) NOT NULL,
  `work_time` text NOT NULL,
  `labour_cost` decimal(6,2) NOT NULL,
  `others_cost` decimal(6,2) NOT NULL,
  `remarks` text NOT NULL,
  `order_date` date NOT NULL,
  `target_date` date NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(60) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(60) NOT NULL,
  `complete` int(6) NOT NULL,
  `final_result` varchar(32) NOT NULL,
  `work_type` varchar(30) NOT NULL,
  PRIMARY KEY (`hand_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=11 ;

--
-- Dumping data for table `hand_table`
--

INSERT INTO `hand_table` (`hand_id`, `status_id`, `order_id`, `design_no`, `store_managerId`, `employeeId`, `status`, `bill_no`, `colour`, `quantity`, `material_name`, `material_amount`, `material_cost`, `work_time`, `labour_cost`, `others_cost`, `remarks`, `order_date`, `target_date`, `added_on`, `added_by`, `modified_on`, `modified_by`, `complete`, `final_result`, `work_type`) VALUES
(1, 46, '79', 'ZZZA', 315, '326', 'Hand', '3', 'N.BLUE', 4, '', '0.00', '0.00', '', '0.00', '0.00', '', '2017-01-23', '2017-01-27', '2017-01-23', '', '0000-00-00', '', 0, 'Incomplete', 'PureHand'),
(2, 46, '79', 'ZZZA', 315, '326', 'Hand', '3', 'RED', 0, '', '0.00', '0.00', '', '0.00', '0.00', '', '2017-01-23', '2017-01-27', '2017-01-23', '', '2017-01-23', 'V25022015-1001', 2, 'Complete', 'PureHand'),
(3, 47, '80', 'ZZZC', 315, '326', 'Hand', '6', 'RED', 4, '', '0.00', '0.00', '', '0.00', '0.00', '', '2017-01-25', '2017-01-26', '2017-01-25', '', '0000-00-00', '', 0, 'Incomplete', 'PureHand'),
(4, 47, '80', 'ZZZC', 315, '326', 'Hand', '6', 'RANI', 10, '', '0.00', '0.00', '', '0.00', '0.00', '', '2017-01-25', '2017-01-26', '2017-01-25', '', '0000-00-00', '', 0, 'Incomplete', 'PureHand'),
(5, 46, '79', 'ZZZA', 315, '326', 'Hand', '8', 'RED', 10, '', '0.00', '0.00', '', '0.00', '0.00', '', '2017-01-27', '2017-01-31', '2017-01-27', '', '0000-00-00', '', 0, 'Incomplete', 'PureHand'),
(6, 46, '79', 'ZZZA', 315, '326', 'Hand', '9', 'RED', 2, '', '0.00', '0.00', '', '0.00', '0.00', '', '2017-01-28', '2017-01-31', '2017-01-28', '', '0000-00-00', '', 0, 'Incomplete', 'PureHand'),
(8, 47, '80', 'ZZZC', 315, '326', 'Hand', '11', 'RED', 2, '', '0.00', '0.00', '', '0.00', '0.00', '', '2017-02-02', '2017-02-09', '2017-02-02', '', '0000-00-00', '', 0, 'Running', 'HighLight'),
(9, 46, '79', 'ZZZA', 315, '326', 'Hand', '12', 'RED', 2, '', '0.00', '0.00', '', '0.00', '0.00', '', '2017-02-02', '2017-02-08', '2017-02-02', '', '0000-00-00', '', 0, '', 'PureHand'),
(10, 47, '80', 'ZZZC', 315, '326', 'Hand', '13', 'RANI', 3, '', '0.00', '0.00', '', '0.00', '0.00', '', '2017-02-02', '2017-02-09', '2017-02-02', '', '0000-00-00', '', 0, '', 'PureHand');

-- --------------------------------------------------------

--
-- Table structure for table `hmdad_employee`
--

CREATE TABLE IF NOT EXISTS `hmdad_employee` (
  `emp_id` int(11) NOT NULL AUTO_INCREMENT,
  `emp_type_id` int(3) NOT NULL DEFAULT '1',
  `member_id` varchar(32) NOT NULL DEFAULT '0',
  `emp_name` varchar(64) NOT NULL DEFAULT '',
  `email` varchar(96) NOT NULL DEFAULT '',
  `password` varchar(128) NOT NULL DEFAULT '',
  `fname` varchar(32) NOT NULL DEFAULT '',
  `lname` varchar(32) NOT NULL DEFAULT '',
  `gender` enum('male','female','na') NOT NULL DEFAULT 'na',
  `dob` date NOT NULL DEFAULT '0000-00-00',
  `status` enum('a','d') NOT NULL DEFAULT 'a',
  `image` varchar(128) NOT NULL DEFAULT '',
  `brief` varchar(255) NOT NULL DEFAULT '',
  `description` text NOT NULL,
  `organization` varchar(128) NOT NULL DEFAULT '',
  `featured` enum('Y','N') NOT NULL DEFAULT 'N',
  `profession` varchar(32) NOT NULL DEFAULT '',
  `sort_order` int(3) NOT NULL DEFAULT '0',
  `verification_no` varchar(64) DEFAULT NULL,
  `acc_verified` enum('Y','N') NOT NULL DEFAULT 'N',
  `verified_by` varchar(128) DEFAULT NULL,
  `verified_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `discount_offered` float(4,2) NOT NULL DEFAULT '0.00',
  `workas` varchar(20) NOT NULL,
  PRIMARY KEY (`emp_id`),
  FULLTEXT KEY `full_index_cus` (`fname`,`lname`,`emp_name`,`image`,`brief`,`description`,`organization`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `hmdad_emp_address`
--

CREATE TABLE IF NOT EXISTS `hmdad_emp_address` (
  `emp_id` int(11) NOT NULL AUTO_INCREMENT,
  `address1` varchar(64) NOT NULL DEFAULT '',
  `address2` varchar(64) DEFAULT NULL,
  `address3` varchar(64) DEFAULT NULL,
  `town_id` varchar(123) NOT NULL,
  `county_id` int(11) NOT NULL DEFAULT '0',
  `province_id` varchar(123) NOT NULL,
  `postal_code` varchar(16) NOT NULL DEFAULT '',
  `countries_id` varchar(123) NOT NULL,
  `phone1` varchar(20) NOT NULL DEFAULT '',
  `phone2` varchar(20) DEFAULT NULL,
  `fax` varchar(20) DEFAULT NULL,
  `mobile` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`emp_id`),
  FULLTEXT KEY `full_index_address` (`address1`,`address2`,`address3`,`postal_code`,`phone1`,`phone2`,`fax`,`mobile`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `hmdad_emp_info`
--

CREATE TABLE IF NOT EXISTS `hmdad_emp_info` (
  `info_id` int(11) NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) NOT NULL DEFAULT '0',
  `no_logon` int(11) NOT NULL DEFAULT '0',
  `last_logon` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `added_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`info_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `hmdad_emp_type`
--

CREATE TABLE IF NOT EXISTS `hmdad_emp_type` (
  `emp_type_id` int(3) NOT NULL AUTO_INCREMENT,
  `parent_id` int(5) NOT NULL DEFAULT '0',
  `emp_type` varchar(64) NOT NULL,
  `emp_type_code` varchar(16) NOT NULL,
  `remarks` mediumtext,
  `images` varchar(255) DEFAULT NULL,
  `added_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`emp_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `hmdad_purchase_book`
--

CREATE TABLE IF NOT EXISTS `hmdad_purchase_book` (
  `purchase_id` int(11) NOT NULL AUTO_INCREMENT,
  `slip_name` varchar(64) NOT NULL DEFAULT '',
  `slip_no` varchar(64) NOT NULL DEFAULT '',
  `pcompany` varchar(64) DEFAULT NULL,
  `pcaddress` varchar(123) NOT NULL,
  `mobile` int(12) NOT NULL DEFAULT '0',
  `purchase_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `bill_by` varchar(56) NOT NULL DEFAULT '',
  `purchase_by` varchar(100) NOT NULL,
  `rphoto` varchar(200) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `image` varchar(200) NOT NULL,
  `image2` varchar(200) NOT NULL,
  `remark` varchar(300) NOT NULL,
  `added_by` varchar(100) NOT NULL,
  `added_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_by` varchar(100) NOT NULL,
  `modified_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`purchase_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=7 ;

--
-- Dumping data for table `hmdad_purchase_book`
--

INSERT INTO `hmdad_purchase_book` (`purchase_id`, `slip_name`, `slip_no`, `pcompany`, `pcaddress`, `mobile`, `purchase_date`, `bill_by`, `purchase_by`, `rphoto`, `total_amount`, `image`, `image2`, `remark`, `added_by`, `added_on`, `modified_by`, `modified_on`) VALUES
(5, 'test Products', '6738', 'Newsforshopping', 'SYDNEY SOUTH', 2147483647, '2016-11-21 00:00:00', 'Safikul', 'Safikul', 'SAFIKUL-ISLAM-53RX8F.jpg', '0.00', 'logo2-5EJY4C.PNG', 'logonfs-54EEM8.png', '<p>test..</p>', 'Bappa', '2016-11-21 16:20:01', '', '0000-00-00 00:00:00'),
(6, 'Test Prod 2', '345', 'Newsforshopping', 'Barasat, Kolkata', 2147483647, '2016-11-21 00:00:00', 'Bappa', 'Safikul', 'SAFIKUL-ISLAM-6K91BF.jpg', '3000.00', 'nfslogo-663P87.png', 'logo1-6FKNTB.PNG', '<p>test..</p>', 'Bappa', '2016-11-21 16:24:12', '', '0000-00-00 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `hmdad_purchbook_dtls`
--

CREATE TABLE IF NOT EXISTS `hmdad_purchbook_dtls` (
  `purchbook_dtls_id` int(11) NOT NULL AUTO_INCREMENT,
  `purchase_id` int(11) NOT NULL DEFAULT '0',
  `particular` varchar(64) NOT NULL DEFAULT '',
  `no_of_particular` int(4) NOT NULL,
  `prate` decimal(8,2) NOT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`purchbook_dtls_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=9 ;

--
-- Dumping data for table `hmdad_purchbook_dtls`
--

INSERT INTO `hmdad_purchbook_dtls` (`purchbook_dtls_id`, `purchase_id`, `particular`, `no_of_particular`, `prate`, `total_amount`) VALUES
(6, 5, 'part2', 5, '4500.00', '22500.00'),
(5, 5, 'part1', 3, '4000.00', '12000.00'),
(7, 6, 'part1', 4, '4000.00', '16000.00'),
(8, 6, 'part2', 0, '5000.00', '0.00');

-- --------------------------------------------------------

--
-- Table structure for table `interlock_mst`
--

CREATE TABLE IF NOT EXISTS `interlock_mst` (
  `interlock_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `master_id` int(11) NOT NULL,
  `labour_id` int(11) NOT NULL,
  `interlock_name` varchar(40) NOT NULL,
  `type_of_interlock` int(8) NOT NULL,
  `inte_quantity` int(8) NOT NULL,
  `rate` decimal(8,2) NOT NULL,
  `total_cost` decimal(8,2) NOT NULL,
  `added_by` varchar(30) NOT NULL,
  `added_on` date NOT NULL,
  `modified_by` varchar(30) NOT NULL,
  `modified_on` date NOT NULL,
  PRIMARY KEY (`interlock_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=5 ;

--
-- Dumping data for table `interlock_mst`
--

INSERT INTO `interlock_mst` (`interlock_id`, `order_id`, `design_no`, `master_id`, `labour_id`, `interlock_name`, `type_of_interlock`, `inte_quantity`, `rate`, `total_cost`, `added_by`, `added_on`, `modified_by`, `modified_on`) VALUES
(1, 44, '546', 334, 11, 'computer', 6, 1, '6.00', '6.00', '', '2016-04-06', '', '0000-00-00'),
(2, 67, '322', 334, 11, 'tyur', 6, 2, '12.00', '24.00', '', '2016-04-06', '', '0000-00-00'),
(3, 44, '5445', 327, 6, 'computer', 6, 4, '6.00', '24.00', '', '2016-05-19', '', '0000-00-00'),
(4, 32, '2312', 327, 6, 'tyur', 6, 5, '12.00', '60.00', '', '2016-05-19', '', '0000-00-00');

-- --------------------------------------------------------

--
-- Table structure for table `interlock_rate`
--

CREATE TABLE IF NOT EXISTS `interlock_rate` (
  `interlock_rate_id` int(11) NOT NULL AUTO_INCREMENT,
  `interlock_name` varchar(35) NOT NULL,
  `interlock_type` int(11) NOT NULL,
  `rate` decimal(8,2) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(30) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(30) NOT NULL,
  PRIMARY KEY (`interlock_rate_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=4 ;

--
-- Dumping data for table `interlock_rate`
--

INSERT INTO `interlock_rate` (`interlock_rate_id`, `interlock_name`, `interlock_type`, `rate`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 'computer', 6, '6.00', '2016-04-06', '', '0000-00-00', ''),
(3, 'tyur', 6, '12.00', '2016-04-06', '', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `iron_table`
--

CREATE TABLE IF NOT EXISTS `iron_table` (
  `iron_id` int(11) NOT NULL AUTO_INCREMENT,
  `status_id` int(11) NOT NULL,
  `order_id` varchar(32) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `store_managerId` int(11) NOT NULL,
  `employeeId` varchar(32) NOT NULL,
  `status` varchar(50) NOT NULL,
  `bill_no` varchar(32) NOT NULL,
  `quantity` int(11) NOT NULL,
  `remarks` text NOT NULL,
  `order_date` date NOT NULL,
  `target_date` date NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(60) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(60) NOT NULL,
  `complete` varchar(32) NOT NULL,
  `final_result` varchar(32) NOT NULL,
  PRIMARY KEY (`iron_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=7 ;

--
-- Dumping data for table `iron_table`
--

INSERT INTO `iron_table` (`iron_id`, `status_id`, `order_id`, `design_no`, `store_managerId`, `employeeId`, `status`, `bill_no`, `quantity`, `remarks`, `order_date`, `target_date`, `added_on`, `added_by`, `modified_on`, `modified_by`, `complete`, `final_result`) VALUES
(1, 33, '64', '20022', 315, '330', 'Iron', '', 0, '', '2015-09-20', '2015-09-25', '2015-09-20', '', '2015-10-28', 'V25022015-1001', '3', 'Complete'),
(2, 33, '64', '20022', 315, '330', 'Iron', '567', 0, '', '2015-09-20', '2015-09-23', '2015-09-20', '', '2015-10-09', 'V25022015-1001', '1', 'Complete'),
(3, 33, '64', '20022', 315, '330', 'Iron', '', 4, '', '2015-09-20', '2015-09-22', '2015-09-20', '', '0000-00-00', '', '', 'Incomplete'),
(4, 34, '65', '20022', 315, '330', 'Iron', '', 8, '', '2015-10-18', '2015-10-19', '2015-10-18', '', '0000-00-00', '', '', 'Incomplete'),
(5, 36, '67', '2344', 315, '330', 'Iron', '4321', 44, '', '2015-10-18', '2015-10-20', '2015-10-18', '', '0000-00-00', '', '', 'Incomplete'),
(6, 39, '70', 'SA4289', 315, '330', 'Iron', '', -2, '', '2015-10-18', '2015-10-20', '2015-10-18', '', '2015-10-26', 'V25022015-1001', '28', 'Running');

-- --------------------------------------------------------

--
-- Table structure for table `issue_products`
--

CREATE TABLE IF NOT EXISTS `issue_products` (
  `issue_products_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `bill_no` varchar(11) NOT NULL,
  `master_id` int(11) NOT NULL,
  `labour_id` int(11) NOT NULL,
  `issue_type` varchar(20) NOT NULL,
  `particular` varchar(20) NOT NULL,
  `prod_quantity` int(8) NOT NULL,
  `rate` decimal(8,2) NOT NULL,
  `total_cost` decimal(8,2) NOT NULL,
  `added_by` varchar(30) NOT NULL,
  `added_on` date NOT NULL,
  `modified_by` varchar(30) NOT NULL,
  `modified_on` date NOT NULL,
  PRIMARY KEY (`issue_products_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=4 ;

--
-- Dumping data for table `issue_products`
--

INSERT INTO `issue_products` (`issue_products_id`, `order_id`, `design_no`, `bill_no`, `master_id`, `labour_id`, `issue_type`, `particular`, `prod_quantity`, `rate`, `total_cost`, `added_by`, `added_on`, `modified_by`, `modified_on`) VALUES
(1, 54, '5423', '2345', 315, 6, 'Sample', 'Pant', 2, '25.00', '50.00', '', '2016-08-21', '', '2016-08-21'),
(2, 1233, '5445', '0', 327, 6, 'Sample', 'Ordari', 2, '120.00', '240.00', 'Safikul', '2016-08-22', '', '0000-00-00'),
(3, 7765, '5543', 'b654', 332, 6, 'Sample', 'Pant', 1, '60.00', '60.00', 'Safikul', '2016-08-22', '', '0000-00-00');

-- --------------------------------------------------------

--
-- Table structure for table `kalicut_mst`
--

CREATE TABLE IF NOT EXISTS `kalicut_mst` (
  `kali_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `master_id` int(11) NOT NULL,
  `labour_id` int(11) NOT NULL,
  `kali_name` varchar(40) NOT NULL,
  `type_of_kali` int(8) NOT NULL,
  `kali_quantity` int(8) NOT NULL,
  `rate` decimal(8,2) NOT NULL,
  `total_cost` decimal(8,2) NOT NULL,
  `added_by` varchar(30) NOT NULL,
  `added_on` date NOT NULL,
  `modified_by` varchar(30) NOT NULL,
  `modified_on` date NOT NULL,
  PRIMARY KEY (`kali_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=25 ;

--
-- Dumping data for table `kalicut_mst`
--

INSERT INTO `kalicut_mst` (`kali_id`, `order_id`, `design_no`, `master_id`, `labour_id`, `kali_name`, `type_of_kali`, `kali_quantity`, `rate`, `total_cost`, `added_by`, `added_on`, `modified_by`, `modified_on`) VALUES
(16, 21, 'R5462', 334, 10, 'aaas', 6, 1, '6.00', '6.00', '', '2016-04-04', '', '0000-00-00'),
(17, 21, 'R5462', 334, 10, 'test', 12, 2, '12.00', '24.00', '', '2016-04-04', '', '0000-00-00'),
(18, 21, 'R5462', 334, 6, 'test', 12, 2, '12.00', '24.00', '', '2016-04-05', '', '0000-00-00'),
(21, 1233, '546', 334, 11, 'test', 12, 2, '12.00', '24.00', '', '2016-04-06', '', '0000-00-00'),
(22, 44, '2323', 334, 11, 'test', 12, 1, '12.00', '12.00', '', '2016-04-06', '', '0000-00-00'),
(23, 1233, '5445', 334, 11, 'computer', 6, 1, '6.00', '6.00', '', '2016-04-06', '', '0000-00-00'),
(24, 44, '2323', 334, 11, 'tyur', 6, 2, '12.00', '24.00', '', '2016-04-06', '', '0000-00-00');

-- --------------------------------------------------------

--
-- Table structure for table `kalicut_table`
--

CREATE TABLE IF NOT EXISTS `kalicut_table` (
  `kalicut_id` int(11) NOT NULL AUTO_INCREMENT,
  `status_id` int(11) NOT NULL,
  `order_id` varchar(32) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `store_managerId` int(11) NOT NULL,
  `employeeId` varchar(32) NOT NULL,
  `status` varchar(50) NOT NULL,
  `bill_no` varchar(32) NOT NULL,
  `particulars` varchar(31) NOT NULL,
  `quantity` int(11) NOT NULL,
  `remarks` text NOT NULL,
  `order_date` date NOT NULL,
  `target_date` date NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(60) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(60) NOT NULL,
  `complete` varchar(32) NOT NULL,
  `final_result` varchar(32) NOT NULL,
  PRIMARY KEY (`kalicut_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=2 ;

--
-- Dumping data for table `kalicut_table`
--

INSERT INTO `kalicut_table` (`kalicut_id`, `status_id`, `order_id`, `design_no`, `store_managerId`, `employeeId`, `status`, `bill_no`, `particulars`, `quantity`, `remarks`, `order_date`, `target_date`, `added_on`, `added_by`, `modified_on`, `modified_by`, `complete`, `final_result`) VALUES
(1, 36, '67', '2344', 315, '334', 'Kali Cutting', '3171', 'wool', 0, '', '2015-10-06', '2015-10-08', '2015-10-09', '', '2015-10-09', 'V25022015-1001', '65', 'Complete');

-- --------------------------------------------------------

--
-- Table structure for table `kali_rate`
--

CREATE TABLE IF NOT EXISTS `kali_rate` (
  `kali_rate_id` int(11) NOT NULL AUTO_INCREMENT,
  `kali_name` varchar(35) NOT NULL,
  `kali_type` int(11) NOT NULL,
  `rate` decimal(8,2) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(30) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(30) NOT NULL,
  PRIMARY KEY (`kali_rate_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=3 ;

--
-- Dumping data for table `kali_rate`
--

INSERT INTO `kali_rate` (`kali_rate_id`, `kali_name`, `kali_type`, `rate`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 'test', 12, '12.00', '0000-00-00', '', '0000-00-00', ''),
(2, 'aaas', 6, '6.00', '2016-04-06', '', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `labour_table`
--

CREATE TABLE IF NOT EXISTS `labour_table` (
  `labour_id` int(11) NOT NULL AUTO_INCREMENT,
  `final_stich_id` int(11) NOT NULL,
  `labour_name` varchar(32) NOT NULL,
  `stich_master` varchar(120) NOT NULL,
  `address` text NOT NULL,
  `mobile` int(12) NOT NULL,
  `total_earn` decimal(8,2) NOT NULL,
  `paid_amount` decimal(8,2) NOT NULL,
  `advance` decimal(8,2) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`labour_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=14 ;

--
-- Dumping data for table `labour_table`
--

INSERT INTO `labour_table` (`labour_id`, `final_stich_id`, `labour_name`, `stich_master`, `address`, `mobile`, `total_earn`, `paid_amount`, `advance`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(6, 4, 'Bappa', 'manoj', 'Barasat', 21474836, '0.00', '0.00', '0.00', '2015-09-20', '', '2017-02-14', ''),
(9, 0, 'safikul', '98254728', '16', 6, '0.00', '0.00', '0.00', '2015-09-30', '', '2016-04-28', ''),
(10, 0, 'Bappa1', 'manoj', 'Barasat', 98254728, '0.00', '0.00', '0.00', '2015-10-03', '', '2016-05-06', ''),
(11, 0, 'qaded', 'manoj', 'Barasat', 98254728, '0.00', '0.00', '0.00', '2015-10-03', '', '2016-05-11', ''),
(12, 4, 'test labour', 'manoj', 'Barasat, Kolkata', 2147483647, '0.00', '0.00', '0.00', '2016-09-29', '', '2017-02-13', ''),
(13, 5, 'test labour AA', 'manoj', 'Barasat, Kolkata', 2147483647, '120.00', '0.00', '0.00', '2017-01-24', '', '2017-02-17', '');

-- --------------------------------------------------------

--
-- Table structure for table `manual_rate_chart`
--

CREATE TABLE IF NOT EXISTS `manual_rate_chart` (
  `mrate_chart_id` int(50) NOT NULL AUTO_INCREMENT,
  `design_no` varchar(32) NOT NULL,
  `worker_type` varchar(32) NOT NULL,
  `particular_name` varchar(32) NOT NULL,
  `rate` decimal(4,2) NOT NULL,
  `work_time` float NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`mrate_chart_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `manual_table`
--

CREATE TABLE IF NOT EXISTS `manual_table` (
  `manual_id` int(11) NOT NULL AUTO_INCREMENT,
  `status_id` int(11) NOT NULL,
  `order_id` varchar(32) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `store_managerId` int(11) NOT NULL,
  `employeeId` varchar(32) NOT NULL,
  `status` varchar(50) NOT NULL,
  `bill_no` varchar(32) NOT NULL,
  `colour` varchar(60) NOT NULL,
  `quantity` int(11) NOT NULL,
  `material_name` varchar(60) NOT NULL,
  `material_amount` decimal(6,2) NOT NULL,
  `material_cost` decimal(6,2) NOT NULL,
  `work_time` text NOT NULL,
  `labour_cost` decimal(6,2) NOT NULL,
  `others_cost` decimal(6,2) NOT NULL,
  `remarks` text NOT NULL,
  `order_date` date NOT NULL,
  `target_date` date NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(60) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(60) NOT NULL,
  `complete` varchar(32) NOT NULL,
  `final_result` varchar(32) NOT NULL,
  PRIMARY KEY (`manual_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=5 ;

--
-- Dumping data for table `manual_table`
--

INSERT INTO `manual_table` (`manual_id`, `status_id`, `order_id`, `design_no`, `store_managerId`, `employeeId`, `status`, `bill_no`, `colour`, `quantity`, `material_name`, `material_amount`, `material_cost`, `work_time`, `labour_cost`, `others_cost`, `remarks`, `order_date`, `target_date`, `added_on`, `added_by`, `modified_on`, `modified_by`, `complete`, `final_result`) VALUES
(2, 46, '79', 'ZZZA', 315, '335', 'Manual', '2', 'RED', 10, '', '0.00', '0.00', '', '0.00', '0.00', '', '2017-01-23', '2017-01-26', '2017-01-23', '', '0000-00-00', '', '', 'Incomplete'),
(3, 46, '79', 'ZZZA', 315, '335', 'Manual', '2', 'N.BLUE', 0, '', '0.00', '0.00', '', '0.00', '0.00', '', '2017-01-23', '2017-01-26', '2017-01-23', '', '2017-01-23', 'V25022015-1001', '1', 'Complete'),
(4, 46, '79', 'ZZZA', 315, '335', 'Manual', '4', 'N.BLUE', 3, '', '0.00', '0.00', '', '0.00', '0.00', '', '2017-01-23', '2017-01-26', '2017-01-23', '', '0000-00-00', '', '', 'Incomplete');

-- --------------------------------------------------------

--
-- Table structure for table `meals`
--

CREATE TABLE IF NOT EXISTS `meals` (
  `meals_id` int(20) NOT NULL AUTO_INCREMENT,
  `no_of_meals` int(2) NOT NULL,
  `meals_rate` decimal(5,2) NOT NULL,
  `total_amount` decimal(6,2) NOT NULL,
  `labour_id` int(11) NOT NULL,
  `added_by` varchar(30) NOT NULL,
  `added_on` date NOT NULL,
  `modified_by` varchar(30) NOT NULL,
  `modified_on` date NOT NULL,
  PRIMARY KEY (`meals_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=9 ;

--
-- Dumping data for table `meals`
--

INSERT INTO `meals` (`meals_id`, `no_of_meals`, `meals_rate`, `total_amount`, `labour_id`, `added_by`, `added_on`, `modified_by`, `modified_on`) VALUES
(1, 1, '20.00', '20.00', 6, '', '2016-04-20', '', '0000-00-00'),
(2, 2, '10.00', '20.00', 6, 'safikul', '2016-04-21', '', '0000-00-00'),
(3, 2, '10.00', '20.00', 6, 'safikul', '2016-04-21', '', '0000-00-00'),
(5, 2, '10.00', '20.00', 9, 'safikul', '2016-04-21', '', '0000-00-00'),
(6, 4, '10.00', '40.00', 6, 'safikul', '2016-04-21', '', '0000-00-00'),
(7, 1, '10.00', '10.00', 10, 'safikul', '2016-05-06', '', '0000-00-00'),
(8, 1, '10.00', '10.00', 11, 'safikul', '2016-05-06', '', '0000-00-00');

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE IF NOT EXISTS `news` (
  `news_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `categories_id` smallint(5) NOT NULL DEFAULT '0',
  `ref_id` smallint(5) NOT NULL DEFAULT '0',
  `title` varchar(255) NOT NULL DEFAULT '',
  `summary` tinytext NOT NULL,
  `no_clicks` int(11) NOT NULL DEFAULT '0',
  `rating` decimal(3,2) NOT NULL DEFAULT '0.00',
  `num_rating` int(11) NOT NULL DEFAULT '0',
  `status` enum('a','w','p','d') NOT NULL DEFAULT 'a',
  `added_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`news_id`),
  FULLTEXT KEY `full_index_news` (`title`,`summary`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=2 ;

-- --------------------------------------------------------

--
-- Table structure for table `notification`
--

CREATE TABLE IF NOT EXISTS `notification` (
  `notification_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(128) NOT NULL,
  `message` text NOT NULL,
  `added_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `notified_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`notification_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=5 ;

--
-- Dumping data for table `notification`
--

INSERT INTO `notification` (`notification_id`, `title`, `message`, `added_on`, `notified_on`) VALUES
(1, 'Check your discount offer', '<p>Check your discount offer, when you log in.</p>', '2013-09-19 20:29:19', '0000-00-00 00:00:00'),
(4, 'Puja offer', '<p>Each and every products.</p>', '2014-09-01 12:04:02', '0000-00-00 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE IF NOT EXISTS `orders` (
  `orders_id` int(32) NOT NULL AUTO_INCREMENT,
  `design_no` varchar(30) NOT NULL,
  `party_name` varchar(34) NOT NULL,
  `brokar` varchar(24) NOT NULL,
  `retahol` varchar(35) NOT NULL,
  `form` varchar(45) NOT NULL,
  `quantity` int(12) NOT NULL,
  `colour` varchar(20) NOT NULL,
  `remark` text NOT NULL,
  `order_date` date NOT NULL,
  `target_date` date NOT NULL,
  `factory_id` int(6) NOT NULL,
  `submit_date` date NOT NULL,
  `added_on` date NOT NULL,
  `modified_on` date NOT NULL,
  PRIMARY KEY (`orders_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=82 ;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`orders_id`, `design_no`, `party_name`, `brokar`, `retahol`, `form`, `quantity`, `colour`, `remark`, `order_date`, `target_date`, `factory_id`, `submit_date`, `added_on`, `modified_on`) VALUES
(79, 'ZZZA', 'Safikul Islam', '', '', 'Kolkata', 0, '', '', '2017-01-20', '2017-01-27', 2, '2017-02-17', '2017-01-20', '0000-00-00'),
(80, 'ZZZC', 'Test Customer', '', '', 'Kolkata', 0, '', '', '2017-01-21', '2017-01-27', 2, '2017-02-14', '2017-01-21', '0000-00-00'),
(81, 'ZZZC', 'ASDEW', '', '', 'Kolkata', 0, '', '<p>test order</p>', '2017-02-16', '2017-02-18', 2, '0000-00-00', '2017-02-16', '0000-00-00');

-- --------------------------------------------------------

--
-- Table structure for table `orders_details`
--

CREATE TABLE IF NOT EXISTS `orders_details` (
  `order_dtl_id` int(11) NOT NULL AUTO_INCREMENT,
  `orders_id` int(11) NOT NULL,
  `design_no` varchar(45) NOT NULL,
  `quantity` int(11) NOT NULL,
  `colour` varchar(32) NOT NULL,
  `hand_rquantity` int(6) NOT NULL,
  `manual_rquantity` int(6) NOT NULL,
  `comp_rquantity` int(6) NOT NULL,
  `kali_rquantity` int(6) NOT NULL,
  `fs_rquantity` int(6) NOT NULL,
  `iron_rquantity` int(6) NOT NULL,
  `packing_rquantity` int(6) NOT NULL,
  `ready_quantity` int(6) NOT NULL,
  PRIMARY KEY (`order_dtl_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=95 ;

--
-- Dumping data for table `orders_details`
--

INSERT INTO `orders_details` (`order_dtl_id`, `orders_id`, `design_no`, `quantity`, `colour`, `hand_rquantity`, `manual_rquantity`, `comp_rquantity`, `kali_rquantity`, `fs_rquantity`, `iron_rquantity`, `packing_rquantity`, `ready_quantity`) VALUES
(88, 79, 'ZZZA', 4, 'RANI', 4, 3, 13, 0, 2, 0, 0, 1),
(89, 79, 'ZZZA', 22, 'RED', 16, 10, 13, 0, 0, 0, 0, 0),
(90, 80, 'ZZZC', 4, 'FIROJI', 4, 0, 3, 0, 4, 0, 0, 4),
(91, 80, 'ZZZC', 22, 'RANI', 13, 0, 0, 0, 6, 0, 0, 22),
(92, 81, 'XXXAS', 4, 'FIROJI', 0, 0, 0, 0, 0, 0, 0, 0),
(93, 82, '4672', 4, 'FIROJI', 0, 0, 0, 0, 0, 0, 0, 0),
(94, 81, 'ZZZC', 4, 'FIROJI', 0, 0, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `order_image`
--

CREATE TABLE IF NOT EXISTS `order_image` (
  `order_image_id` int(11) NOT NULL AUTO_INCREMENT,
  `orders_id` int(11) NOT NULL DEFAULT '0',
  `title` varchar(128) NOT NULL DEFAULT '',
  `image` varchar(255) NOT NULL DEFAULT '',
  `thumb_image` varchar(255) NOT NULL DEFAULT '',
  `is_default` enum('Y','N') NOT NULL DEFAULT 'Y',
  `sort_order` int(3) NOT NULL DEFAULT '0',
  `added_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`order_image_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=253 ;

--
-- Dumping data for table `order_image`
--

INSERT INTO `order_image` (`order_image_id`, `orders_id`, `title`, `image`, `thumb_image`, `is_default`, `sort_order`, `added_on`, `modified_on`) VALUES
(246, 72, '', 'i-246IVYY4.i', 'i-246IVYY4.i', 'Y', 0, '2016-05-12 00:07:29', '0000-00-00 00:00:00'),
(245, 72, '', 'i-245VYUQK.i', 'i-245VYUQK.i', 'Y', 0, '2016-05-12 00:06:18', '0000-00-00 00:00:00'),
(244, 73, '', 'ignasi_pattern_s-244P9I0O.png', 'ignasi_pattern_s-244P9I0O.png', 'Y', 0, '2016-05-11 23:07:24', '0000-00-00 00:00:00'),
(243, 1, '', 'zakat1-243KVB9O.gif', 'zakat1-243KVB9O.gif', 'Y', 0, '2015-06-02 00:45:46', '0000-00-00 00:00:00'),
(242, 786, '', '1-1-sharee-242KROON.jpeg', '1-1-sharee-242KROON.jpeg', 'Y', 0, '2015-04-26 12:52:18', '0000-00-00 00:00:00'),
(241, 786, '', '1-1-sharee-241BHEY0.jpeg', '1-1-sharee-241BHEY0.jpeg', 'Y', 0, '2015-04-26 12:52:18', '0000-00-00 00:00:00'),
(247, 72, '', 'ignasi_pattern_s-247KD33D.png', '', 'Y', 0, '2016-05-12 00:13:00', '0000-00-00 00:00:00'),
(248, 72, '', 'ignasi_pattern_s-248Y0U5N.png', 'ignasi_pattern_s-248Y0U5N.png', 'Y', 0, '2016-05-12 00:14:39', '0000-00-00 00:00:00'),
(249, 72, '', 'ignasi_pattern_s-249DBZVM.png', 'ignasi_pattern_s-249DBZVM.png', 'Y', 0, '2016-05-12 00:17:36', '0000-00-00 00:00:00'),
(250, 72, '', 'ignasi_pattern_s-250X4ZTT.png', 'ignasi_pattern_s-250X4ZTT.png', 'Y', 0, '2016-05-12 00:19:03', '0000-00-00 00:00:00'),
(251, 71, '', 'banner-251LUONF.jpg', 'banner-251LUONF.jpg', 'Y', 0, '2016-05-12 00:19:27', '0000-00-00 00:00:00'),
(252, 70, '', 'favicon-252SO6IB.png', 'favicon-252SO6IB.png', 'Y', 0, '2016-10-06 22:21:48', '0000-00-00 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `packing_pending`
--

CREATE TABLE IF NOT EXISTS `packing_pending` (
  `pp_id` int(11) NOT NULL AUTO_INCREMENT,
  `status_id` int(11) NOT NULL,
  `order_id` varchar(32) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `store_managerId` int(11) NOT NULL,
  `employeeId` varchar(32) NOT NULL,
  `status` varchar(50) NOT NULL,
  `bill_no` varchar(32) NOT NULL,
  `particular` varchar(35) NOT NULL,
  `quantity` int(11) NOT NULL,
  `comquantity` int(11) NOT NULL,
  `alterquantity` int(11) NOT NULL,
  `submit_date` date NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(60) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(60) NOT NULL,
  `final_result` varchar(32) NOT NULL,
  PRIMARY KEY (`pp_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=13 ;

--
-- Dumping data for table `packing_pending`
--

INSERT INTO `packing_pending` (`pp_id`, `status_id`, `order_id`, `design_no`, `store_managerId`, `employeeId`, `status`, `bill_no`, `particular`, `quantity`, `comquantity`, `alterquantity`, `submit_date`, `added_on`, `added_by`, `modified_on`, `modified_by`, `final_result`) VALUES
(2, 46, '79', 'ZZZA', 315, '6', 'packing_pending', '2', 'N.BLUE', 2, 1, 0, '2017-01-24', '2017-01-24', '', '2017-01-24', '', 'pending'),
(3, 46, '79', 'ZZZA', 315, '13', 'packing_pending', '2', 'RED', 0, 1, 0, '2017-01-24', '2017-01-24', '', '2017-01-24', '', 'pending'),
(4, 47, '80', 'ZZZC', 315, '6', 'packing_pending', '3', '1', 4, 0, 0, '2017-02-04', '2017-02-04', '', '0000-00-00', '', 'pending'),
(5, 47, '80', 'ZZZC', 315, '6', 'packing_pending', '3', '3', 4, 0, 0, '2017-02-04', '2017-02-04', '', '0000-00-00', '', 'pending'),
(6, 47, '80', 'ZZZC', 315, '6', 'packing_pending', '3', 'Dupatta', 0, 4, 0, '2017-02-04', '2017-02-04', '', '2017-02-04', '', 'pending'),
(7, 46, '79', 'ZZZA', 315, '6', 'packing_pending', '2', 'Anakali', 2, 0, 0, '2017-02-04', '2017-02-04', '', '0000-00-00', '', 'pending'),
(8, 47, '80', 'ZZZC', 315, '6', 'packing_pending', '3', 'Churi Pant', 4, 0, 0, '2017-02-13', '2017-02-13', '', '0000-00-00', '', 'pending'),
(9, 47, '80', 'ZZZC', 315, '13', 'packing_pending', '5', 'Anakali', 2, 0, 0, '2017-02-13', '2017-02-13', '', '0000-00-00', '', 'pending'),
(10, 47, '80', 'ZZZC', 315, '12', 'packing_pending', '5', 'Churi Pant', 2, 0, 0, '2017-02-13', '2017-02-13', '', '0000-00-00', '', 'pending'),
(11, 47, '80', 'ZZZC', 315, '6', 'packing_pending', '5', 'Anakali', 2, 0, 0, '2017-02-14', '2017-02-14', '', '0000-00-00', '', 'pending'),
(12, 46, '79', 'ZZZA', 315, '13', 'packing_pending', '6', 'Anakali', 1, 0, 0, '2017-02-17', '2017-02-17', '', '0000-00-00', '', 'pending');

-- --------------------------------------------------------

--
-- Table structure for table `packing_table`
--

CREATE TABLE IF NOT EXISTS `packing_table` (
  `packing_id` int(11) NOT NULL AUTO_INCREMENT,
  `status_id` int(11) NOT NULL,
  `order_id` varchar(32) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `store_managerId` int(11) NOT NULL,
  `employeeId` varchar(32) NOT NULL,
  `status` varchar(50) NOT NULL,
  `bill_no` varchar(32) NOT NULL,
  `quantity` int(11) NOT NULL,
  `remarks` text NOT NULL,
  `order_date` date NOT NULL,
  `target_date` date NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(60) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(60) NOT NULL,
  `complete` varchar(32) NOT NULL,
  `final_result` varchar(32) NOT NULL,
  `no_of_particular` int(6) NOT NULL,
  `add_to_stock` int(10) NOT NULL,
  PRIMARY KEY (`packing_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=4 ;

--
-- Dumping data for table `packing_table`
--

INSERT INTO `packing_table` (`packing_id`, `status_id`, `order_id`, `design_no`, `store_managerId`, `employeeId`, `status`, `bill_no`, `quantity`, `remarks`, `order_date`, `target_date`, `added_on`, `added_by`, `modified_on`, `modified_by`, `complete`, `final_result`, `no_of_particular`, `add_to_stock`) VALUES
(2, 46, '79', 'ZZZA', 315, '', 'Packing', '2', 0, '', '2017-01-23', '2017-01-26', '2017-01-24', '', '2017-01-24', 'Safikul', '1', 'incomplete', 2, 0),
(3, 47, '80', 'ZZZC', 315, '', 'Packing', '3', 0, '', '2017-02-03', '2017-02-09', '2017-02-04', '', '2017-02-14', 'Safikul', '26', 'complete', 4, 0);

-- --------------------------------------------------------

--
-- Table structure for table `party`
--

CREATE TABLE IF NOT EXISTS `party` (
  `party_id` int(20) NOT NULL AUTO_INCREMENT,
  `party_name` varchar(40) NOT NULL,
  `party_address` text NOT NULL,
  `party_city` varchar(40) NOT NULL,
  `party_phone` varchar(15) NOT NULL,
  `party_email` varchar(200) NOT NULL,
  `brokar` varchar(32) NOT NULL,
  `reta_hol` varchar(40) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(40) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(40) NOT NULL,
  PRIMARY KEY (`party_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=11 ;

--
-- Dumping data for table `party`
--

INSERT INTO `party` (`party_id`, `party_name`, `party_address`, `party_city`, `party_phone`, `party_email`, `brokar`, `reta_hol`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(6, 'Safikul Islam', 'Barasat, Kolkata', 'Barasat', '9831697684', 'newsforshopping@gmail.com', 'BAJRANG', 'RETAIL', '2016-12-29', 'Bappa', '0000-00-00', ''),
(7, 'Ajay', 'Barasat, Kolkata', 'Barasat', '9831697684', 'BAJRANG', 'RETAIL', '', '2016-12-29', '', '0000-00-00', ''),
(8, 'ASDEW', 'Jagadighata', 'Barasat', '8172076625', 'newsforshopping@gmail.com', 'BAJRANG', 'RETAIL', '2016-12-29', 'safikul', '0000-00-00', ''),
(9, 'daefg', 'Barasat, Kolkata', 'Barasat', '9831697684', 'newsforshopping@gmail.com', '', '', '2016-12-29', 'Bappa', '0000-00-00', ''),
(10, 'cdgavbjk', 'Barasat, Kolkata', 'Barasat', '9831697684', 'newsforshopping@gmail.com', '', '', '2016-12-29', 'Bappa', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `payment_table`
--

CREATE TABLE IF NOT EXISTS `payment_table` (
  `payment_id` int(11) NOT NULL AUTO_INCREMENT,
  `labour_id` int(11) NOT NULL,
  `labour_name` varchar(32) NOT NULL,
  `payment_type` varchar(32) NOT NULL,
  `pay_amount` decimal(8,2) NOT NULL,
  `payment_by` varchar(32) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  PRIMARY KEY (`payment_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=10 ;

--
-- Dumping data for table `payment_table`
--

INSERT INTO `payment_table` (`payment_id`, `labour_id`, `labour_name`, `payment_type`, `pay_amount`, `payment_by`, `added_on`, `added_by`) VALUES
(1, 9, 'safikul', 'cash', '10.00', 'safikul', '2015-10-13', ''),
(2, 6, 'Bappa', 'cash', '20.00', 'safikul', '2015-10-13', ''),
(3, 6, 'Bappa', 'cash', '10.00', 'safikul', '2015-10-13', ''),
(4, 6, 'Bappa', 'cash', '12.00', 'safikul', '2015-10-13', ''),
(5, 6, 'Bappa', 'cash', '30.00', 'safikul', '2015-10-26', ''),
(6, 6, 'Bappa', 'cash', '250.00', 'safikul', '2015-10-26', ''),
(7, 10, 'Bappa1', 'cash', '10.00', 'safikul', '2016-03-23', ''),
(8, 10, 'Bappa1', 'cash', '10.00', 'safikul', '2016-03-28', ''),
(9, 11, 'qaded', 'cash', '22.00', 'safikul', '2016-05-11', '');

-- --------------------------------------------------------

--
-- Table structure for table `photo_gallery`
--

CREATE TABLE IF NOT EXISTS `photo_gallery` (
  `photo_gallery_id` int(11) NOT NULL AUTO_INCREMENT,
  `design_no` varchar(15) NOT NULL DEFAULT '0',
  `title` varchar(128) NOT NULL DEFAULT '',
  `image` varchar(255) NOT NULL DEFAULT '',
  `thumb_image` varchar(255) NOT NULL DEFAULT '',
  `is_default` enum('Y','N') NOT NULL DEFAULT 'Y',
  `sort_order` int(3) NOT NULL DEFAULT '0',
  `added_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`photo_gallery_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=18 ;

--
-- Dumping data for table `photo_gallery`
--

INSERT INTO `photo_gallery` (`photo_gallery_id`, `design_no`, `title`, `image`, `thumb_image`, `is_default`, `sort_order`, `added_on`, `modified_on`) VALUES
(1, '0', '', '2-17GV1S.jpeg', '2-17GV1S.jpeg', 'Y', 0, '2016-10-06 02:12:25', '0000-00-00 00:00:00'),
(2, '2314', '', 'logonfs-2A77JJ.png', 'logonfs-2A77JJ.png', 'Y', 0, '2016-10-06 22:36:00', '0000-00-00 00:00:00'),
(3, '6543', '', 'SAFIKUL-ISLAM-3REJAN.jpg', 'SAFIKUL-ISLAM-3REJAN.jpg', 'Y', 0, '2016-10-06 22:36:50', '0000-00-00 00:00:00'),
(4, '0', '', 'logo2-43KIJZ.PNG', 'logo2-43KIJZ.PNG', 'Y', 0, '2016-10-06 23:35:47', '0000-00-00 00:00:00'),
(5, 'R5462', '', 'nfsprofimg-5WOZWX.png', 'nfsprofimg-5WOZWX.png', 'Y', 0, '2016-10-06 23:37:20', '0000-00-00 00:00:00'),
(6, 'SA5568', '', 'M-1038--2260-6E2FRO.jpg', 'M-1038--2260-6E2FRO.jpg', 'Y', 0, '2016-10-06 23:55:56', '0000-00-00 00:00:00'),
(7, '777', '', 'banner-7TN58A.jpg', 'banner-7TN58A.jpg', 'Y', 0, '2016-10-07 00:47:33', '0000-00-00 00:00:00'),
(8, 'R5462', '', 'M-1117-2500-88LQ24.jpg', 'M-1117-2500-88LQ24.jpg', 'Y', 0, '2016-10-07 01:46:55', '0000-00-00 00:00:00'),
(9, '4672', '', '003-(2)-9X7T3G.jpg', '', 'Y', 0, '2016-10-27 00:16:44', '0000-00-00 00:00:00'),
(10, '4672', '', '003-(2)-106US7M.jpg', '', 'Y', 0, '2016-10-27 00:18:41', '0000-00-00 00:00:00'),
(11, '5432', '', 'M-1111-11Z8HD9.jpg', 'M-1111-11Z8HD9.jpg', 'Y', 0, '2016-10-30 23:51:14', '0000-00-00 00:00:00'),
(12, '78650', '', 'M-1038--2260-12ETL5X.jpg', 'M-1038--2260-12ETL5X.jpg', 'Y', 0, '2016-10-30 23:55:20', '0000-00-00 00:00:00'),
(13, '4672', '', 'M-1038--2260-135W030.jpg', 'M-1038--2260-135W030.jpg', 'Y', 0, '2016-10-30 23:59:49', '0000-00-00 00:00:00'),
(14, 'R5462', '', 'M-1111-14IMMVS.jpg', 'M-1111-14IMMVS.jpg', 'Y', 0, '2016-10-31 00:00:49', '0000-00-00 00:00:00'),
(15, '4672', '', 'M-1117-2500-15RMYUX.jpg', 'M-1117-2500-15RMYUX.jpg', 'Y', 0, '2016-10-31 00:01:41', '0000-00-00 00:00:00'),
(16, 'SA5568', '', 'M-1038--2260-160KZA5.jpg', 'M-1038--2260-160KZA5.jpg', 'Y', 0, '2016-10-31 00:22:25', '0000-00-00 00:00:00'),
(17, 'SA4289', '', 'sarah-17ACGRQ.jpg', 'sarah-17ACGRQ.jpg', 'Y', 0, '2016-11-10 12:54:43', '0000-00-00 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `plan_table`
--

CREATE TABLE IF NOT EXISTS `plan_table` (
  `plan_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `quantity` int(11) NOT NULL,
  `status` varchar(32) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `st_date` date NOT NULL,
  `end_date` date NOT NULL,
  `isue_date` date NOT NULL,
  `remarks` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`plan_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=4 ;

--
-- Dumping data for table `plan_table`
--

INSERT INTO `plan_table` (`plan_id`, `order_id`, `design_no`, `quantity`, `status`, `emp_id`, `st_date`, `end_date`, `isue_date`, `remarks`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 26, 'MRS111', 100, 'Dyeing', 316, '2015-07-03', '2015-07-31', '2015-08-13', '', '2015-07-03', '', '2015-08-05', ''),
(2, 26, 'MRS111', 10, 'Hand', 315, '2015-07-05', '2015-07-08', '0000-00-00', '', '2015-07-05', '', '0000-00-00', ''),
(3, 26, 'MRS111', 10, 'Kali Cutting', 315, '2015-07-16', '2015-07-07', '0000-00-00', '', '2015-07-05', '', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `product_color`
--

CREATE TABLE IF NOT EXISTS `product_color` (
  `pcolour_id` int(15) NOT NULL AUTO_INCREMENT,
  `design_no` varchar(24) NOT NULL,
  `pcolour` varchar(14) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  PRIMARY KEY (`pcolour_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=46 ;

--
-- Dumping data for table `product_color`
--

INSERT INTO `product_color` (`pcolour_id`, `design_no`, `pcolour`, `added_on`, `added_by`) VALUES
(2, 'SA1233', 'black', '2015-09-09', ''),
(3, 'S21376', 'black', '2015-09-09', ''),
(4, 'S21376', 'blue', '2015-09-09', ''),
(5, '2293', 'black', '2015-09-09', ''),
(6, '2293', 'blue', '2015-09-09', ''),
(7, '2345', 'red', '2015-11-01', ''),
(8, '2345', 'rdf', '2015-11-01', ''),
(9, 'S21376', 'rdf', '2015-11-01', ''),
(10, '3445', 'red', '2016-03-24', ''),
(11, '3445', 'black', '2016-03-24', ''),
(12, 'S3245', 'Red', '2016-08-29', ''),
(13, 'S3245', 'Blue', '2016-08-29', ''),
(14, 'S3245', 'Black', '2016-08-29', ''),
(15, 'M444', 'Black', '2016-08-29', ''),
(16, 'M444', 'Red', '2016-08-29', ''),
(17, 'M444', 'Blue', '2016-08-29', ''),
(18, '7788', 'Black', '2016-08-29', ''),
(19, '7788', 'Blue', '2016-08-29', ''),
(20, '4672', 'Pink', '2016-08-29', ''),
(21, '4672', 'Black', '2016-08-29', ''),
(22, '4672', 'Gagri', '2016-08-29', ''),
(23, '4445', 'Black', '2016-08-30', ''),
(24, '4445', 'Blue', '2016-08-30', ''),
(25, '4445', 'Red', '2016-08-30', ''),
(26, '2432', 'Black', '2016-09-01', ''),
(27, '2432', 'Blue', '2016-09-01', ''),
(28, '2432', 'Red', '2016-09-01', ''),
(29, 'm2341', 'Black', '2016-09-01', ''),
(30, 'm2341', 'Blue', '2016-09-01', ''),
(31, 'm2341', 'Red', '2016-09-01', ''),
(32, 'm2341', 'Pink', '2016-09-01', ''),
(33, 't3421', 'Black', '2016-10-08', ''),
(34, 't3421', 'Blue', '2016-10-08', ''),
(35, 't3421', 'Red', '2016-10-08', ''),
(36, '8765', 'Black', '2016-10-12', ''),
(37, '8765', 'Blue', '2016-10-12', ''),
(38, 'zzza', 'Blue', '2016-12-19', ''),
(39, 'zzzb', 'Blue', '2016-12-19', ''),
(40, 'ZZZC', 'Gajri', '2016-12-24', ''),
(41, 'ZZZC', 'Blue', '2016-12-24', ''),
(42, 'ZZ21', 'RED', '2016-12-29', ''),
(43, 'ZZZA', 'RED', '2017-01-03', ''),
(44, 'ZZZC', 'N.BLUE', '2017-01-12', ''),
(45, 'ZZZW', 'N.BLUE', '2017-01-21', '');

-- --------------------------------------------------------

--
-- Table structure for table `product_in`
--

CREATE TABLE IF NOT EXISTS `product_in` (
  `product_in_id` int(11) NOT NULL AUTO_INCREMENT,
  `design_no` varchar(32) NOT NULL,
  `bil_no` varchar(32) NOT NULL,
  `product_in` int(11) NOT NULL,
  `colour` varchar(32) NOT NULL,
  `remarks` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(30) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(30) NOT NULL,
  `stock_id` int(11) NOT NULL,
  PRIMARY KEY (`product_in_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=126 ;

--
-- Dumping data for table `product_in`
--

INSERT INTO `product_in` (`product_in_id`, `design_no`, `bil_no`, `product_in`, `colour`, `remarks`, `added_on`, `added_by`, `modified_on`, `modified_by`, `stock_id`) VALUES
(120, '8765', '3171', 20, 'Black', '', '2016-12-19', 'safikul', '0000-00-00', '', 0),
(121, '8765', '3171', 15, 'Blue', '', '2016-12-19', 'safikul', '0000-00-00', '', 0),
(122, 'zzza', '2342', 2, 'Blue', '', '2016-12-19', 'safikul', '0000-00-00', '', 0),
(123, 'zzzb', '3171', 10, 'Blue', '', '2016-12-19', 'safikul', '0000-00-00', '', 0),
(124, 'ZZZC', '1001', 10, 'Gajri', '', '2016-12-24', 'safikul', '0000-00-00', '', 0),
(125, 'ZZZC', '1001', 5, 'Blue', '', '2016-12-24', 'safikul', '0000-00-00', '', 0);

-- --------------------------------------------------------

--
-- Table structure for table `product_orders`
--

CREATE TABLE IF NOT EXISTS `product_orders` (
  `orders_id` int(32) NOT NULL AUTO_INCREMENT,
  `design_no` varchar(30) NOT NULL,
  `book_no` varchar(32) NOT NULL,
  `party_name` varchar(34) NOT NULL,
  `brokar` varchar(24) NOT NULL,
  `retahol` varchar(35) NOT NULL,
  `form` varchar(45) NOT NULL,
  `quantity` int(12) NOT NULL,
  `colour` varchar(100) NOT NULL,
  `payment_qty` int(11) NOT NULL,
  `priority` varchar(32) NOT NULL,
  `status` varchar(32) NOT NULL,
  `remark` text NOT NULL,
  `order_date` date NOT NULL,
  `target_date` date NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(40) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(40) NOT NULL,
  PRIMARY KEY (`orders_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=4 ;

--
-- Dumping data for table `product_orders`
--

INSERT INTO `product_orders` (`orders_id`, `design_no`, `book_no`, `party_name`, `brokar`, `retahol`, `form`, `quantity`, `colour`, `payment_qty`, `priority`, `status`, `remark`, `order_date`, `target_date`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 'ZZZA', '5889', '6', 'BAJRANG', 'RETAIL', 'Barasat', 0, '', 0, 'First', 'closed', '', '2017-01-11', '2017-01-12', '2017-01-11', '', '2017-01-12', ''),
(2, 'ZZZA', '100', '7', 'RETAIL', '', 'Barasat', 0, '', 0, 'First', 'cancel', '', '2017-01-11', '2017-01-12', '2017-01-11', '', '2017-03-01', ''),
(3, 'ZZZA', '3425', '8', 'BAJRANG', 'RETAIL', 'Barasat', 0, '', 0, 'First', 'closed', '', '2017-01-12', '2017-01-13', '2017-01-12', '', '2017-03-02', '');

-- --------------------------------------------------------

--
-- Table structure for table `product_order_cancel`
--

CREATE TABLE IF NOT EXISTS `product_order_cancel` (
  `cancel_id` int(15) NOT NULL AUTO_INCREMENT,
  `orders_id` int(15) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `reason` varchar(120) NOT NULL,
  `comment` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  PRIMARY KEY (`cancel_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=2 ;

--
-- Dumping data for table `product_order_cancel`
--

INSERT INTO `product_order_cancel` (`cancel_id`, `orders_id`, `design_no`, `reason`, `comment`, `added_on`, `added_by`) VALUES
(1, 2, 'ZZZA', 'Not interested any more', '', '2017-03-01', '');

-- --------------------------------------------------------

--
-- Table structure for table `product_order_dtl`
--

CREATE TABLE IF NOT EXISTS `product_order_dtl` (
  `porder_dtl_id` int(11) NOT NULL AUTO_INCREMENT,
  `orders_id` int(11) NOT NULL,
  `book_no` varchar(32) NOT NULL,
  `party_code` varchar(32) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `quantity` int(11) NOT NULL,
  `due_quantity` int(11) NOT NULL,
  `pay_quantity` int(11) NOT NULL,
  `colour` varchar(20) NOT NULL,
  `order_date` date NOT NULL,
  `target_date` date NOT NULL,
  `priority` varchar(32) NOT NULL,
  `remark` text NOT NULL,
  PRIMARY KEY (`porder_dtl_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=6 ;

--
-- Dumping data for table `product_order_dtl`
--

INSERT INTO `product_order_dtl` (`porder_dtl_id`, `orders_id`, `book_no`, `party_code`, `design_no`, `quantity`, `due_quantity`, `pay_quantity`, `colour`, `order_date`, `target_date`, `priority`, `remark`) VALUES
(1, 1, '5889', '6', 'ZZZA', 1, 0, 1, 'Blue+Red', '2017-01-11', '2017-01-12', 'First', ''),
(2, 2, '100', '7', 'ZZZA', 1, 0, 1, 'Blue', '2017-01-11', '2017-01-12', 'First', ''),
(3, 2, '100', '7', 'ZZZA', 2, 0, 1, 'RED', '2017-01-11', '2017-01-12', 'First', ''),
(4, 3, '3425', '8', 'ZZZA', 2, 0, 2, 'Blue', '2017-01-12', '2017-01-13', 'First', ''),
(5, 3, '3425', '8', 'ZZZA', 2, 0, 2, 'RED', '2017-01-12', '2017-01-13', 'First', '');

-- --------------------------------------------------------

--
-- Table structure for table `product_ord_deliver`
--

CREATE TABLE IF NOT EXISTS `product_ord_deliver` (
  `deliver_id` int(30) NOT NULL AUTO_INCREMENT,
  `orders_id` int(11) NOT NULL,
  `book_no` varchar(32) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `party_name` varchar(40) NOT NULL,
  `form` varchar(40) NOT NULL,
  `quantity` int(11) NOT NULL,
  `colour` varchar(20) NOT NULL,
  `description` text NOT NULL,
  `added_on` datetime NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` datetime NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`deliver_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=8 ;

--
-- Dumping data for table `product_ord_deliver`
--

INSERT INTO `product_ord_deliver` (`deliver_id`, `orders_id`, `book_no`, `design_no`, `party_name`, `form`, `quantity`, `colour`, `description`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 1, '5889', 'ZZZA', '6', 'Barasat', 1, 'Blue', '', '2017-01-12 11:33:14', '', '0000-00-00 00:00:00', ''),
(2, 2, '100', 'ZZZA', '7', 'Barasat', 1, 'RED', '', '2017-01-12 11:35:16', '', '0000-00-00 00:00:00', ''),
(3, 3, '3425', 'ZZZA', '8', 'Barasat', 1, 'Blue', '', '2017-01-12 11:43:50', '', '0000-00-00 00:00:00', ''),
(4, 3, '3425', 'ZZZA', '8', 'Barasat', 1, 'RED', '', '2017-01-12 11:44:02', '', '0000-00-00 00:00:00', ''),
(5, 2, '100', 'ZZZA', '7', 'Barasat', 1, 'Blue', '', '2017-02-14 11:45:57', '', '0000-00-00 00:00:00', ''),
(6, 3, '3425', 'ZZZA', '8', 'Barasat', 1, 'Blue', '', '2017-03-02 10:27:27', '', '0000-00-00 00:00:00', ''),
(7, 3, '3425', 'ZZZA', '8', 'Barasat', 1, 'RED', '', '2017-03-02 13:03:04', '', '0000-00-00 00:00:00', '');

-- --------------------------------------------------------

--
-- Table structure for table `product_sales`
--

CREATE TABLE IF NOT EXISTS `product_sales` (
  `sales_id` int(11) NOT NULL AUTO_INCREMENT,
  `design_no` varchar(32) NOT NULL,
  `sales` int(11) NOT NULL,
  `sale_colour` varchar(20) NOT NULL,
  `company` varchar(35) NOT NULL,
  `address` text NOT NULL,
  `contact_no` text NOT NULL,
  `remarks` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(30) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(30) NOT NULL,
  PRIMARY KEY (`sales_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=112 ;

--
-- Dumping data for table `product_sales`
--

INSERT INTO `product_sales` (`sales_id`, `design_no`, `sales`, `sale_colour`, `company`, `address`, `contact_no`, `remarks`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(106, '8765', 8, 'Black', 'Newsforshopping', 'Barasat, Kolkata', '9831697684', '', '2016-12-19', 'safikul', '0000-00-00', ''),
(107, '8765', 2, 'Blue', 'Newsforshopping', 'Barasat, Kolkata', '9831697684', '', '2016-12-19', 'safikul', '0000-00-00', ''),
(108, '8765', 2, 'Black', 'Newsforshopping', 'Barasat, Kolkata', '', '', '2016-12-19', 'safikul', '0000-00-00', ''),
(109, '8765', 1, 'Black', '3', 'Barasat', '', '', '2016-12-19', '', '0000-00-00', ''),
(110, 'zzza', 2, 'Blue', 'Newsforshopping', '', '', '', '2016-12-19', 'safikul', '0000-00-00', ''),
(111, 'zzzb', 2, 'Blue', 'Newsforshopping', 'Barasat, Kolkata', '', '', '2016-12-19', 'safikul', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_company`
--

CREATE TABLE IF NOT EXISTS `purchase_company` (
  `company_id` int(20) NOT NULL AUTO_INCREMENT,
  `company_name` varchar(40) NOT NULL,
  `address` text NOT NULL,
  `city` varchar(40) NOT NULL,
  `cphone` varchar(15) NOT NULL,
  `cemail` varchar(200) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(40) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(40) NOT NULL,
  PRIMARY KEY (`company_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=4 ;

--
-- Dumping data for table `purchase_company`
--

INSERT INTO `purchase_company` (`company_id`, `company_name`, `address`, `city`, `cphone`, `cemail`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 'GHDDSV', 'Barasat, Kolkata', 'Barasat', '9831697684', 'newsforshopping@gmail.com', '2017-02-07', 'safikul', '0000-00-00', ''),
(2, 'DGXZ', 'Barasat, Kolkata', 'Barasat', '9831697684', 'travelforu.info@gmail.com', '2017-02-07', 'safikul', '0000-00-00', ''),
(3, 'ADSER', 'Barasat, Kolkata', 'Barasat', '9831697684', 'newsforshopping@gmail.com', '2017-02-11', 'Safikul', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `rfri_comp_bbook`
--

CREATE TABLE IF NOT EXISTS `rfri_comp_bbook` (
  `bill_id` int(13) NOT NULL AUTO_INCREMENT,
  `bill_for` int(6) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(60) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(60) NOT NULL,
  `payment_status` varchar(32) NOT NULL,
  PRIMARY KEY (`bill_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=7 ;

--
-- Dumping data for table `rfri_comp_bbook`
--

INSERT INTO `rfri_comp_bbook` (`bill_id`, `bill_for`, `added_on`, `added_by`, `modified_on`, `modified_by`, `payment_status`) VALUES
(1, 333, '2017-01-23', 'Safikul', '0000-00-00', '', ''),
(2, 333, '2017-01-23', 'Safikul', '0000-00-00', '', ''),
(3, 333, '2017-01-31', 'Safikul', '0000-00-00', '', 'No'),
(4, 333, '2017-01-31', 'Safikul', '0000-00-00', '', 'No'),
(5, 333, '2017-02-28', 'Safikul', '0000-00-00', '', 'No'),
(6, 333, '2017-03-01', 'Safikul', '0000-00-00', '', 'No');

-- --------------------------------------------------------

--
-- Table structure for table `rfri_dye_bbook`
--

CREATE TABLE IF NOT EXISTS `rfri_dye_bbook` (
  `bill_id` int(13) NOT NULL AUTO_INCREMENT,
  `payment_status` varchar(32) NOT NULL,
  `bill_for` int(6) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(60) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(60) NOT NULL,
  PRIMARY KEY (`bill_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=21 ;

--
-- Dumping data for table `rfri_dye_bbook`
--

INSERT INTO `rfri_dye_bbook` (`bill_id`, `payment_status`, `bill_for`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, '', 322, '2017-01-06', 'Safikul', '0000-00-00', ''),
(2, '', 322, '2017-01-17', 'Safikul', '0000-00-00', ''),
(3, '', 322, '2017-01-18', 'Safikul', '0000-00-00', ''),
(4, '', 0, '2017-01-18', 'Safikul', '0000-00-00', ''),
(5, '', 0, '0000-00-00', '', '0000-00-00', ''),
(6, '', 0, '2017-01-18', 'Safikul', '0000-00-00', ''),
(7, '', 329, '2017-01-18', 'Safikul', '0000-00-00', ''),
(8, '', 322, '2017-01-19', 'Safikul', '0000-00-00', ''),
(9, '', 322, '2017-01-19', 'Safikul', '0000-00-00', ''),
(10, '', 322, '2017-01-19', 'Safikul', '0000-00-00', ''),
(11, '', 322, '2017-01-19', 'Safikul', '0000-00-00', ''),
(12, '', 322, '2017-01-19', 'Safikul', '0000-00-00', ''),
(13, '', 322, '2017-01-21', 'Safikul', '0000-00-00', ''),
(14, '', 322, '2017-01-23', 'Safikul', '0000-00-00', ''),
(15, '', 322, '2017-01-23', 'Safikul', '0000-00-00', ''),
(16, 'No', 322, '2017-02-03', 'Safikul', '0000-00-00', ''),
(17, 'No', 322, '2017-02-03', 'Safikul', '0000-00-00', ''),
(18, 'No', 322, '2017-02-03', 'Safikul', '0000-00-00', ''),
(19, 'No', 322, '2017-02-03', 'Safikul', '0000-00-00', ''),
(20, 'No', 322, '2017-02-03', 'Safikul', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `rfri_fs_bbook`
--

CREATE TABLE IF NOT EXISTS `rfri_fs_bbook` (
  `bill_id` int(13) NOT NULL AUTO_INCREMENT,
  `bill_for` int(6) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(60) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(60) NOT NULL,
  `payment_status` varchar(32) NOT NULL,
  PRIMARY KEY (`bill_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=8 ;

--
-- Dumping data for table `rfri_fs_bbook`
--

INSERT INTO `rfri_fs_bbook` (`bill_id`, `bill_for`, `added_on`, `added_by`, `modified_on`, `modified_by`, `payment_status`) VALUES
(1, 327, '2017-01-23', 'Safikul', '0000-00-00', '', ''),
(2, 327, '2017-01-23', 'Safikul', '0000-00-00', '', ''),
(3, 327, '2017-02-03', 'Safikul', '0000-00-00', '', 'No'),
(4, 327, '2017-02-13', 'Safikul', '0000-00-00', '', 'No'),
(5, 327, '2017-02-13', 'Safikul', '0000-00-00', '', 'No'),
(6, 327, '2017-02-14', 'Safikul', '0000-00-00', '', 'No'),
(7, 332, '2017-02-17', 'Safikul', '0000-00-00', '', 'No');

-- --------------------------------------------------------

--
-- Table structure for table `rfri_hand_bbook`
--

CREATE TABLE IF NOT EXISTS `rfri_hand_bbook` (
  `bill_id` int(13) NOT NULL AUTO_INCREMENT,
  `bill_for` int(6) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(60) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(60) NOT NULL,
  `payment_status` varchar(32) NOT NULL,
  PRIMARY KEY (`bill_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=14 ;

--
-- Dumping data for table `rfri_hand_bbook`
--

INSERT INTO `rfri_hand_bbook` (`bill_id`, `bill_for`, `added_on`, `added_by`, `modified_on`, `modified_by`, `payment_status`) VALUES
(1, 326, '2017-01-21', 'Safikul', '0000-00-00', '', ''),
(2, 326, '2017-01-21', 'Safikul', '0000-00-00', '', ''),
(3, 326, '2017-01-23', 'Safikul', '0000-00-00', '', ''),
(4, 326, '2017-01-23', 'Safikul', '0000-00-00', '', ''),
(5, 326, '2017-01-24', 'Safikul', '0000-00-00', '', ''),
(6, 326, '2017-01-25', 'Safikul', '0000-00-00', '', ''),
(7, 326, '2017-01-27', 'Safikul', '0000-00-00', '', ''),
(8, 326, '2017-01-27', 'Safikul', '0000-00-00', '', ''),
(9, 326, '2017-01-28', 'Safikul', '0000-00-00', '', 'No'),
(10, 326, '2017-02-02', 'Safikul', '0000-00-00', '', 'No'),
(11, 326, '2017-02-02', 'Safikul', '0000-00-00', '', 'No'),
(12, 326, '2017-02-02', 'Safikul', '0000-00-00', '', 'No'),
(13, 326, '2017-02-02', 'Safikul', '0000-00-00', '', 'No');

-- --------------------------------------------------------

--
-- Table structure for table `rfri_manual_bbook`
--

CREATE TABLE IF NOT EXISTS `rfri_manual_bbook` (
  `bill_id` int(13) NOT NULL AUTO_INCREMENT,
  `bill_for` int(6) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(60) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(60) NOT NULL,
  `payment_status` varchar(32) NOT NULL,
  PRIMARY KEY (`bill_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=5 ;

--
-- Dumping data for table `rfri_manual_bbook`
--

INSERT INTO `rfri_manual_bbook` (`bill_id`, `bill_for`, `added_on`, `added_by`, `modified_on`, `modified_by`, `payment_status`) VALUES
(1, 335, '2017-01-23', 'Safikul', '0000-00-00', '', ''),
(2, 335, '2017-01-23', 'Safikul', '0000-00-00', '', ''),
(3, 335, '2017-01-23', 'Safikul', '0000-00-00', '', ''),
(4, 335, '2017-01-23', 'Safikul', '0000-00-00', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `rozelle_orders`
--

CREATE TABLE IF NOT EXISTS `rozelle_orders` (
  `orders_id` int(32) NOT NULL AUTO_INCREMENT,
  `design_no` varchar(30) NOT NULL,
  `book_no` varchar(32) NOT NULL,
  `party_name` varchar(34) NOT NULL,
  `brokar` varchar(24) NOT NULL,
  `retahol` varchar(35) NOT NULL,
  `form` varchar(45) NOT NULL,
  `quantity` int(12) NOT NULL,
  `colour` varchar(100) NOT NULL,
  `payment_qty` int(11) NOT NULL,
  `priority` varchar(32) NOT NULL,
  `status` varchar(32) NOT NULL,
  `remark` text NOT NULL,
  `order_date` date NOT NULL,
  `target_date` date NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(40) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(40) NOT NULL,
  PRIMARY KEY (`orders_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=3 ;

--
-- Dumping data for table `rozelle_orders`
--

INSERT INTO `rozelle_orders` (`orders_id`, `design_no`, `book_no`, `party_name`, `brokar`, `retahol`, `form`, `quantity`, `colour`, `payment_qty`, `priority`, `status`, `remark`, `order_date`, `target_date`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, '8765', '5889', '3', 'Rozelle', 'hol', 'Barasat', 0, '', 0, 'First', 'open', '', '2016-10-22', '2016-10-23', '2016-10-22', '', '0000-00-00', ''),
(2, '8765', '5889', '3', 'Rozelle', 'hol', 'Barasat', 0, '', 0, 'First', 'closed', '', '2016-12-19', '2016-12-20', '2016-12-19', '', '2016-12-19', '');

-- --------------------------------------------------------

--
-- Table structure for table `rozelle_order_dtl`
--

CREATE TABLE IF NOT EXISTS `rozelle_order_dtl` (
  `rorder_dtl_id` int(11) NOT NULL AUTO_INCREMENT,
  `orders_id` int(11) NOT NULL,
  `book_no` varchar(32) NOT NULL,
  `party_code` varchar(32) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `quantity` int(11) NOT NULL,
  `due_quantity` int(11) NOT NULL,
  `pay_quantity` int(11) NOT NULL,
  `colour` varchar(20) NOT NULL,
  `order_date` date NOT NULL,
  `target_date` date NOT NULL,
  `priority` varchar(32) NOT NULL,
  `remark` text NOT NULL,
  PRIMARY KEY (`rorder_dtl_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=5 ;

--
-- Dumping data for table `rozelle_order_dtl`
--

INSERT INTO `rozelle_order_dtl` (`rorder_dtl_id`, `orders_id`, `book_no`, `party_code`, `design_no`, `quantity`, `due_quantity`, `pay_quantity`, `colour`, `order_date`, `target_date`, `priority`, `remark`) VALUES
(1, 1, '5889', '3', '8765', 1, 1, 0, 'Black', '2016-10-22', '2016-10-23', 'First', ''),
(2, 1, '5889', '3', '8765', 3, 2, 1, 'Blue', '2016-10-22', '2016-10-23', 'First', ''),
(3, 2, '5889', '3', '8765', 1, 0, 1, 'Black', '2016-12-19', '2016-12-20', 'First', ''),
(4, 2, '5889', '3', '8765', 3, 3, 0, 'Black', '2016-12-19', '2016-12-20', 'First', '');

-- --------------------------------------------------------

--
-- Table structure for table `rozelle_order_image`
--

CREATE TABLE IF NOT EXISTS `rozelle_order_image` (
  `order_image_id` int(11) NOT NULL AUTO_INCREMENT,
  `orders_id` int(11) NOT NULL DEFAULT '0',
  `title` varchar(128) NOT NULL DEFAULT '',
  `image` varchar(255) NOT NULL DEFAULT '',
  `thumb_image` varchar(255) NOT NULL DEFAULT '',
  `is_default` enum('Y','N') NOT NULL DEFAULT 'Y',
  `sort_order` int(3) NOT NULL DEFAULT '0',
  `added_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`order_image_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `rozelle_ord_deliver`
--

CREATE TABLE IF NOT EXISTS `rozelle_ord_deliver` (
  `deliver_id` int(30) NOT NULL AUTO_INCREMENT,
  `orders_id` int(11) NOT NULL,
  `book_no` varchar(32) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `party_name` varchar(40) NOT NULL,
  `form` varchar(40) NOT NULL,
  `quantity` int(11) NOT NULL,
  `colour` varchar(20) NOT NULL,
  `description` text NOT NULL,
  `added_on` datetime NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` datetime NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`deliver_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=3 ;

--
-- Dumping data for table `rozelle_ord_deliver`
--

INSERT INTO `rozelle_ord_deliver` (`deliver_id`, `orders_id`, `book_no`, `design_no`, `party_name`, `form`, `quantity`, `colour`, `description`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 1, '5889', '8765', '3', 'Barasat', 1, 'Blue', '', '2016-10-23 23:20:09', '', '0000-00-00 00:00:00', ''),
(2, 2, '5889', '8765', '3', 'Barasat', 1, 'Black', '', '2016-12-19 14:36:37', '', '0000-00-00 00:00:00', '');

-- --------------------------------------------------------

--
-- Table structure for table `roz_order_cancel`
--

CREATE TABLE IF NOT EXISTS `roz_order_cancel` (
  `cancel_id` int(15) NOT NULL AUTO_INCREMENT,
  `orders_id` int(15) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `reason` varchar(120) NOT NULL,
  `comment` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  PRIMARY KEY (`cancel_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `sample_computer`
--

CREATE TABLE IF NOT EXISTS `sample_computer` (
  `computer_id` int(11) NOT NULL AUTO_INCREMENT,
  `sample_id` int(11) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `sample_particular` varchar(100) NOT NULL,
  `sample_time` varchar(11) NOT NULL,
  `other_cost` decimal(6,2) NOT NULL,
  `com_design_no` varchar(32) NOT NULL,
  `stich_amount` int(32) NOT NULL,
  `material_cost` decimal(6,2) NOT NULL,
  `remarks` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`computer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `sample_db`
--

CREATE TABLE IF NOT EXISTS `sample_db` (
  `sample_id` int(11) NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) NOT NULL,
  `factory_id` int(6) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `total_time` decimal(8,2) NOT NULL,
  `total_cost` decimal(8,2) NOT NULL,
  `remarks` varchar(300) NOT NULL,
  `image` varchar(200) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`sample_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=6 ;

--
-- Dumping data for table `sample_db`
--

INSERT INTO `sample_db` (`sample_id`, `emp_id`, `factory_id`, `design_no`, `total_time`, `total_cost`, `remarks`, `image`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 8, 2, 'zzza', '10.00', '1217.28', '', '', '2016-12-19', 'safikul', '2017-02-17', 'safikul'),
(2, 8, 2, 'ZZZB', '3.00', '210.00', '', '', '2017-01-25', 'safikul', '2017-01-25', 'safikul'),
(3, 8, 2, '4672', '0.00', '1200.00', '', '', '2017-01-26', 'safikul', '2017-02-28', 'safikul'),
(4, 8, 2, 'ZZZC', '2.00', '1795.80', '', '', '2017-01-31', 'safikul', '2017-02-22', 'safikul'),
(5, 8, 2, 'ZZAA', '0.00', '710.00', '', '', '2017-02-16', 'safikul', '2017-02-16', 'safikul');

-- --------------------------------------------------------

--
-- Table structure for table `sample_db_dtls`
--

CREATE TABLE IF NOT EXISTS `sample_db_dtls` (
  `sample_dtls_id` int(11) NOT NULL AUTO_INCREMENT,
  `sample_id` int(11) NOT NULL,
  `emp_id` varchar(164) DEFAULT NULL,
  `designation` varchar(64) DEFAULT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`sample_dtls_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=3 ;

--
-- Dumping data for table `sample_db_dtls`
--

INSERT INTO `sample_db_dtls` (`sample_dtls_id`, `sample_id`, `emp_id`, `designation`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 1, '12', '19', '2016-12-19', 'safikul', '0000-00-00', ''),
(2, 1, '11', '22', '2016-12-19', 'safikul', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `sample_dye_materials`
--

CREATE TABLE IF NOT EXISTS `sample_dye_materials` (
  `sdm_id` int(11) NOT NULL AUTO_INCREMENT,
  `fabric_id` int(11) NOT NULL,
  `material_name` varchar(60) NOT NULL,
  `material_amount` decimal(8,2) NOT NULL,
  `mat_unit` varchar(30) NOT NULL,
  `mat_rate` decimal(8,2) NOT NULL,
  `mat_cost` decimal(8,2) NOT NULL,
  PRIMARY KEY (`sdm_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=2 ;

--
-- Dumping data for table `sample_dye_materials`
--

INSERT INTO `sample_dye_materials` (`sdm_id`, `fabric_id`, `material_name`, `material_amount`, `mat_unit`, `mat_rate`, `mat_cost`) VALUES
(1, 1, 'Mat1', '10.00', 'mg', '10.00', '100.00');

-- --------------------------------------------------------

--
-- Table structure for table `sample_fabric`
--

CREATE TABLE IF NOT EXISTS `sample_fabric` (
  `fabric_id` int(11) NOT NULL AUTO_INCREMENT,
  `sample_id` int(11) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `fabric_name` varchar(32) NOT NULL,
  `fab_amount` decimal(8,2) NOT NULL,
  `rate_per_meter` decimal(8,2) NOT NULL,
  `labour_rate` decimal(8,2) NOT NULL,
  `labour_cost` decimal(8,2) NOT NULL,
  `others_cost` decimal(8,2) NOT NULL,
  `total_cost` decimal(8,2) NOT NULL,
  `total_time` decimal(8,2) NOT NULL,
  `remarks` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`fabric_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=8 ;

--
-- Dumping data for table `sample_fabric`
--

INSERT INTO `sample_fabric` (`fabric_id`, `sample_id`, `design_no`, `fabric_name`, `fab_amount`, `rate_per_meter`, `labour_rate`, `labour_cost`, `others_cost`, `total_cost`, `total_time`, `remarks`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 1, 'zzza', 'Jorjet', '50.00', '4.00', '2.00', '100.00', '20.00', '420.00', '1.00', '', '2016-12-19', 'safikul', '0000-00-00', ''),
(2, 5, 'ZZAA', 'Jorjet', '7.00', '40.00', '10.00', '70.00', '0.00', '350.00', '0.00', '', '2017-02-16', 'safikul', '0000-00-00', ''),
(3, 5, 'ZZAA', 'Etab', '2.00', '50.00', '20.00', '40.00', '0.00', '140.00', '0.00', '', '2017-02-16', 'safikul', '0000-00-00', ''),
(4, 4, 'ZZZC', 'Georgette(Jacket)', '5.00', '90.00', '15.00', '75.00', '0.00', '525.00', '0.00', '', '2017-02-22', 'safikul', '0000-00-00', ''),
(5, 4, 'ZZZC', 'Taffeta(Jacket)', '3.00', '50.00', '15.00', '45.00', '0.00', '195.00', '0.00', '', '2017-02-22', 'safikul', '0000-00-00', ''),
(6, 4, 'ZZZC', 'Taffeta(Pant)', '2.50', '50.00', '15.00', '37.50', '0.00', '162.50', '0.00', '', '2017-02-22', 'safikul', '0000-00-00', ''),
(7, 4, 'ZZZC', 'Chiffon', '2.50', '70.00', '15.00', '37.50', '0.00', '212.50', '0.00', '', '2017-02-22', 'safikul', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `sample_fstich`
--

CREATE TABLE IF NOT EXISTS `sample_fstich` (
  `fstich_id` int(11) NOT NULL AUTO_INCREMENT,
  `sample_id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `sample_particular` varchar(60) NOT NULL,
  `sample_time` varchar(11) NOT NULL,
  `labour_cost` decimal(6,2) NOT NULL,
  `material_cost` decimal(8,2) NOT NULL,
  `others_cost` decimal(6,2) NOT NULL,
  `total_cost` decimal(8,2) NOT NULL,
  `remarks` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`fstich_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=6 ;

--
-- Dumping data for table `sample_fstich`
--

INSERT INTO `sample_fstich` (`fstich_id`, `sample_id`, `emp_id`, `design_no`, `sample_particular`, `sample_time`, `labour_cost`, `material_cost`, `others_cost`, `total_cost`, `remarks`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 1, 12, 'zzza', 'Anakali', '2', '120.00', '0.00', '20.00', '140.00', '', '2017-02-16', 'safikul', '0000-00-00', ''),
(2, 5, 12, 'ZZAA', 'Anakali', '', '120.00', '0.00', '0.00', '120.00', '', '2017-02-16', 'safikul', '0000-00-00', ''),
(3, 1, 12, 'zzza', 'Dupatta', '', '20.00', '0.00', '0.00', '20.00', '', '2017-02-17', 'safikul', '0000-00-00', ''),
(4, 4, 12, 'ZZZC', 'Anakali', '', '120.00', '0.00', '0.00', '120.00', '', '2017-02-17', 'safikul', '0000-00-00', ''),
(5, 4, 12, 'ZZZC', 'Dupatta', '', '20.00', '0.00', '0.00', '20.00', '', '2017-02-17', 'safikul', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `sample_gallery`
--

CREATE TABLE IF NOT EXISTS `sample_gallery` (
  `sample_gallery_id` int(11) NOT NULL AUTO_INCREMENT,
  `factory_id` int(2) NOT NULL,
  `design_no` varchar(15) NOT NULL DEFAULT '0',
  `title` varchar(220) NOT NULL DEFAULT '',
  `dcolor` varchar(40) NOT NULL,
  `pprices` decimal(8,2) NOT NULL,
  `pstatus` varchar(60) NOT NULL,
  `image` varchar(255) NOT NULL DEFAULT '',
  `thumb_image` varchar(255) NOT NULL DEFAULT '',
  `is_default` enum('Y','N') NOT NULL DEFAULT 'Y',
  `sort_order` int(3) NOT NULL DEFAULT '0',
  `added_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `added_by` varchar(60) NOT NULL,
  `modified_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_by` varchar(60) NOT NULL,
  PRIMARY KEY (`sample_gallery_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=13 ;

--
-- Dumping data for table `sample_gallery`
--

INSERT INTO `sample_gallery` (`sample_gallery_id`, `factory_id`, `design_no`, `title`, `dcolor`, `pprices`, `pstatus`, `image`, `thumb_image`, `is_default`, `sort_order`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(2, 2, 'ZZAP', 'Anarkali', 'Gajri', '4000.00', 'Complete', 'ZZAP-26QVWX.jpg', 'ZZAP-26QVWX.jpg', 'Y', 0, '2016-12-23 17:35:47', 'safikul', '0000-00-00 00:00:00', ''),
(3, 2, 'ZZZK', 'Jacket Pattern', 'N.BLUE', '2050.00', 'Complete', 'ZZZK-3EIUUP.jpg', 'ZZZK-3EIUUP.jpg', 'Y', 0, '2016-12-23 17:55:11', 'safikul', '2016-12-26 17:29:10', 'safikul'),
(4, 2, 'ZZZI', 'Anarkali', 'N.BLUE', '4000.00', 'Up Coming', 'ZZZI-4RUOQ7.jpg', 'ZZZI-4RUOQ7.jpg', 'Y', 0, '2016-12-23 18:18:50', 'safikul', '2016-12-26 17:27:58', 'safikul'),
(5, 2, 'ZZZC', 'Western', 'RANI', '3000.00', 'Up Coming', 'ZZZC-5E1173.jpg', 'ZZZC-5E1173.jpg', 'Y', 0, '2016-12-23 18:20:10', 'safikul', '2016-12-26 17:27:32', 'safikul'),
(6, 2, 'ZZZC', 'Anarkali', 'FIROJI', '4000.00', 'Complete', 'ZZZM-64RLGA.jpg', 'ZZZM-64RLGA.jpg', 'Y', 0, '2016-12-24 18:17:35', 'safikul', '2017-01-12 18:55:39', 'safikul'),
(7, 2, 'Test22', 'Anarkali', 'RED', '4050.00', 'Complete', 'ZZAP-7RS6PB.jpg', 'ZZAP-7RS6PB.jpg', 'Y', 0, '2016-12-28 12:39:42', 'safikul', '2016-12-28 12:44:46', 'safikul'),
(8, 2, 'tst344', 'Anarkali', 'N.BLUE', '4000.00', 'Up Coming', 'd9fccdef-0395-404a-93f8-f239e99a7f04-876Q9E.jpg', 'd9fccdef-0395-404a-93f8-f239e99a7f04-876Q9E.jpg', 'Y', 0, '2016-12-28 18:30:01', 'safikul', '2016-12-28 18:31:11', 'safikul'),
(9, 2, 'ZZZC', 'State', 'N.BLUE', '4000.00', 'Complete', 'Aishwarya-Rai_003911-9A7KN1.jpg', 'Aishwarya-Rai_003911-9A7KN1.jpg', 'Y', 0, '2017-01-12 18:59:13', 'safikul', '2017-01-28 11:55:13', 'safikul'),
(10, 2, 'ZZZG', 'State Pattern', 'N.BLUE', '4000.00', 'Complete', 'ZZZG-10FB2E3.jpg', 'ZZZG-10FB2E3.jpg', 'Y', 0, '2017-01-28 12:08:07', 'safikul', '2017-01-28 13:23:57', 'safikul'),
(11, 2, 'ZZZA', 'Anarkali', 'N.BLUE', '4000.00', 'Complete', '_c9c5c860-20b7-11e6-86a8-6aa3f93e5d3e-11W7JCS.jpg', '_c9c5c860-20b7-11e6-86a8-6aa3f93e5d3e-11W7JCS.jpg', 'Y', 0, '2017-02-03 11:06:56', 'safikul', '0000-00-00 00:00:00', ''),
(12, 2, 'ZZZW', 'Anarkali', 'N.BLUE', '2050.00', 'Complete', 'Katrina-Kaif-In-Golden-Bridal-Lehnga-12R2V8V.jpg', 'Katrina-Kaif-In-Golden-Bridal-Lehnga-12R2V8V.jpg', 'Y', 0, '2017-02-09 14:37:11', 'safikul', '0000-00-00 00:00:00', '');

-- --------------------------------------------------------

--
-- Table structure for table `sample_hand`
--

CREATE TABLE IF NOT EXISTS `sample_hand` (
  `hand_id` int(11) NOT NULL AUTO_INCREMENT,
  `sample_id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `sample_particular` varchar(100) NOT NULL,
  `sample_time` varchar(11) NOT NULL,
  `labour_rate` decimal(8,2) NOT NULL,
  `labour_cost` decimal(8,2) NOT NULL,
  `material_cost` decimal(6,2) NOT NULL,
  `other_cost` decimal(6,2) NOT NULL,
  `total_cost` decimal(8,2) NOT NULL,
  `remarks` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  `work_type` varchar(30) NOT NULL,
  PRIMARY KEY (`hand_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=9 ;

--
-- Dumping data for table `sample_hand`
--

INSERT INTO `sample_hand` (`hand_id`, `sample_id`, `emp_id`, `design_no`, `sample_particular`, `sample_time`, `labour_rate`, `labour_cost`, `material_cost`, `other_cost`, `total_cost`, `remarks`, `added_on`, `added_by`, `modified_on`, `modified_by`, `work_type`) VALUES
(1, 1, 12, 'zzza', 'Slip', '2', '50.00', '100.00', '150.00', '50.00', '300.00', '', '2016-12-19', 'safikul', '0000-00-00', '', ''),
(2, 1, 12, 'zzza', 'Body font', '3', '30.00', '90.00', '170.00', '0.00', '260.00', '', '2017-01-24', 'safikul', '0000-00-00', '', ''),
(3, 2, 11, 'ZZZB', 'font', '3', '30.00', '90.00', '100.00', '20.00', '210.00', '', '2017-01-25', 'safikul', '0000-00-00', '', ''),
(4, 4, 12, 'ZZZC', 'Yoke', '2', '30.00', '60.00', '8.00', '0.00', '68.00', '', '2017-02-02', 'safikul', '0000-00-00', '', 'PureHand'),
(5, 4, 12, 'ZZZC', 'Body', '', '0.00', '0.00', '22.80', '70.00', '92.80', '', '2017-02-02', 'safikul', '0000-00-00', '', 'HighLight'),
(6, 5, 12, 'ZZAA', 'All Set', '', '0.00', '0.00', '0.00', '100.00', '100.00', '', '2017-02-16', 'safikul', '0000-00-00', '', 'HighLight'),
(7, 1, 12, 'zzza', 'All Set', '', '30.00', '0.00', '2.88', '0.00', '2.88', '', '2017-02-16', 'safikul', '0000-00-00', '', 'PureHand'),
(8, 1, 12, 'zzza', 'All Set 1', '2', '30.00', '60.00', '14.40', '0.00', '74.40', '', '2017-02-16', 'safikul', '0000-00-00', '', 'PureHand');

-- --------------------------------------------------------

--
-- Table structure for table `sample_hand_materials`
--

CREATE TABLE IF NOT EXISTS `sample_hand_materials` (
  `shm_id` int(11) NOT NULL AUTO_INCREMENT,
  `hand_id` int(11) NOT NULL,
  `material_name` varchar(60) NOT NULL,
  `material_amount` decimal(8,2) NOT NULL,
  `mat_unit` varchar(30) NOT NULL,
  `mat_rate` decimal(8,2) NOT NULL,
  `mat_cost` decimal(8,2) NOT NULL,
  PRIMARY KEY (`shm_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=11 ;

--
-- Dumping data for table `sample_hand_materials`
--

INSERT INTO `sample_hand_materials` (`shm_id`, `hand_id`, `material_name`, `material_amount`, `mat_unit`, `mat_rate`, `mat_cost`) VALUES
(1, 1, 'Mat1', '20.00', 'mg', '5.00', '100.00'),
(2, 1, 'thread', '5.00', 'tube', '10.00', '50.00'),
(3, 2, 'Mat1', '4.00', 'gm', '30.00', '120.00'),
(4, 2, 'jharchand', '1.00', 'packet', '50.00', '50.00'),
(5, 3, 'jharchand', '4.00', 'gm', '10.00', '40.00'),
(6, 3, 'thread', '2.00', 'packet', '30.00', '60.00'),
(7, 4, 'thread', '4.00', 'gm', '2.00', '8.00'),
(8, 5, 'Suroski', '30.00', 'gm', '0.76', '22.80'),
(9, 7, 'fabric1', '4.00', 'gm', '0.72', '2.88'),
(10, 8, 'fabric2', '20.00', 'gm', '0.72', '14.40');

-- --------------------------------------------------------

--
-- Table structure for table `sample_kali`
--

CREATE TABLE IF NOT EXISTS `sample_kali` (
  `kali_id` int(11) NOT NULL AUTO_INCREMENT,
  `sample_id` int(11) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `sample_time` varchar(11) NOT NULL,
  `kali_rate` decimal(6,2) NOT NULL,
  `kali_name` varchar(32) NOT NULL,
  `no_of_kali` int(11) NOT NULL,
  `material_cost` decimal(6,2) NOT NULL,
  `remarks` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(11) NOT NULL,
  PRIMARY KEY (`kali_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=6 ;

--
-- Dumping data for table `sample_kali`
--

INSERT INTO `sample_kali` (`kali_id`, `sample_id`, `design_no`, `sample_time`, `kali_rate`, `kali_name`, `no_of_kali`, `material_cost`, `remarks`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(4, 8, 'SA123', '2', '2.00', 'SHDA', 100, '40.00', '', '2015-06-09', '', '0000-00-00', ''),
(5, 9, 'MRS111', '2', '2.00', 'SHDA', 87, '200.00', '', '2015-06-23', '', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `sample_manual`
--

CREATE TABLE IF NOT EXISTS `sample_manual` (
  `manual_id` int(11) NOT NULL AUTO_INCREMENT,
  `sample_id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `sample_particular` varchar(100) NOT NULL,
  `sample_time` varchar(11) NOT NULL,
  `labour_rate` decimal(8,2) NOT NULL,
  `labour_cost` decimal(6,2) NOT NULL,
  `material_cost` decimal(8,2) NOT NULL,
  `other_cost` decimal(6,2) NOT NULL,
  `total_cost` decimal(8,2) NOT NULL,
  `remarks` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`manual_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `sample_manualari_materials`
--

CREATE TABLE IF NOT EXISTS `sample_manualari_materials` (
  `smam_id` int(11) NOT NULL AUTO_INCREMENT,
  `manual_arri_id` int(11) NOT NULL,
  `material_name` varchar(60) NOT NULL,
  `material_amount` decimal(8,2) NOT NULL,
  `mat_unit` varchar(30) NOT NULL,
  `mat_rate` decimal(8,2) NOT NULL,
  `mat_cost` decimal(8,2) NOT NULL,
  PRIMARY KEY (`smam_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `sample_manualemb_materials`
--

CREATE TABLE IF NOT EXISTS `sample_manualemb_materials` (
  `smem_id` int(11) NOT NULL AUTO_INCREMENT,
  `manual_emb_id` int(11) NOT NULL,
  `material_name` varchar(60) NOT NULL,
  `material_amount` decimal(8,2) NOT NULL,
  `mat_unit` varchar(30) NOT NULL,
  `mat_rate` decimal(8,2) NOT NULL,
  `mat_cost` decimal(8,2) NOT NULL,
  PRIMARY KEY (`smem_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `sample_manual_aari`
--

CREATE TABLE IF NOT EXISTS `sample_manual_aari` (
  `manual_arri_id` int(11) NOT NULL AUTO_INCREMENT,
  `sample_id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `sample_particular` varchar(100) NOT NULL,
  `sample_time` varchar(11) NOT NULL,
  `labour_rate` decimal(8,2) NOT NULL,
  `labour_cost` decimal(6,2) NOT NULL,
  `material_cost` decimal(8,2) NOT NULL,
  `other_cost` decimal(6,2) NOT NULL,
  `total_cost` decimal(8,2) NOT NULL,
  `remarks` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`manual_arri_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `sample_manual_embrotary`
--

CREATE TABLE IF NOT EXISTS `sample_manual_embrotary` (
  `manual_emb_id` int(11) NOT NULL AUTO_INCREMENT,
  `sample_id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `sample_particular` varchar(100) NOT NULL,
  `sample_time` varchar(11) NOT NULL,
  `labour_rate` decimal(8,2) NOT NULL,
  `labour_cost` decimal(6,2) NOT NULL,
  `material_cost` decimal(8,2) NOT NULL,
  `other_cost` decimal(6,2) NOT NULL,
  `total_cost` decimal(8,2) NOT NULL,
  `remarks` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`manual_emb_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `sample_table`
--

CREATE TABLE IF NOT EXISTS `sample_table` (
  `sample_id` int(11) NOT NULL AUTO_INCREMENT,
  `design_no` varchar(32) NOT NULL,
  `labour_type` varchar(32) NOT NULL,
  `remarks` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`sample_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=10 ;

--
-- Dumping data for table `sample_table`
--

INSERT INTO `sample_table` (`sample_id`, `design_no`, `labour_type`, `remarks`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(8, 'SA123', 'In House', '', '2015-06-09', '', '0000-00-00', ''),
(9, 'MRS111', 'In House', '', '2015-06-13', 'Safikul', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `scomputer_aari`
--

CREATE TABLE IF NOT EXISTS `scomputer_aari` (
  `computer_aari_id` int(11) NOT NULL AUTO_INCREMENT,
  `sample_id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `sample_particular` varchar(100) NOT NULL,
  `sample_time` varchar(11) NOT NULL,
  `other_cost` decimal(6,2) NOT NULL,
  `com_design_no` varchar(32) NOT NULL,
  `stich_amount` int(32) NOT NULL,
  `stich_rate` decimal(8,2) NOT NULL,
  `stich_cost` decimal(8,2) NOT NULL,
  `material_cost` decimal(6,2) NOT NULL,
  `total_cost` decimal(8,2) NOT NULL,
  `remarks` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  `no_of_heads` decimal(8,2) NOT NULL,
  PRIMARY KEY (`computer_aari_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `scomputer_ari_material`
--

CREATE TABLE IF NOT EXISTS `scomputer_ari_material` (
  `scma_id` int(11) NOT NULL AUTO_INCREMENT,
  `computer_aari_id` int(11) NOT NULL,
  `material_name` varchar(60) NOT NULL,
  `material_amount` decimal(8,2) NOT NULL,
  `mat_unit` varchar(30) NOT NULL,
  `mat_rate` decimal(8,2) NOT NULL,
  `mat_cost` decimal(8,2) NOT NULL,
  PRIMARY KEY (`scma_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `scomputer_embroidery`
--

CREATE TABLE IF NOT EXISTS `scomputer_embroidery` (
  `computer_emb_id` int(11) NOT NULL AUTO_INCREMENT,
  `sample_id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `sample_particular` varchar(100) NOT NULL,
  `sample_time` varchar(11) NOT NULL,
  `other_cost` decimal(6,2) NOT NULL,
  `com_design_no` varchar(32) NOT NULL,
  `stich_amount` int(32) NOT NULL,
  `stich_rate` decimal(8,2) NOT NULL,
  `stich_cost` decimal(8,2) NOT NULL,
  `material_cost` decimal(6,2) NOT NULL,
  `total_cost` decimal(8,2) NOT NULL,
  `remarks` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  `no_of_heads` decimal(8,2) NOT NULL,
  PRIMARY KEY (`computer_emb_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=15 ;

--
-- Dumping data for table `scomputer_embroidery`
--

INSERT INTO `scomputer_embroidery` (`computer_emb_id`, `sample_id`, `emp_id`, `design_no`, `sample_particular`, `sample_time`, `other_cost`, `com_design_no`, `stich_amount`, `stich_rate`, `stich_cost`, `material_cost`, `total_cost`, `remarks`, `added_on`, `added_by`, `modified_on`, `modified_by`, `no_of_heads`) VALUES
(1, 1, 12, 'zzza', 'Kali', '2', '0.00', 'ZZZA1', 23900, '70.00', '16.73', '0.00', '16.73', '', '2017-01-30', '6', '0000-00-00', '', '6.00'),
(2, 4, 12, 'ZZZC', 'Suit', '2', '2.00', 'ZZZC(1)', 452677, '70.00', '316.87', '0.00', '318.87', '', '2017-01-31', '6', '0000-00-00', '', '6.00'),
(3, 4, 12, 'ZZZC', 'Kali', '3', '0.00', 'ZZZC(2)', 56238, '70.00', '39.37', '0.00', '39.37', '', '2017-01-31', '5', '0000-00-00', '', '0.00'),
(4, 4, 12, 'ZZZC', 'Border', '2', '0.00', 'ZZZC(3)', 526457, '70.00', '368.52', '0.00', '368.52', '', '2017-01-31', 'safikul', '0000-00-00', '', '3.00'),
(6, 4, 12, 'ZZZC', 'Kali', '', '0.00', 'ZZZC20', 100000, '0.80', '800.00', '0.00', '800.00', '', '2017-02-20', 'safikul', '0000-00-00', '', '8.00'),
(7, 4, 12, 'ZZZC', 'Border', '', '0.00', 'ZZZC(4)', 50000, '0.80', '400.00', '0.00', '400.00', '', '2017-02-20', 'safikul', '0000-00-00', '', '0.00'),
(11, 3, 12, '4672', 'Kali', '', '0.00', '4672(1)', 100000, '0.80', '800.00', '0.00', '800.00', '', '2017-03-01', 'safikul', '0000-00-00', '', '8.00'),
(12, 1, 12, 'zzza', 'Border', '', '0.00', 'ZZZA(2)', 100000, '0.80', '800.00', '0.00', '800.00', '', '2017-03-01', 'safikul', '0000-00-00', '', '3.00'),
(13, 3, 12, '4672', 'Border', '', '0.00', '4672(3)', 50000, '20.00', '60.00', '0.00', '60.00', '', '2017-03-01', 'safikul', '0000-00-00', '', '3.00'),
(14, 1, 12, 'zzza', 'Kali', '', '0.00', 'zzza6', 100000, '50.00', '400.00', '0.00', '400.00', '', '2017-03-03', 'safikul', '0000-00-00', '', '8.00');

-- --------------------------------------------------------

--
-- Table structure for table `scomputer_emb_material`
--

CREATE TABLE IF NOT EXISTS `scomputer_emb_material` (
  `scemb_id` int(11) NOT NULL AUTO_INCREMENT,
  `computer_emb_id` int(11) NOT NULL,
  `material_name` varchar(60) NOT NULL,
  `material_amount` decimal(8,2) NOT NULL,
  `mat_unit` varchar(30) NOT NULL,
  `mat_rate` decimal(8,2) NOT NULL,
  `mat_cost` decimal(8,2) NOT NULL,
  PRIMARY KEY (`scemb_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=5 ;

--
-- Dumping data for table `scomputer_emb_material`
--

INSERT INTO `scomputer_emb_material` (`scemb_id`, `computer_emb_id`, `material_name`, `material_amount`, `mat_unit`, `mat_rate`, `mat_cost`) VALUES
(1, 1, 'febric', '4.20', 'm', '0.00', '0.00'),
(2, 2, 'thread', '4.00', 'gm', '0.00', '0.00'),
(3, 3, 'febric', '4.00', 'm', '0.00', '0.00'),
(4, 4, 'febric', '4.00', 'm', '0.00', '0.00');

-- --------------------------------------------------------

--
-- Table structure for table `sfinalstitch_material`
--

CREATE TABLE IF NOT EXISTS `sfinalstitch_material` (
  `sfs_id` int(11) NOT NULL AUTO_INCREMENT,
  `fstich_id` int(11) NOT NULL,
  `material_name` varchar(60) NOT NULL,
  `material_amount` decimal(8,2) NOT NULL,
  `mat_unit` varchar(30) NOT NULL,
  `mat_rate` decimal(8,2) NOT NULL,
  `mat_cost` decimal(8,2) NOT NULL,
  PRIMARY KEY (`sfs_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `sgallery_details`
--

CREATE TABLE IF NOT EXISTS `sgallery_details` (
  `sgallery_dtl_id` int(16) NOT NULL AUTO_INCREMENT,
  `sample_gallery_id` int(16) NOT NULL,
  `images` varchar(200) NOT NULL,
  PRIMARY KEY (`sgallery_dtl_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=3 ;

--
-- Dumping data for table `sgallery_details`
--

INSERT INTO `sgallery_details` (`sgallery_dtl_id`, `sample_gallery_id`, `images`) VALUES
(1, 5, '1470506935806-14WYJ7.jpg'),
(2, 5, 'amazon-2ZCODS.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `status`
--

CREATE TABLE IF NOT EXISTS `status` (
  `status_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` varchar(30) NOT NULL DEFAULT '0',
  `customer_id` int(11) NOT NULL DEFAULT '0',
  `orders_id` varchar(64) NOT NULL DEFAULT '',
  `design_no` varchar(32) NOT NULL DEFAULT '',
  `customer_name` varchar(128) NOT NULL DEFAULT '',
  `address1` varchar(128) NOT NULL DEFAULT '',
  `address2` varchar(32) DEFAULT NULL,
  `town_id` varchar(123) NOT NULL,
  `county_id` int(11) DEFAULT NULL,
  `province_id` varchar(123) DEFAULT NULL,
  `postcode` varchar(10) DEFAULT NULL,
  `phone` varchar(32) DEFAULT NULL,
  `country_code` varchar(123) NOT NULL,
  `email` varchar(130) NOT NULL,
  `work_status_id` int(11) NOT NULL DEFAULT '1',
  PRIMARY KEY (`status_id`),
  FULLTEXT KEY `full_index_order` (`orders_id`,`customer_name`,`address1`,`address2`,`postcode`,`phone`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=1772 ;

-- --------------------------------------------------------

--
-- Table structure for table `status_table`
--

CREATE TABLE IF NOT EXISTS `status_table` (
  `status_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` varchar(60) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `employee_id` int(12) NOT NULL,
  `order_date` date NOT NULL,
  `target_date` date NOT NULL,
  `quantity` int(11) NOT NULL,
  `dyeing` varchar(32) NOT NULL,
  `hand` varchar(32) NOT NULL,
  `manual` varchar(32) NOT NULL,
  `computer` varchar(32) NOT NULL,
  `kcutting` varchar(32) NOT NULL,
  `fstiching` varchar(32) NOT NULL,
  `iron` varchar(32) NOT NULL,
  `packing` varchar(32) NOT NULL,
  `status` varchar(32) NOT NULL,
  `remark` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`status_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=51 ;

--
-- Dumping data for table `status_table`
--

INSERT INTO `status_table` (`status_id`, `order_id`, `design_no`, `employee_id`, `order_date`, `target_date`, `quantity`, `dyeing`, `hand`, `manual`, `computer`, `kcutting`, `fstiching`, `iron`, `packing`, `status`, `remark`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(46, '79', 'ZZZA', 315, '2017-01-20', '2017-01-27', 0, 'Running', 'Running', 'complete', 'Running', '', 'running', '', 'incomplete', '', '', '2017-01-20', '', '2017-03-01', ''),
(47, '80', 'ZZZC', 315, '2017-01-21', '2017-01-27', 0, 'complete', 'Running', '', 'complete', '', 'Running', '', 'complete', '', '', '2017-01-21', '', '2017-02-28', ''),
(48, '81', 'XXXAS', 315, '2017-02-15', '2017-02-16', 0, 'Pending', '', '', '', '', '', '', '', '', '', '2017-02-15', '', '0000-00-00', ''),
(49, '82', '4672', 315, '2017-02-15', '2017-02-16', 0, 'complete', '', '', '', '', '', '', '', '', '', '2017-02-15', '', '2017-02-15', ''),
(50, '81', 'ZZZC', 315, '2017-02-16', '2017-02-18', 0, 'Pending', '', '', '', '', '', '', '', '', '<p>test order</p>', '2017-02-16', '', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `stich_particular_rate`
--

CREATE TABLE IF NOT EXISTS `stich_particular_rate` (
  `rate_id` int(11) NOT NULL AUTO_INCREMENT,
  `particulars` varchar(60) NOT NULL,
  `particular_rate` decimal(8,2) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`rate_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=4 ;

--
-- Dumping data for table `stich_particular_rate`
--

INSERT INTO `stich_particular_rate` (`rate_id`, `particulars`, `particular_rate`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 'Anakali', '120.00', '2017-02-04', '', '0000-00-00', ''),
(2, 'Dupatta', '20.00', '2017-02-04', '', '0000-00-00', ''),
(3, 'Churi Pant', '40.00', '2017-02-04', '', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `stich_rate`
--

CREATE TABLE IF NOT EXISTS `stich_rate` (
  `rate_id` int(11) NOT NULL AUTO_INCREMENT,
  `design_no` varchar(32) NOT NULL,
  `particulars` varchar(60) NOT NULL,
  `particular_rate` decimal(8,2) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`rate_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=24 ;

--
-- Dumping data for table `stich_rate`
--

INSERT INTO `stich_rate` (`rate_id`, `design_no`, `particulars`, `particular_rate`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(8, '65432', 'Blause', '12.00', '2015-09-29', '', '0000-00-00', ''),
(9, '23421', 'Suit', '50.00', '2015-09-29', '', '0000-00-00', ''),
(10, '56743', 'Blause', '15.00', '2015-09-29', '', '0000-00-00', ''),
(11, '20022', 'Blause', '16.00', '2015-09-29', '', '0000-00-00', ''),
(12, '1234', 'Blause', '12.00', '2015-09-29', '', '0000-00-00', ''),
(13, '20022', 'Suit', '110.00', '2015-10-06', '', '0000-00-00', ''),
(14, '99999', 'Dopatta', '50.00', '2015-10-06', '', '0000-00-00', ''),
(15, '2344', 'Blause', '50.00', '2015-10-06', '', '0000-00-00', ''),
(16, 'SA4289', 'Blause', '12.00', '2015-12-24', '', '0000-00-00', ''),
(17, 'aaas', 'ttd', '12.00', '2016-03-28', '', '0000-00-00', ''),
(18, '99999', 'Blause', '110.00', '2016-04-13', '', '0000-00-00', ''),
(19, 'R5462', 'Blause', '12.00', '2017-01-20', '', '0000-00-00', ''),
(20, 'R5462', 'Suit', '50.00', '2017-01-20', '', '0000-00-00', ''),
(21, 'AAAQ', '', '110.00', '2017-01-24', '', '0000-00-00', ''),
(22, 'ZZZA', '', '110.00', '2017-01-24', '', '0000-00-00', ''),
(23, 'ZZZC', '', '160.00', '2017-02-03', '', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `stock`
--

CREATE TABLE IF NOT EXISTS `stock` (
  `stock_id` int(11) NOT NULL AUTO_INCREMENT,
  `design_no` varchar(32) NOT NULL,
  `stock` int(8) NOT NULL,
  `product_in` int(8) NOT NULL,
  `sales` int(8) NOT NULL,
  `net_sales` int(11) NOT NULL,
  `goods_return` int(5) NOT NULL,
  `remarks` text NOT NULL,
  `add_date` date NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`stock_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=25 ;

--
-- Dumping data for table `stock`
--

INSERT INTO `stock` (`stock_id`, `design_no`, `stock`, `product_in`, `sales`, `net_sales`, `goods_return`, `remarks`, `add_date`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(21, 'zzza', 2, 2, 2, 1, -1, '', '2016-12-19', '2016-12-19', 'safikul', '2016-12-19', ''),
(22, '8765', 22, 35, 13, 9, 4, '', '2016-12-19', '2016-12-19', 'safikul', '2016-12-19', ''),
(23, 'zzzb', 10, 10, 2, 0, 0, '', '2016-12-19', '2016-12-19', 'safikul', '2016-12-19', ''),
(24, 'ZZZC', 15, 15, 0, 0, 0, '', '2016-12-24', '2016-12-24', 'safikul', '2016-12-24', 'safikul');

-- --------------------------------------------------------

--
-- Table structure for table `stock_details`
--

CREATE TABLE IF NOT EXISTS `stock_details` (
  `stock_dtl_id` int(11) NOT NULL AUTO_INCREMENT,
  `stock_id` int(11) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `colour` varchar(20) NOT NULL,
  `quantity` int(11) NOT NULL,
  `quantity_in` int(11) NOT NULL,
  `sales` int(11) NOT NULL,
  `net_sales` int(11) NOT NULL,
  `quantity_return` int(11) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`stock_dtl_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=138 ;

--
-- Dumping data for table `stock_details`
--

INSERT INTO `stock_details` (`stock_dtl_id`, `stock_id`, `design_no`, `colour`, `quantity`, `quantity_in`, `sales`, `net_sales`, `quantity_return`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(131, 22, '8765', 'Black', 9, 20, 11, 9, 2, '2016-12-19', 'safikul', '2016-12-19', ''),
(132, 22, '8765', 'Blue', 13, 15, 2, 0, 2, '2016-12-19', 'safikul', '2016-12-19', ''),
(133, 21, 'zzza', 'Blue', 2, 2, 2, 1, -1, '2016-12-19', 'safikul', '2016-12-19', ''),
(134, 23, 'zzzb', 'Blue', 10, 10, 2, 0, 0, '2016-12-19', 'safikul', '2016-12-19', ''),
(135, 24, 'ZZZC', 'RANI', 10, 10, 0, 0, 0, '2016-12-24', 'safikul', '0000-00-00', ''),
(136, 24, 'ZZZC', 'N.BLUE', 5, 5, 0, 0, 0, '2016-12-24', 'safikul', '0000-00-00', ''),
(137, 1, 'ZZZA', 'Blue', 2, 2, 0, 0, 0, '2017-01-03', 'Bappa', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `stock_products`
--

CREATE TABLE IF NOT EXISTS `stock_products` (
  `stock_id` int(11) NOT NULL AUTO_INCREMENT,
  `design_no` varchar(32) NOT NULL,
  `stock` int(8) NOT NULL,
  `product_in` int(8) NOT NULL,
  `sales` int(8) NOT NULL,
  `net_sales` int(11) NOT NULL,
  `goods_return` int(5) NOT NULL,
  `remarks` text NOT NULL,
  `add_date` date NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`stock_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=9 ;

--
-- Dumping data for table `stock_products`
--

INSERT INTO `stock_products` (`stock_id`, `design_no`, `stock`, `product_in`, `sales`, `net_sales`, `goods_return`, `remarks`, `add_date`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(2, 'ZZZA', 10, 18, 9, 9, 0, '', '2017-01-03', '2017-01-03', 'Bappa', '2017-03-02', ''),
(3, 'ZZZC', 49, 49, 0, 0, 0, '', '2017-01-12', '2017-01-12', 'Safikul', '2017-02-14', 'Safikul'),
(4, '2344', 19, 19, 0, 0, 0, '', '2017-01-20', '2017-01-20', 'Safikul', '2017-01-20', 'Safikul'),
(5, 'SA4289', 2, 2, 0, 0, 0, '', '2017-01-20', '2017-01-20', 'Safikul', '2017-01-20', 'Safikul'),
(6, '', 0, 0, 0, 0, 0, '', '2017-01-20', '2017-01-20', 'Safikul', '0000-00-00', ''),
(7, 'R5462', 1, 1, 0, 0, 0, '', '2017-01-20', '2017-01-20', 'Safikul', '2017-01-20', 'Safikul'),
(8, 'ZZZW', 0, 0, 0, 0, 0, '', '2017-01-21', '2017-01-21', 'Safikul', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `stock_products_details`
--

CREATE TABLE IF NOT EXISTS `stock_products_details` (
  `stock_dtl_id` int(11) NOT NULL AUTO_INCREMENT,
  `stock_id` int(11) NOT NULL,
  `design_no` varchar(32) NOT NULL,
  `colour` varchar(20) NOT NULL,
  `quantity` int(11) NOT NULL,
  `quantity_in` int(11) NOT NULL,
  `sales` int(11) NOT NULL,
  `net_sales` int(11) NOT NULL,
  `quantity_return` int(11) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(32) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(32) NOT NULL,
  PRIMARY KEY (`stock_dtl_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=12 ;

--
-- Dumping data for table `stock_products_details`
--

INSERT INTO `stock_products_details` (`stock_dtl_id`, `stock_id`, `design_no`, `colour`, `quantity`, `quantity_in`, `sales`, `net_sales`, `quantity_return`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 2, 'ZZZA', 'Blue', 2, 7, 6, 6, 0, '2017-01-03', 'Bappa', '2017-03-02', ''),
(2, 2, 'ZZZA', 'RED', 7, 10, 3, 3, 0, '2017-01-03', 'Bappa', '2017-03-02', ''),
(3, 3, 'ZZZC', 'Gajri', 10, 10, 0, 0, 0, '2017-01-12', 'Safikul', '0000-00-00', ''),
(4, 3, 'ZZZC', 'Blue', 3, 3, 0, 0, 0, '2017-01-12', 'Safikul', '0000-00-00', ''),
(5, 3, 'ZZZC', 'N.BLUE', 10, 10, 0, 0, 0, '2017-01-12', 'Safikul', '0000-00-00', ''),
(6, 4, '2344', 'red', 17, 17, 0, 0, 0, '2017-01-20', 'Safikul', '2017-01-20', 'Safikul'),
(7, 5, 'SA4289', 'red', 3, 3, 0, 0, 0, '2017-01-20', 'Safikul', '2017-01-20', 'Safikul'),
(8, 7, 'R5462', 'red', 1, 1, 0, 0, 0, '2017-01-20', 'Safikul', '0000-00-00', ''),
(9, 2, 'ZZZA', 'N.BLUE', 1, 1, 0, 0, 0, '2017-01-24', 'Safikul', '0000-00-00', ''),
(10, 3, 'ZZZC', 'RED', 4, 4, 0, 0, 0, '2017-02-14', 'Safikul', '2017-02-14', 'Safikul'),
(11, 3, 'ZZZC', 'RANI', 22, 22, 0, 0, 0, '2017-02-14', 'Safikul', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `stock_products_return`
--

CREATE TABLE IF NOT EXISTS `stock_products_return` (
  `greturn_id` int(11) NOT NULL AUTO_INCREMENT,
  `stock_id` int(11) NOT NULL,
  `greturn` int(11) NOT NULL,
  `grcolour` varchar(32) NOT NULL,
  `party_code` int(20) NOT NULL,
  `remarks` text NOT NULL,
  `ready_gd` int(11) NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(30) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(30) NOT NULL,
  PRIMARY KEY (`greturn_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=2 ;

--
-- Dumping data for table `stock_products_return`
--

INSERT INTO `stock_products_return` (`greturn_id`, `stock_id`, `greturn`, `grcolour`, `party_code`, `remarks`, `ready_gd`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 2, 0, 'Blue', 6, '', 1, '2017-01-04', '', '2017-01-04', '');

-- --------------------------------------------------------

--
-- Table structure for table `stock_product_in`
--

CREATE TABLE IF NOT EXISTS `stock_product_in` (
  `product_in_id` int(11) NOT NULL AUTO_INCREMENT,
  `design_no` varchar(32) NOT NULL,
  `bil_no` varchar(32) NOT NULL,
  `product_in` int(11) NOT NULL,
  `colour` varchar(32) NOT NULL,
  `remarks` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(30) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(30) NOT NULL,
  `stock_id` int(11) NOT NULL,
  PRIMARY KEY (`product_in_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=24 ;

--
-- Dumping data for table `stock_product_in`
--

INSERT INTO `stock_product_in` (`product_in_id`, `design_no`, `bil_no`, `product_in`, `colour`, `remarks`, `added_on`, `added_by`, `modified_on`, `modified_by`, `stock_id`) VALUES
(2, 'ZZZA', '123', 3, 'Blue', '', '2017-01-03', 'Bappa', '0000-00-00', '', 0),
(3, 'ZZZA', '432', 10, 'RED', '', '2017-01-03', 'Bappa', '0000-00-00', '', 0),
(4, 'ZZZA', '432', 2, 'Blue', '', '2017-01-03', 'Bappa', '0000-00-00', '', 0),
(5, 'ZZZA', '2345', 2, 'Blue', '', '2017-01-04', 'Bappa', '0000-00-00', '', 0),
(6, 'ZZZC', '3171', 10, 'Gajri', '', '2017-01-12', 'Safikul', '0000-00-00', '', 0),
(7, 'ZZZC', '3171', 3, 'Blue', '', '2017-01-12', 'Safikul', '0000-00-00', '', 0),
(8, 'ZZZC', '3171', 10, 'N.BLUE', '', '2017-01-12', 'Safikul', '0000-00-00', '', 0),
(9, '2344', '4321', 1, 'red', '', '2017-01-20', 'Safikul', '0000-00-00', '', 0),
(10, '2344', '4321', 1, 'red', '', '2017-01-20', 'Safikul', '0000-00-00', '', 0),
(11, '2344', '4321', 1, 'red', '', '2017-01-20', 'Safikul', '0000-00-00', '', 0),
(12, '2344', '4321', 1, 'red', '', '2017-01-20', 'Safikul', '0000-00-00', '', 0),
(13, '2344', '4321', 1, 'red', '', '2017-01-20', 'Safikul', '0000-00-00', '', 0),
(14, '2344', '4321', 1, 'red', '', '2017-01-20', 'Safikul', '0000-00-00', '', 0),
(15, '2344', '4321', 16, 'red', '', '2017-01-20', 'Safikul', '0000-00-00', '', 0),
(16, 'SA4289', '56709', 1, 'red', '', '2017-01-20', 'Safikul', '0000-00-00', '', 0),
(17, 'SA4289', '56709', 1, 'red', '', '2017-01-20', 'Safikul', '0000-00-00', '', 0),
(18, 'SA4289', '56709', 1, 'red', '', '2017-01-20', 'Safikul', '0000-00-00', '', 0),
(19, 'R5462', '231', 1, 'red', '', '2017-01-20', 'Safikul', '0000-00-00', '', 0),
(20, 'ZZZA', '2', 1, 'N.BLUE', '', '2017-01-24', 'Safikul', '0000-00-00', '', 0),
(21, 'ZZZC', '3', 3, 'RED', '', '2017-02-14', 'Safikul', '0000-00-00', '', 0),
(22, 'ZZZC', '3', 1, 'RED', '', '2017-02-14', 'Safikul', '0000-00-00', '', 0),
(23, 'ZZZC', '3', 22, 'RANI', '', '2017-02-14', 'Safikul', '0000-00-00', '', 0);

-- --------------------------------------------------------

--
-- Table structure for table `stock_product_sales`
--

CREATE TABLE IF NOT EXISTS `stock_product_sales` (
  `sales_id` int(11) NOT NULL AUTO_INCREMENT,
  `design_no` varchar(32) NOT NULL,
  `sales` int(11) NOT NULL,
  `sale_colour` varchar(20) NOT NULL,
  `company` varchar(35) NOT NULL,
  `address` text NOT NULL,
  `contact_no` text NOT NULL,
  `remarks` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(30) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(30) NOT NULL,
  PRIMARY KEY (`sales_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=9 ;

--
-- Dumping data for table `stock_product_sales`
--

INSERT INTO `stock_product_sales` (`sales_id`, `design_no`, `sales`, `sale_colour`, `company`, `address`, `contact_no`, `remarks`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 'ZZZA', 2, 'Blue', 'Newsforshopping', 'Barasat, Kolkata', '9831697684', '', '2017-01-04', 'Bappa', '0000-00-00', ''),
(2, 'ZZZA', 1, 'Blue', '6', 'Barasat', '', '', '2017-01-12', '', '0000-00-00', ''),
(3, 'ZZZA', 1, 'RED', '7', 'Barasat', '', '', '2017-01-12', '', '0000-00-00', ''),
(4, 'ZZZA', 1, 'Blue', '8', 'Barasat', '', '', '2017-01-12', '', '0000-00-00', ''),
(5, 'ZZZA', 1, 'RED', '8', 'Barasat', '', '', '2017-01-12', '', '0000-00-00', ''),
(6, 'ZZZA', 1, 'Blue', '7', 'Barasat', '', '', '2017-02-14', '', '0000-00-00', ''),
(7, 'ZZZA', 1, 'Blue', '8', 'Barasat', '', '', '2017-03-02', '', '0000-00-00', ''),
(8, 'ZZZA', 1, 'RED', '8', 'Barasat', '', '', '2017-03-02', '', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `s_ajax_chat_messages`
--

CREATE TABLE IF NOT EXISTS `s_ajax_chat_messages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `member_id` int(11) NOT NULL,
  `member_name` varchar(255) NOT NULL,
  `message` varchar(255) NOT NULL,
  `when` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 AUTO_INCREMENT=10 ;

--
-- Dumping data for table `s_ajax_chat_messages`
--

INSERT INTO `s_ajax_chat_messages` (`id`, `member_id`, `member_name`, `message`, `when`) VALUES
(1, 1, 'User1', 'hi..', 1478025926),
(2, 1, 'User1', 'hi..', 1478025928),
(3, 1, 'User1', 'hello..', 1478025959),
(4, 1, 'User1', 'hello..', 1478026058),
(5, 1, 'User1', 'hello..', 1478026064),
(6, 1, 'Admin', 'vghg', 1478028282),
(7, 1, 'Admin', 'vghg', 1478028290),
(8, 1, 'Admin', 'gggg', 1482379781),
(9, 1, 'Admin', 'gggg', 1482379782);

-- --------------------------------------------------------

--
-- Table structure for table `s_members`
--

CREATE TABLE IF NOT EXISTS `s_members` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `pass` varchar(40) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 AUTO_INCREMENT=3 ;

--
-- Dumping data for table `s_members`
--

INSERT INTO `s_members` (`id`, `name`, `pass`) VALUES
(1, 'Admin', 'd8578edf8458ce06fbc5bb76a58c5ca4'),
(2, 'Employee', 'd8578edf8458ce06fbc5bb76a58c5ca4');

-- --------------------------------------------------------

--
-- Table structure for table `thread`
--

CREATE TABLE IF NOT EXISTS `thread` (
  `thread_id` int(11) NOT NULL AUTO_INCREMENT,
  `thread_name` varchar(60) NOT NULL,
  `c_stock` int(11) NOT NULL,
  `lastdate` date NOT NULL,
  `remark` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(50) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(50) NOT NULL,
  PRIMARY KEY (`thread_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=5 ;

--
-- Dumping data for table `thread`
--

INSERT INTO `thread` (`thread_id`, `thread_name`, `c_stock`, `lastdate`, `remark`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 'Asbgd', 12, '2015-04-05', '', '2015-04-05', '', '0000-00-00', ''),
(3, 'Cambrick', 0, '0000-00-00', '', '2015-04-05', '', '0000-00-00', ''),
(4, 'Black', 12, '2015-04-06', '', '2015-04-06', '', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `thread_in`
--

CREATE TABLE IF NOT EXISTS `thread_in` (
  `thread_in_id` int(11) NOT NULL AUTO_INCREMENT,
  `thread_name` varchar(60) NOT NULL,
  `thr_amount` int(11) NOT NULL,
  `cus_name` varchar(120) NOT NULL,
  `company` varchar(60) NOT NULL,
  `from_w` varchar(60) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `totalamount` decimal(10,2) NOT NULL,
  `remark` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(50) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(50) NOT NULL,
  PRIMARY KEY (`thread_in_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=5 ;

--
-- Dumping data for table `thread_in`
--

INSERT INTO `thread_in` (`thread_in_id`, `thread_name`, `thr_amount`, `cus_name`, `company`, `from_w`, `price`, `totalamount`, `remark`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(1, 'Asbgd', 12, '', 'BETI', 'Berhampore', '70.00', '840.00', '', '2015-04-06', '', '0000-00-00', ''),
(2, 'Black', 12, '', 'BETI', 'Berhampore', '34.00', '408.00', '', '2015-04-06', '', '0000-00-00', ''),
(3, 'Black', 10, '', 'DRUT', 'Deli', '70.00', '700.00', '', '2015-04-06', '', '0000-00-00', ''),
(4, 'Black', 12, '', 'DRUT', 'Deli', '70.00', '840.00', '', '2015-04-06', '', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `thread_out`
--

CREATE TABLE IF NOT EXISTS `thread_out` (
  `thread_out_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` varchar(32) NOT NULL,
  `thread_name` varchar(60) NOT NULL,
  `thr_amount` int(11) NOT NULL,
  `company` varchar(60) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `totalamount` decimal(10,2) NOT NULL,
  `cus_id` varchar(120) NOT NULL,
  `cus_name` varchar(120) NOT NULL,
  `remark` text NOT NULL,
  `added_on` date NOT NULL,
  `added_by` varchar(50) NOT NULL,
  `modified_on` date NOT NULL,
  `modified_by` varchar(50) NOT NULL,
  PRIMARY KEY (`thread_out_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=3 ;

--
-- Dumping data for table `thread_out`
--

INSERT INTO `thread_out` (`thread_out_id`, `order_id`, `thread_name`, `thr_amount`, `company`, `price`, `totalamount`, `cus_id`, `cus_name`, `remark`, `added_on`, `added_by`, `modified_on`, `modified_by`) VALUES
(2, '312', 'Black', 10, 'BETI', '70.00', '700.00', '324', 'safikul', '', '2015-04-06', '', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `work_status`
--

CREATE TABLE IF NOT EXISTS `work_status` (
  `work_status_id` int(11) NOT NULL AUTO_INCREMENT,
  `work_status_name` varchar(32) NOT NULL DEFAULT '',
  `sort_order` int(2) NOT NULL DEFAULT '1',
  `added_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_on` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`work_status_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=7 ;

--
-- Dumping data for table `work_status`
--

INSERT INTO `work_status` (`work_status_id`, `work_status_name`, `sort_order`, `added_on`, `modified_on`) VALUES
(1, 'Dyeing', 1, '2015-02-25 00:00:00', '0000-00-00 00:00:00'),
(2, 'Hand', 1, '2015-02-25 00:00:00', '0000-00-00 00:00:00'),
(3, 'Manual', 1, '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(4, 'Computer', 1, '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(5, 'Kali Cutting', 1, '2015-02-25 00:00:00', '0000-00-00 00:00:00'),
(6, 'Final Stiching', 1, '2015-02-25 00:00:00', '0000-00-00 00:00:00');

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
