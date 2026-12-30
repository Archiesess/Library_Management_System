-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 15, 2026 at 10:50 AM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dbah`
--

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `book_id` int(10) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED DEFAULT NULL,
  `title` varchar(500) NOT NULL DEFAULT 'Untitled Book',
  `isbn` varchar(32) DEFAULT NULL,
  `publisher` varchar(255) DEFAULT NULL,
  `publication_year` varchar(16) DEFAULT NULL,
  `synopsis` text DEFAULT NULL,
  `cover_image` varchar(500) DEFAULT NULL,
  `total_copies` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `available_copies` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `status` enum('Available','Borrowed','Damaged','Missing','Withdrawn') NOT NULL DEFAULT 'Available',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`book_id`, `category_id`, `title`, `isbn`, `publisher`, `publication_year`, `synopsis`, `cover_image`, `total_copies`, `available_copies`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 'Sa aking panahon : 13 piling katha (at isa pa!)', '9715844820', 'Quezon City : C & E Publishing, [2006]', '2006', 'vi, 213 pages', NULL, 1, 0, 'Borrowed', '2026-12-15 07:18:41', '2026-12-15 09:31:12'),
(2, 17, 'Elements of good teaching', '9716856798', 'Quezon City : Lorimar Publishing, [2007]', '2007', 'xii, 178 pages', NULL, 1, 0, 'Borrowed', '2026-12-15 07:18:41', '2026-12-15 09:31:02'),
(3, 17, 'Assessment of learning 1', '9716856835', 'Quezon City : Lorimar Publishing, [2007]', '2007', 'vi, 119 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(4, 17, 'Methods of teaching', '9716856598', 'Quezon City : Lorimar Publishing, [2006]', '2006', '109 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(5, 17, 'Educational technology 1', '9716856941', 'Quezon City : Lorimar Publishing, [2008]', '2008', 'xii, 202 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(6, 17, 'Educational technology 2 : selection, production and utilization of appropriate technology tools for instruction', '9716856859', 'Quezon City : Lorimar Publishing, [2007]', '2007', 'vii, 106 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(7, 23, 'Filipino 3 : ang masining na pagpapahayag (retorika)', '9716857504', 'Quezon City : Lorimar Publishing, [2013]', '2013', 'x, 135 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(8, 7, 'Authentic assessment of student learning outcomes : assessment of learning 2', '9716857665', 'Quezon City : Lorimar Publishing, [2013]', '2013', 'vii, 113 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(9, 3, 'Readings in world literature', '9715845177', 'Quezon City : C & E Publishing, [2006]', '2006', 'xii, 268 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(10, 23, 'Sikolohiya ng wikang Filipino : mga simulain, pamamaraan at nilalaman', '9715843557', 'Quezon City : C & E Publishing, [2003]', '2003', '254 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(11, 23, 'Mga babasahin sa agham panlipunang Pilipino : sikolohiyang Pilipino, pilipinohiya, at pantayog', '9789715846295', 'Quezon City : C & E Publishing, [2007]', '2007', 'xii, 302 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(12, 17, 'Social dimensions of education', '9789719924258', 'Quezon City : C & E Publishing, [2011]', '2011', 'xiv, 300 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(13, 23, 'Politics, governance and government with Philippine constitution', '9715843646', 'Quezon City : C & E Publishing, 2004', '2004', '567 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(14, 18, 'Basic naval architecture manual for allied marine professions', '9715844006', 'Quezon City : C & E Publishing, [2005]', '2005', 'vii, 186 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(15, 16, 'Tourism : principles, practices, philosophies', '9789812533081', 'Hoboken, NJ : John Wiley, [2009]', '2009', 'xix, 624 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(16, 17, 'Special topics in education', '9716857399', 'Quezon City : Lorimar Publishing, [2012-2013]', '2012', '4 volumes', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(17, 11, 'Tcl/Tk programming for the absolute beginner', '9781598634389', 'Boston, MA : Thomson Course Technology, [2008]', '2008', 'xviii, 366 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(18, 11, 'Google apps : administrator guide', '9781598634518', 'Boston, MA : Thomson Course Technology, [2008]', '2008', 'xvi, 240 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(19, 11, 'Basic HTML', '9781904467083', 'Oxford, OX : Payne-Gallway Publishers, [2003]', '2003', '64 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(20, 24, 'Mysteries of the Bible : exploring the secrets of the unexplained', '785327878', 'Lincolnwood, Illinois : Publications International,', NULL, '287 pages : color illustrations, color maps', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(21, 23, 'Man overboard : essays by, for, and of the smart Filipino male', '9718280340', 'Quezon City : Milflores Publishing, [2005]', '2005', 'ix, 178 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(22, 3, 'Lost and found : and other essays', '9789715426343', 'Quezon City : University of the Philippines Press,', NULL, 'nxv, 113 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(23, 23, 'After 100 years ... what next?', '9789716010077', '[Manila] : [Celia Diaz-Laurel], [2010]', '2010', 'xvii, 305 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(24, 17, 'Learning playground', '9780716602255', 'Chicago, IL : World Book, [2012]', '2012', '10 volumes : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(25, 17, 'Child and adolescent development : looking at learners at different life stages', '9716857214', 'Quezon City : Lorimar Publishing, [2010]', '2010', 'viii, 329 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(26, 4, 'Madeline and the old house in Paris', '9780670784851', 'New York : Viking, 2013', '2013', '1 volume (unpaged) : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(27, 17, 'English plus : basic grammar focusing on communicative functions', '9716856369', 'Quezon City : Lorimar Publishing, [2003]', '2003', '184 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(28, 4, 'The Grolier children\'s dictionary', '9780753402856', 'London : Kingfisher, [1993]', '1993', '2 volumes : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(29, 11, 'Peter Norton\'s introduction to computers', '71255125', 'New York : Mc Graw-Hill, [2006]', '2006', 'xxvi, 656 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(30, 17, 'Basic Internet for schools : teacher\'s book & photocopiable worksheets', '9781903112113', 'Christchurch Street : Payne-Gallway', NULL, '59 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(31, 14, 'Building blocks of science', '9780716614203', 'Chicago, IL : World Book, [2012]', '2012', '10 volumes : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(32, 23, 'National development via National Service Training Program (NSTP) : literacy training service 1', '9716856466', 'Quezon City : Lorimar Publishing, [2005]', '2005', 'iii, 116 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(33, 17, 'Methods of teaching', '9716857412', 'Quezon City : Lorimar Publishing, [2012]', '2012', 'ix, 190 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(34, 17, 'The teaching profession', '9716856736', 'Quezon City : Lorimar Publishing, [2006]', '2006', 'v, 253 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(35, 17, 'Practice teaching handbook', '9789710508419', 'Malabon City : Jimczyville Publications, [2011]', '2011', 'x, 186 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(36, 17, 'Principles of teaching 1', '9789710508525', 'Malabon City : Jimczyville Publications, [2011]', '2011', 'vi, 164 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(37, 19, 'Physical education 2 : rhythmic activities', '9789710161072', 'Malabon City : Jimczyville Publication, [2012]', '2012', 'vi, 146 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(38, 19, 'Physical education 4 : team sports', '9789710161041', 'Malabon City : Jimczyville Publications, [2013]', '2013', 'vi, 348 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(39, 11, 'Gender, information technology, and health', '9715424821', 'Quezon City : University of the Philippine Press, [2005]', '2005', 'viii, 219 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(40, 17, 'Grammar and composition handbook : high school 1', '28175514', 'New York : Glencoe McGraw-Hill, [2000]', '2000', 'xiv, 641 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(41, 12, 'Art : texts and contexts : an interactive workbook in humanities', '9789710508044', 'Malabon City : Jimczyville Publications, [2010]', '2010', 'viii, 242 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(42, 23, 'Stupid is forever', '9789718161278', 'Quezon City : ABS-CBN Publishing, [2014]', '2014', 'xiii, 132 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(43, 1, 'The 21st century Webster\'s international encyclopedia : the new illustrated reference guide', '9781600814624', 'Naples, FA : Typoon Media, 2011', '2011', '2 volumes : color illustrations, color maps', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(44, 23, 'Constructing the Filipina : a history of women\'s magazines, 1891-2002', '9715424279', 'Quezon City : University of the Philippines Press,', NULL, 'xi, 121 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(45, 24, 'The Bible story', '9715810675', 'Washington, DC : Review and Herald, [2005]', '2005', '10 volumes : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(46, 23, 'Liberation theology in the Philippines : faith in a revolution', '9715554997', 'Manila : De La Salle University Press, [2004]', '2004', 'xviii, 129 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(47, 1, 'Ask me series', '9780871975324', 'Bristol, UK : Southwestern Company', NULL, '14 volumes : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(48, 12, 'Pantahanang sining at teknolohiya K : (may kahalagahang pansangkatauhan)', NULL, 'Quezon City : JMC Press, [1987]', '1987', 'xiii, 204 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(49, 16, 'Office management : principles and practices', '9710860127', 'Mandaluyong City : National Book Store,', NULL, 'xiv, 245 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(50, 14, 'Building vital health', '9718537007', 'Manila : Eastern Publishing, [1988]', '1988', '192 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(51, 4, 'Uncle Arthur\'s best stories', '9771019043', 'Maryland, USA : Review and Herald, [2002]', '2002', '4 volumes : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(52, 21, 'Student discovery science encyclopedia', '9780716675075', 'Chicago, Illinois : World Book, [2011]', '2011', '13 volumes : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(53, 15, 'Politics and governance : with Philippine constitution', '9716912609', 'Quezon City : Central Professional Books, [2002]', '2002', 'xxvi, 282 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(54, 15, 'The law of public officers', '9789716916188', 'Quezon City : Central Professional Books, 2007', '2007', 'xlviii, 448 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(55, 15, 'Political law compendium', '9789716919530', 'Quezon City : Central Book Supply, 2009', '2009', 'xlvi, 843 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(56, 15, 'The 1987 Philippine constitution : a comprehensive reviewer : 2010 supplement : (covering cases until April 2010)', '9789712357060', 'Manila : Rex Book Store, [2010]', '2010', 'viii, 92 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(57, 13, 'The compleat marriage', '812703243', '[S.l.] : Review and Herald, [1986]', '1986', '175 p.', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(58, 21, 'Public service act, admiralty and maritime law : with related/pertinent special laws', '9711603721', 'Quezon City : Central Book Supply, 1998', '1998', 'vii, 267 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(59, 5, 'Bagets : an anthology of Filipino young adult fiction', '9789715425179', 'Quezon City : University of the Philippines Press, [2006]', '2006', 'viii, 168 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(60, 21, 'Handbook on pleadings, practice and procedure before the labor arbiters', '9789710110605', 'Quezon City : Central Book Supply, 2010', '2010', 'xvi, 796 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(61, 21, 'Medical, nursing, medical technology, midwifery, dental, optometry laws in the Philippines and related law', '9711604523', 'Manila : Central Book Supply, 2001', '2001', 'viii, 212 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(62, 22, 'Labor law reviewer : with multiple choice questions & answer key', '9789710115037', 'Quezon City : Central Book Supply, 2012', '2012', 'xv, 520 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(63, 21, 'Omnibus investments code of 1987 : EO no. 226, as amended with related laws and issuance', '9711604981', 'Manila : Central Book Supply, 2002', '2002', 'v, 287 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(64, 21, 'Health laws of the Philippines', '9719329416', 'Manila : Philippine College of Medical Researchers Foundation, 2006', '2006', '732 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(65, 21, 'The revised penal code : (Act No. 3815, as amended up to Republic Act No. 7659)', '9716910630', 'Quezon City : Central Professional Books, 1997', '1997', '3 volumes', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(66, 21, 'Muslim law on personal status in the Philippines', '9716911394', 'Quezon City : Central Professional Books, [1998]', '1998', 'xix, 376 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(67, 21, 'Banking laws of the Philippines : complete laws on banking and finance', '9711604442', 'Manila : Central Book Supply, 2001', '2001', 'ix, 386 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(68, 22, 'Aspects of jurisdiction : based on lectures & notes of Dean Honorato Y. Aquino', '9789716917352', 'Quezon City : Central Book Supply, 2007', '2007', 'xiii, 340 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(69, 22, 'Pre-week notes in remedial law', '9789710110131', 'Quezon City : Central Book Supply, 2009', '2009', 'xix, 139 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(70, 22, 'Basic civil procedure', '9789710110124', 'Quezon City : Central Book Supply, 2009', '2009', 'xxv, 349 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(71, 22, 'Handbook on civil procedure and pleadings', '9789712343612', 'Manila : Rex Book Store, [2005]', '2005', 'xxxv, 515 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(72, 21, 'Quick index of Supreme Court cases in remedial law : (January 1997-June 2001)', '9712335666', 'Manila : Rex Book Store, [2002]', '2002', 'viii, 249 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(73, 21, 'Disney children\'s encyclopedia', '717289540', 'Hongkong : Grolier International, 2009', '2009', '24 volumes: color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(74, 21, 'The new book of knowledge', '9780717205424', 'Danbury, CO Scholastic, [2008]', '2008', '22 volumes : color illustrations, color maps', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(75, 21, 'The New international Webster\'s comprehensive dictionary of the English language', '9781600813788', '[Naples, FA] : Typhoon Media, [2010]', '2010', 'xxii, 1674 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(76, 21, 'Rourke\'s world of science encyclopedia', '9781600446474 (v. 1)', 'Florida : Rourke Publishing, [2011]', '2011', '10 volumes : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(77, 8, 'The new book of popular science', '717212254', '[Connecticut] : Grolier, 2006', '2006', '6 volumes : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(78, 18, 'Reader\'s Digest word power dictionary : improve your English as you build your vocabulary', '9622582362', 'Hongkong : Reader\'s Digest Association Far East, [1998]', '1998', '1088 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(79, 4, 'World Book myths & legends series', '0716626136 (set)', 'Chicago : World Book, [2002]', '2002', '8 volumes : color illustrations, color maps', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(80, 8, 'Explore the universe', '9780716695448', 'Chicago, IL : World Book, [2010]', '2010', '10 volumes : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(81, 9, 'Math matters', '1864180315', 'Monterey, Australia : Regency Publishing, [2003]', '2003', '13 volumes : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(82, 10, 'Inventions and discoveries', '9780716603801', 'Chicago, IL : World book, [2009]', '2009', '12 volumes : color illustrations, color maps', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(83, 24, 'Eight secrets of health', '9715810802', 'Bangkok : Thailand Publishing House, [2004]', '2004', '215 pages : illustrations (some color)', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(84, 17, 'Your future, your choice : prelude to the Choosing the course that is right for you', '9789710439966', 'Quezon City : SmartBooks Publishing, [2011]', '2011', 'viii, 62 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(85, 13, 'Dare to be your best', '9789710439980', 'Quezon City : SmartBooks Publishing, [2011]', '2011', 'viii, 88 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(86, 17, 'How to be a smart student', '9789719565802', 'Makati City : PowerLiving Publishing House, [2013]', '2013', '77 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(87, 17, 'Choosing the course that is right for you : helpful hints', '9789710439997', 'Quezon City : SmartBooks Publishing, [2011]', '2011', 'vii, 56 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(88, 2, 'Philippine speculative fiction III', '9789719343028', 'Pasig City : Kestrel IMC, [2007]', '2007', 'xi, 197 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(89, 24, 'Modern medical guide', '9715811671', 'Boise, ID : Pacific Press Publishing, [2002]', '2002', '694 pages : illustrations (some color)', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(90, 24, 'Family medical guide to health & fitness', '816309264', 'Oshawa : Pacific Press Publications, [2002]', '2002', '3 volumes : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(91, 12, 'Logic : the philosophical discipline of correct thinking', '9715843522', 'Quezon City : C & E Publishing, 2003', '2003', 'xviii, 202 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(92, 12, 'Introduction to logic : a modular approach', '9789715847247', 'Quezon City : C & E Publishing, [2008]', '2008', 'viii, 124 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(93, 2, 'Women\'s common destiny : maternal representations in the serialized Cebuana fiction of Hilda Montaire and Austregelina Espina-Moore', '9789715426114', 'Quezon City : University of the Philippines Press, [2009]', '2009', 'xx, 198 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(94, 2, 'Pag-aklas, pagbaklas, pagbagtas : politikal na kritisismong pampanitikan', '9789715426046', 'Quezon City : University of the Philippines Press, [2009]', '2009', 'xiv, 296 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(95, 2, 'Balisa : trilohiya ng mga dulang may tatlong yugto : (satirika, ligalig, baligho)', '9789715426022', 'Quezon City : University of the Philippines Press, [2009]', '2009', 'vii, 206 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(96, 23, 'Sacrificial bodies : the Oblation stand and the political aesthetics of masculine representations in the Philippine visual cultures', '9789715426664', 'Quezon City : University of the Philippines Press, [2012]', '2012', 'xii, 380 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(97, 20, 'Ka Amado', '9789715426855', 'Quezon City : University of the Philippines Press, [2012]', '2012', 'xxxviii, 386 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(98, 22, 'Legal method essentials', '9789711504274', 'Quezon City : University of the Philippines, College of Law, [2012]', '2012', 'ix, 287 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(99, 2, 'XXth century : 2 plays', '9789715426183', 'Quezon City : University of the Philippines Press, [2009]', '2009', 'x, 172 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(100, 23, 'Looking for the Philippines : travel essays', '9789715426053', 'Quezon City : University of the Philippines Press, [2009]', '2009', 'xiii, 257 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(101, 15, 'Unplugging the constitution', '9789715426206', 'University of the Philippines Press, [2009]', '2009', '308 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(102, 6, 'Treading through : 45 years of Philippine dance', '9789715425094', 'Quezon City : University of the Philippine Press [2006]', '2006', 'xxv, 530 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(103, 7, 'Historical atlas of the republic', '9789719555162', 'Manila : Presidential Communications, [2016]', '2016', '121 pages : color maps', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(104, 13, 'Developing a healthy mind : a practical guide for any situation', '9788472081680', 'Madrid, Spain : Editorial Safeliz, [2007]', '2007', '331 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(105, 8, 'Understanding fiber optics', '131174290', 'Upper Saddle River, NJ : Pearson/Prentice Hall, [2006]', '2006', 'ix, 790 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(106, 15, 'The bill of rights', '9781612281896', 'Hockessin, DE : Mitchell Lane, [2012]', '2012', '47 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(107, 15, 'The executive branch', '9781612281858', 'Hockessin, DE : Mitchell Lane, [2012]', '2012', '47 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(108, 15, 'The judicial branch', '9781612281865', 'Hockessin, DE : Mitchell Lane, [2012]', '2012', '47 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(109, 15, 'The legislative branch', '9781612281841', 'Hockessin, DE : Mitchell Lane, [2012]', '2012', '47 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(110, 15, 'The power of the states', '9781612281872', 'Hockessin, DE : Mitchell Lane, [2012]', '2012', '47 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(111, 15, 'The story of the constitution', '9781612281889', 'Hockessin, DE : Mitchell Lane, [2012]', '2012', '47 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(112, 8, 'Piping systems & pipeline : ASME code simplified', '71453021', 'New York : McGraw-Hill, [2005]', '2005', 'xii, 268 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(113, 8, 'Enjoy it! : foods for healing and prevention', '8472081303', 'Madrid, Spain : Editorial Safeliz, [1999]', '1999', '188 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(114, 6, 'Women\'s role in Philippine history : selected essays', '9718720006', 'Quezon City : University Center for Women\'s Studies, [1996]', '1996', 'xi, 224 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(115, 6, 'The Seven Deadly Skills of Management', '9814040444', 'London : International Thomson Business Press, [1999]', '1999', '159 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(116, 6, 'The seven deadly skills of communicating', '9814040444', 'London : International Thomson Business Press, [1999]', '1999', '159 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(117, 10, 'Time-saver standards for architectural design', '71432051', 'New York : McGraw-Hill, [2005]', '2005', '1 volume (various pagings)', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(118, 7, 'Environment and natural resources atlas of the Philippines', '9719188936', '[Quezon City] : Environment Center of the Philippines Foundation [1998]', '1998', '395 pages : color illustrations, maps', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(119, 10, 'Construction superintendent\'s operations manual', '9780071502412', 'New York : McGraw-Hill, [2008]', '2008', 'xxi, 447 pages : illustrations, forms', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(120, 17, 'Practical experience : an architecture student\'s guide to internship and the year out', '750662069', 'Oxford, UK : Architectural Press. [2005]', '2005', 'xviii, 221 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(121, 8, 'Nutrition in the Philippines : the past for its template, red for its color', '9715424228', 'Quezon City : University of the Philippines Press, [2004]', '2004', 'xviii, 179 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(122, 14, 'Rape, love and sexuality : the construction of women in discourse', '9715423418', 'Quezon City : University of the Philippines Press, [2002]', '2002', 'xx, 126 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(123, 7, 'Metro Manila : in search of a sustainable future : impact analysis of Metropolitan Policies for Development and Environmental Conservation', '9715423582', '[Quezon City] : Japan Society for the Promotion of Science (JSPS) Manila Project, [2002]', '2002', 'xii, 388 pages : illustrations, maps', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(124, 17, 'Methods of teaching', '9716856989', 'Quezon City : Lorimar Publishing, [2009]', '2009', 'ix, 173 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(125, 6, 'Philippine theatre : history and anthology', '9715421628', 'Quezon City : University of the Philippines Press, [1999]', '1999', '2 volumes : illustrations (some color)', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(126, 12, 'The human person : not real, but existing', '9789715845410', 'Quezon City : C & E Publishing, [2007]', '2007', 'ix, 414 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(127, 2, 'Keeping the legacy : reflections on Filipino values', '9715811450', 'Manila : Philippine Publishing House, [2004]', '2004', '143 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(128, 18, 'Language research : principles and application', '9716857276', 'Quezon City : Lorimar Publications, [2011]', '2011', 'viii, 141 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(129, 10, 'Transforming technologies : altered selves : mobile phones and internet use in the Philippines', '9715555241', 'Manila : De La Salle University Press, [2006]', '2006', 'ix, 158 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(130, 12, 'The philosophical landscape : a panoramic perspective on philosophy', '9789715847261', 'Quezon City : C & E Publishing, [2008]', '2008', 'viii, 621 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(131, 18, 'Philippine journalism handbook', '9710834371', 'Mandaluyong City : National Book Store, [1989]', '1989', 'xxiv, 634 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(132, 18, 'The reporters\' rules of engagement', '9789710723850', 'Quezon City : Vibal Publishing House, [2006]', '2006', 'xii, 108 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(133, 21, 'Librarians\' licensure examination reviewer', '9789715846769', 'Quezon City : C & E Publishing, [2008]', '2008', 'viii, 280 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(134, 14, 'Reflections on sociology and Philippine society', '9715423272', 'Quezon City : University of the Philippines Press, [2001]', '2001', 'xi, 256 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(135, 14, 'Mass communication and Philippine society', '9715423760', 'Quezon City : University of the Philippines Press, [2003]', '2003', 'xii, 195 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(136, 13, 'From colonial to liberation psychology : the Philippine experience', '9789715425889', 'Quezon City : University of the Philippines Press, [1992]', '1992', 'xxi, 208 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(137, 12, 'Sariling wika at pilosopiyang Filipino', '9789715847186', 'Quezon City : C & E Publishing, [2008]', '2008', 'xii, 327 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(138, 21, 'The New Philippine almanac', '9710328220', 'Manila : Encleare Foundation, [2008]', '2008', 'ix, 481 + [124] pages : illustrations, maps', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(139, 21, 'Bibliography of Filipino novels : 1901-2000', '9789715426336', 'Quezon City : The University of the Philippines Press, [2010]', '2010', '164 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(140, 1, 'Anting-anting : o kung bakit nagtatago sa loob ng bato si Bathala', '9715420699', 'Quezon City : University of the Philippines Press, [2000]', '2000', 'xviii, 274 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(141, 8, 'RIMSTS : (really important matters for students to study) : an instructional aid for science,...', '9789715846530', 'Quezon City : C & E Publishing, [2008]', '2008', 'viii, 247 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(142, 13, 'Gender-sensitive and feminist methodologies : a handbook for health and social researchers', '9789715423342', 'Quezon City : University of the Philippines Press, [2002]', '2002', 'xix, 400 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(143, 14, 'The Social construction and usage of communication technologies : Asian and European experiences', '9789715425373', 'Quezon City : University of the Philippines Press, [2007]', '2007', 'xxxiv, 228 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(144, 14, 'More Pinay than we admit : the social construction of the Filipina', '9789710538126', 'Quezon City : Vibal Foundation, [2010]', '2010', 'xv, 360 pages : illustrations (some color)', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(145, 11, 'My Bible friends', '9715810578', 'Manila : Philippine Publishing House, [2002]', '2002', '10 volumes : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(146, 11, 'I love you', '9715810381', 'Manila : Philippines Publishing, [2000]', '2000', 'v, 243 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(147, 15, 'Human rights centered development : theory and practice', '9715424252', 'Quezon City : University of the Philippines Press, [2004]', '2004', 'xi, 286 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(148, 15, 'The modern principalia : the historical evolution of the Philippine ruling oligarchy', '9789715424967', 'Quezon City : University of the Philippines Press, [2005]', '2005', 'xx, 350 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(149, 14, 'The Filipino family', '9715423019', 'Quezon City : University of the Philippines Press, [2001]', '2001', 'xv, 307 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(150, 15, 'Supreme Court reports : annotated', '9711600048', 'Quezon City : Central Book Supply, [1967-]', '1967', '- volumes', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(151, 2, 'Images of state power : essays on Philippine politics from the margins', '971542211X', 'Quezon City : University of the Philippines Press, [1998]', '1998', 'xv, 191 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(152, 6, 'Remembered songs and other stories', '9715423523', 'Quezon City : University of the Philippines Press, 2002', '2002', 'xiii, 132 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(153, 15, 'The Moro Islamic challenge : constitutional rethinking for the Mindanao peace process', '9715423027', 'Quezon City : University of the Philippines Press, [2001]', '2001', 'xix, 244 pages : maps', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(154, 6, 'Mula noon hanggang Gabriela : ang kababaihan sa kasaysayan ng Pilipinas hanggang mga 1980', '9715554768', 'Manila : De La Salle University Press, [2003]', '2003', '148 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(155, 5, 'Sexuality and the Filipina', '9789715425537', 'Quezon City : University of the Philippines Press, [2007]', '2007', 'viii, 248 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(156, 3, 'Getting real : an introduction to the practice of poetry', '9715424244', 'Quezon City : University of the Philippines Press, [2004]', '2004', 'ix, 318 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(157, 2, 'The Likhaan book of Philippine criticism, 1992-1997', '971542239x', 'Quezon City : University of the Philippines Press, [2000]', '2000', 'xxi, 496 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(158, 6, 'Toward a people\'s literature : essays in the dialectics of praxis and contradiction in Philippine writing', '9715424791', 'Quezon City : University of the Philippines Press, [1984]', '1984', 'xv, 191 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(159, 17, 'Recycled tires', '9781599531977', 'Chicago, IL : Norwood House Press, [2009]', '2009', '48 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(160, 17, 'Hybrid cars', '9781599531939', 'Chicago, IL : Norwood House Press, [2009]', '2009', '48 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(161, 17, 'Home windmills', '9781599531922', 'Chicago, IL : Norwood House Press, [2009]', '2009', '48 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(162, 8, 'Water from air : water-harvesting machines', '9781599531960', 'Chicago, IL : Norwood House Press, [2009]', '2009', '48 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(163, 2, 'Sarilaysay : danas at dalumat ng lalaking manunulat sa Filipino', '9715424201', 'Quezon City : University of the Philippines Press, [2004]', '2004', 'vii, 418 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(164, 19, 'Museum of absences', '9715424155', 'Quezon City : University of the Philippines Press, 2004', '2004', '72 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(165, 2, 'The Likhaan book of poetry and fiction 1998', '9715422772', 'Quezon City : University of the Philippines Press, 2000', '2000', 'x, 320 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(166, 8, 'Blizzards', '9781600141836', 'Minneapolis, MN : Bellwether Media, 2009', '2009', '24 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(167, 8, 'Hurricanes', '9781600141850', 'Minneapolis, MN : Bellwether Media, 2009', '2009', '24 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(168, 8, 'Droughts', '9781600141843', 'Minneapolis, MN : Bellwether Media, 2009', '2009', '24 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(169, 8, 'Ice storms', '9781600141867', 'Minneapolis, MN : Bellwether Media, 2009', '2009', '24 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(170, 8, 'Tsunamis', '9781600141881', 'Minneapolis, MN : Bellwether Media, 2009', '2009', '24 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(171, 8, 'Tornadoes', '9781600141874', 'Minneapolis, MN : Bellwether Media, 2009', '2009', '24 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(172, 2, 'Filipino 1 : Komunikasyon sa akademikong Filipino', '9716856431', 'Quezon City : Lorimar Publishing, [2005]', '2005', 'i, 137 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(173, 17, 'Language and literature assessment : a comprehensive guide', '9716857221', 'Quezon City : Lorimar Publishing, [2010]', '2010', 'vii, 113 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(174, 4, 'How do you know it\'s fall?', '9781617723964', 'New York : Bearport Publishing, [2012]', '2012', '24 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(175, 4, 'How do you know it\'s winter?', '9781617723971', 'New York : Bearport Publishing, [2012]', '2012', '24 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(176, 4, 'How do you know it\'s summer?', '9781617723995', 'New York : Bearport Publishing, [2012]', '2012', '24 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(177, 4, 'How do you know it\'s spring?', '9781617723988', 'New York : Bearport Publishing, [2012]', '2012', '24 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(178, 21, 'Teacher power', '9716856547', 'Quezon City : Lorimar Publishing, [2005]', '2005', '192 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(179, 8, 'Fundamentals of biology 1', '9716857337', 'Quezon City : Lorimar Publishing, [2011]', '2011', '349 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(180, 14, 'Social dimensions of education', '9716856996', 'Quezon City : Lorimar Publishing, [2009]', '2009', 'x, 181 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(181, 19, 'A study of Philippine games', '9715422950', 'Quezon City : University of the Philippines Press, [2001]', '2001', 'xlix, 592 pages : illustrations, maps', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(182, 23, 'Cases on arts and culture management in the Philippine setting', '971542340x', 'Quezon City : University of the Philippines Press, [2003]', '2003', 'xi, 175 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(183, 6, 'Home body memory : Filipina artists in the visual arts, 19th century to the present', '9715423469', 'Quezon City : University of the Philippines Press, 2002', '2002', 'xii, 312 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(184, 6, 'Homebound : women visual artists in nineteenth century Philippines', '9715424171', 'Quezon City : University of the Philippines Press, [2004]', '2004', 'xix, 158 pages : illustrations (chiefly color)', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(185, 17, 'Cooking smart : healthy recipes with nutritional information', '9715811426', 'Caloocan City : Philippine Publishing House, [2005]', '2005', '238 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(186, 23, 'Fragrant ornamental plants in the Philippines', '9715424570', 'Quezon City : University of the Philippines Press, [2005]', '2005', 'xii, 86 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(187, 8, 'Animal colors : what they mean', '9781627243216', 'New York : Bearport Publishing, [2015]', '2015', '24 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(188, 8, 'Holiday colors : our favorite days', '9781627243254', 'New York : Bearport Publishing, [2015]', '2015', '24 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(189, 8, 'Rain forest colors : bright and beautiful', '9781627243261', 'New York : Bearport Publishing, [2015]', '2015', '24 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(190, 8, 'City colors : from taxis to skyscrapers', '9781627243223', 'New York : Bearport Publishing, [2015]', '2015', '24 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(191, 8, 'The seasons\' colors : how they change', '9781627243278', 'New York : Bearport Publishing, [2015]', '2015', '24 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(192, 8, 'Food colors : from blueberries to beets', '9781627243247', 'New York : Bearport Publishing, [2015]', '2015', '24 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(193, 8, 'Farm colors : from purple plums to pink pigs', '9781627243230', 'New York : Bearport Publishing, [2015]', '2015', '24 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(194, 16, 'Cases on strategic management in the Philippine setting', '9715423434', 'Quezon City : University of the Philippines Press, [2003]', '2003', 'x, 340 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(195, 2, 'Sweet summer and other stories', '9715424465', 'Quezon City : University of the Philippines Press, [2004]', '2004', 'xi, 179 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(196, 2, 'Letting go and other stories', '9715421520', 'Quezon City : University of the Philippines Press, [1997]', '1997', 'xii, 132 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(197, 3, 'In the name of the mother : 100 years of Philippine feminist poetry, 1889-1989', '9715423450', 'Quezon City : University of the Philippines Press, 2002', '2002', 'xiii, 385 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(198, 19, 'Almanac for a revolution : English drama', '9715422721', 'Quezon City : University of the Philippines Press, [2000]', '2000', 'x, 111 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(199, 23, 'Mga halaman - kahangahangang pampagaling : gabay sa mabisang paggamit ng mga halamang gamot', '9711019086', 'Manila : Philippine Publishing House, [1989]', '1989', '157 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(200, 17, 'Educational technology 1', '9716857467', 'Quezon City : Lorimar Publishing, [2012]', '2002', 'xii, 196 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(201, 9, 'Fundamentals of statistics', '9716856539', 'Quezon City : Lorimar Publishing', '2005', 'v, 218 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(202, 2, 'The Likhaan book of Philippine drama, 1991-1996', '9715422632', 'Quezon City : University of the Philippines Press', '2000', 'xviii, 447 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(203, 9, 'Fundamentals of mathematics 1', '9716857207', 'Quezon City : Lorimar Publishing', '2010', 'iv, 248 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(204, 8, 'A worktext in natural science : biological science', '9716856520', 'Quezon City : Lorimar Publishing', '2005', '136 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(205, 20, 'Lolo Jose : an intimate and illustrated portrait of Jose Rizal', '9789719398530', 'Quezon City : Vibal Publishing House', '2008', 'xiii, 240 pages : illustrations + 1 CD-ROM', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(206, 17, 'Curriculum development', '9716856873', 'Quezon City : Lorimar Publishing', '2008', 'vii, 222 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(207, 17, 'The teaching profession', '9716857450', 'Quezon City : Lorimar Publishing', '2012', 'viii, 274 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(208, 17, 'My practice teaching handbook and portfolio (NCBTS - based)', '9716857177', 'Quezon City : Lorimar Publishing', '2010', 'viii, 159 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(209, 2, '81 years of Premio Zobel : a legacy of Philippine literature in Spanish', '9789718551547', 'Makati City : Georgina Padilla y Zobel, Filipinas Heritage Library', '2006', 'xx, 356 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(210, 6, 'The origins of Metropolitan Manila : a social and political analysis', '9715421857', 'Quezon City : University of the Philippines Press', '1999', 'xx, 295 pages : maps', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(211, 20, 'Si Jose Rizal nang bata pa', '9710719068', 'Quezon City : SD Publications', '2001', 'v, 44 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(212, 20, 'Si Jose Rizal bilang mag-aaral', '9710719262', 'Quezon City : SD Publications', '2001', 'v, 44 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(213, 17, 'Principles and strategies of teaching', '9716856407', 'Quezon City : Lorimar Publishing', '2003', '126 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(214, 17, 'Principles of teaching 1', '9716857498', 'Quezon City : Lorimar Publishing', '2013', 'xiii, 209 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(215, 17, 'Principles of teaching 2', '9716856750', 'Quezon City : Lorimar Publishing', '2006', 'ix, 255 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(216, 16, 'An economic history of the Philippines', '971542094X', 'Quezon City : University of the Philippines Press', '1997', 'xi, 312 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(217, 6, 'The tragedy of the revolution', '9715424716', 'Quezon City : University of the Philippines Press', '2005', 'xii, 96 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(218, 2, 'Likhaan : the journal of contemporary Philippine literature', '19088795', 'Quezon City : U.P. Institute of Creative Writing', '2008', '2 volumes : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41');
INSERT INTO `books` (`book_id`, `category_id`, `title`, `isbn`, `publisher`, `publication_year`, `synopsis`, `cover_image`, `total_copies`, `available_copies`, `status`, `created_at`, `updated_at`) VALUES
(219, 4, 'Bata man, may karapatan din', '9710719254', 'Quezon City : SD Publications', '2001', 'iv, 43 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(220, 16, 'Introduction to statistics and econometrics', '9715423558', 'Quezon City : University of the Philippines Press', '2002', 'x, 414 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(221, 16, 'Introductory mathematical economics', '9715422640', 'Quezon City : University of the Philippines Press', '2001', 'xiv, 391 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(222, 17, 'Classroom management : preparing special education teachers', '9716857238', 'Quezon City : Lorimar Publishing', '2010', 'ix, 178 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(223, 16, 'Form and functions : a guide to technical writing in economics', '9715424449', 'Quezon City : University of the Philippines Press', '2004', 'vii, 106 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(224, 17, 'Education for peace : a sourcebook in peace education', '9716856965', 'Quezon City : Lorimar Publishing', '2008', '60 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(225, 14, 'Globalization and becoming-nation : subjectivity, nationhood, and narrative in the period of global capitalism', '9789715425612', 'Quezon City : University of the Philippines Press', '2009', '141 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(226, 19, 'The art of Duddley Diaz', '9789710538096', 'Quezon City : Vibal Foundation', '2010', 'xix, 94 pages : colored illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(227, 18, 'Filipino 2 : pagbasa at pagsulat tungo sa pananaliksik', '971685644x', 'Quezon City : Lorimar Publishing', '2005', 'i, 186 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(228, 14, 'Tunggal hulah-duwa sarah : Adat and Sharee\'ah laws in the life of the Tausug', '9789710723980', 'Quezon City : Vibal Publishing House', '2006', 'xiii, 228 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(229, 16, 'English for business : a guide to effective business communication', '971685658x', 'Quezon City : Lorimar Publishing', '2005', '207 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(230, 6, 'Kalusugang pampubliko sa kolonyal na Maynila (1898 - 1918) : heograpiya, medisina, kasaysayan', '9789715426121', 'Quezon City : The University of the Philippines Press', '2009', 'xiii, 183 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(231, 9, 'Contemporary mathematics', '9716857320', 'Quezon City : Lorimar Publishing', '2011', 'viii, 406 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(232, 16, 'The path to the success of cooperatives', '9789715425278', 'Quezon City : University of the Philippines Press', '2006', 'xii, 302 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(233, 15, 'Power in the village : agrarian reform, rural politics, institutional change and globalization', '971542306X', 'Quezon City : Project Development Institute', '2001', 'feelings, xiii, 437 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(234, 18, 'English 2 : effective writing across disciplines : basic research and enhancement of academic writing skills', '9716856318', 'Quezon City : Lorimar Publishing', '2003', '160 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(235, 20, 'Jose Rizal : the man and the hero (an anthology of legacies and controversies)', '9715845150', 'Quezon City : C & E Publishing', '2006', 'xv, 357 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(236, 24, 'Your food and you : a guide to better nutrition', '9715811345', 'Manila : Philippine Publishing House', '1977', '268 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(237, 24, 'Botanical beauty book : compendium of cosmetic uses', '9715844162', 'Quezon City : C & E Publishing', '2005', 'ix, 433 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(238, 17, 'Elements of teaching', '9716857429', 'Quezon City : Lorimar Publishing', '2012', 'xii, 183 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(239, 17, 'Teaching and the teacher', '9716857436', 'Quezon City : Lorimar Publishing', '2012', '138 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(240, 17, 'Advanced methods in educational assessment and evaluation : assessment of learning 2', '9716856842', 'Quezon City : Lorimar Publications', '2007', 'vi, 102 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(241, 17, 'Research-based teaching and learning', '9716857382', 'Quezon City : Lorimar Publishing', '2011', 'viii, 94 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(242, 20, 'Journey of a retired Supreme Court justice', '9789715425940', 'Quezon City : University of the Philippines Press', '2008', 'xii, 328 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(243, 20, 'Davide : an unauthorized biography', '9715844774', 'Quezon City : Antonio R. Tupaz and C & E Publishing', '2006', 'xix, 421 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(244, 6, 'Siglo : a hundred years of the PGH in the service of the Filipino people', '9789715426220', 'Quezon City : University of the Philippines Press', '2009', 'xiv, 496 pages : color illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(245, 16, 'Income taxation made available', '9789715848688', 'Quezon City : C & E Publishing', '2009', 'viii, 583 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 09:20:22'),
(246, 6, 'Echoes from Malolos : in search of meaning for others', '9710722751', 'Quezon City : Vibal Publishing House', '2005', 'xi, 212 pages : illustrations', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(247, 7, 'Atlas of the world', '9780716626572', 'Chicago, IL : World Book', '2010', '429 pages : color illustrations, color maps', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(248, 21, 'Childcraft : the how and why library', '9780716622512', 'Chicago, Illinois : World Book', '2011', '15 volumes : illustrations, child encyclopedia', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(249, 7, 'The World Book encyclopedia of people and places', '716637553', 'Chicago : World Book', '2005', '341 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41'),
(250, 12, 'A Journey Through Time', '9789714567890', 'Manila : Heritage Books', '2018', 'xv, 285 pages', NULL, 1, 1, 'Available', '2026-12-15 07:18:41', '2026-12-15 07:18:41');

-- --------------------------------------------------------

--
-- Table structure for table `borrowing_records`
--

CREATE TABLE `borrowing_records` (
  `borrow_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL COMMENT 'References log_book.log_book_id',
  `copy_id` int(10) UNSIGNED NOT NULL COMMENT 'References books.book_id (or book_copies.copy_id)',
  `librarian_id` int(10) UNSIGNED DEFAULT NULL COMMENT 'References librarian.librarian_id',
  `borrow_date` date NOT NULL,
  `return_date` date DEFAULT NULL,
  `borrow_status` varchar(32) NOT NULL DEFAULT 'Borrowed'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `borrowing_records`
--

INSERT INTO `borrowing_records` (`borrow_id`, `user_id`, `copy_id`, `librarian_id`, `borrow_date`, `return_date`, `borrow_status`) VALUES
(3, 7, 245, 4, '2026-12-15', '2026-12-15', 'Returned'),
(4, 7, 2, 4, '2026-12-15', NULL, 'Borrowed'),
(5, 6, 1, 4, '2026-12-15', NULL, 'Borrowed');

-- --------------------------------------------------------

--
-- Table structure for table `librarian`
--

CREATE TABLE `librarian` (
  `librarian_id` int(10) UNSIGNED NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `bday` date NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `date_hired` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `librarian`
--

INSERT INTO `librarian` (`librarian_id`, `full_name`, `bday`, `email`, `password_hash`, `is_active`, `date_hired`) VALUES
(4, 'Harold Gorospe', '2004-12-03', 'haroldgorospe100@gmail.com', '$2y$10$LO6MkvKdAm6Xr9iXGyET6el.ziyQE9qMFrkjI0xc0xrIOTByGahdG', 1, '2020-01-09');

-- --------------------------------------------------------

--
-- Table structure for table `log_book`
--

CREATE TABLE `log_book` (
  `log_book_id` int(10) UNSIGNED NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `age` tinyint(3) UNSIGNED NOT NULL,
  `contact_number` varchar(15) NOT NULL,
  `email` varchar(150) NOT NULL,
  `date` date NOT NULL,
  `time_in` varchar(20) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `log_book`
--

INSERT INTO `log_book` (`log_book_id`, `first_name`, `last_name`, `age`, `contact_number`, `email`, `date`, `time_in`, `created_at`) VALUES
(6, 'Raphael', 'Petancio', 22, '09231341324', 'RaphaelPetancio@gmail.com', '2026-12-15', '05:17 PM', '2026-12-15 09:17:02'),
(7, 'Eunice', 'Lim', 20, '09232131241', 'EuniceLim@gmail.com', '2026-12-15', '05:18 PM', '2026-12-15 09:18:51');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`book_id`),
  ADD KEY `idx_category_id` (`category_id`),
  ADD KEY `idx_isbn` (`isbn`),
  ADD KEY `idx_title` (`title`(191)),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `borrowing_records`
--
ALTER TABLE `borrowing_records`
  ADD PRIMARY KEY (`borrow_id`),
  ADD KEY `idx_br_user` (`user_id`),
  ADD KEY `idx_br_copy` (`copy_id`),
  ADD KEY `idx_br_librarian` (`librarian_id`),
  ADD KEY `idx_br_status` (`borrow_status`);

--
-- Indexes for table `librarian`
--
ALTER TABLE `librarian`
  ADD PRIMARY KEY (`librarian_id`),
  ADD UNIQUE KEY `uq_librarian_email` (`email`);

--
-- Indexes for table `log_book`
--
ALTER TABLE `log_book`
  ADD PRIMARY KEY (`log_book_id`),
  ADD KEY `idx_log_book_date` (`date`),
  ADD KEY `idx_log_book_email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `book_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=254;

--
-- AUTO_INCREMENT for table `borrowing_records`
--
ALTER TABLE `borrowing_records`
  MODIFY `borrow_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `librarian`
--
ALTER TABLE `librarian`
  MODIFY `librarian_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `log_book`
--
ALTER TABLE `log_book`
  MODIFY `log_book_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `borrowing_records`
--
ALTER TABLE `borrowing_records`
  ADD CONSTRAINT `fk_br_books` FOREIGN KEY (`copy_id`) REFERENCES `books` (`book_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_br_librarian` FOREIGN KEY (`librarian_id`) REFERENCES `librarian` (`librarian_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_br_log_book` FOREIGN KEY (`user_id`) REFERENCES `log_book` (`log_book_id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
