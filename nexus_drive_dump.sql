-- MariaDB dump 10.19-11.3.2-MariaDB, for Win64 (AMD64)
--
-- Host: 127.0.0.1    Database: nexsus_drive
-- ------------------------------------------------------
-- Server version	11.3.2-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `administrateur`
--

DROP TABLE IF EXISTS `administrateur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `administrateur` (
  `ID_A` int(11) NOT NULL AUTO_INCREMENT,
  `ID_utilisatuer` int(11) NOT NULL,
  PRIMARY KEY (`ID_A`),
  KEY `ID_Utilisateur_idx` (`ID_utilisatuer`),
  CONSTRAINT `ID_Utilisateur` FOREIGN KEY (`ID_utilisatuer`) REFERENCES `utilisateur` (`ID_U`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `administrateur`
--

LOCK TABLES `administrateur` WRITE;
/*!40000 ALTER TABLE `administrateur` DISABLE KEYS */;
/*!40000 ALTER TABLE `administrateur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carte_crédit`
--

DROP TABLE IF EXISTS `carte_crédit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `carte_crédit` (
  `ID_Card` int(11) NOT NULL AUTO_INCREMENT,
  `Card_Number` int(11) NOT NULL,
  `Code_Sec` int(11) NOT NULL,
  `Holder` varchar(45) NOT NULL,
  `sold` double NOT NULL,
  PRIMARY KEY (`ID_Card`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carte_crédit`
--

LOCK TABLES `carte_crédit` WRITE;
/*!40000 ALTER TABLE `carte_crédit` DISABLE KEYS */;
INSERT INTO `carte_crédit` VALUES
(1,1234,1234,'AZ',9999999612390.55),
(2,23,23,'AE',100),
(3,55077,33,'Ouassim',5411),
(4,549,33,'Lilia',48570),
(5,123,123,'hu',0);
/*!40000 ALTER TABLE `carte_crédit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `client`
--

DROP TABLE IF EXISTS `client`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `client` (
  `ID_C` int(11) NOT NULL AUTO_INCREMENT,
  `ID_U` int(11) NOT NULL,
  `ID_Panier` int(11) NOT NULL,
  PRIMARY KEY (`ID_C`),
  KEY `ID_ut_idx` (`ID_U`),
  KEY `ID_clientPanier_idx` (`ID_Panier`),
  CONSTRAINT `ID_UTT` FOREIGN KEY (`ID_U`) REFERENCES `utilisateur` (`ID_U`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `ID_clientPanier` FOREIGN KEY (`ID_Panier`) REFERENCES `panier` (`ID_panier`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `client`
--

LOCK TABLES `client` WRITE;
/*!40000 ALTER TABLE `client` DISABLE KEYS */;
/*!40000 ALTER TABLE `client` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `command`
--

DROP TABLE IF EXISTS `command`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `command` (
  `ID_Commande` int(11) NOT NULL AUTO_INCREMENT,
  `ID_Stock` int(11) NOT NULL,
  `ID_Utilis` int(11) NOT NULL,
  `Qte` int(11) NOT NULL,
  `Livriason` tinyint(4) NOT NULL,
  `adress` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`ID_Commande`,`ID_Stock`,`ID_Utilis`),
  KEY `ID_commandStck_idx` (`ID_Stock`),
  KEY `ID_commandclient_idx` (`ID_Utilis`),
  CONSTRAINT `ID_commandStck` FOREIGN KEY (`ID_Stock`) REFERENCES `stock` (`ID_stock`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `ID_commandclient` FOREIGN KEY (`ID_Utilis`) REFERENCES `utilisateur` (`ID_U`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=74 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `command`
--

LOCK TABLES `command` WRITE;
/*!40000 ALTER TABLE `command` DISABLE KEYS */;
INSERT INTO `command` VALUES
(23,48,24,1,1,'rdjawna'),
(31,52,24,1,1,'rdjawna'),
(36,353,33,1,0,''),
(45,343,24,1,1,'woowwowo'),
(46,116,24,1,1,'woowwowo'),
(47,184,24,1,1,'Bouira Bouira'),
(48,395,24,1,1,'Bouira Bouira'),
(49,398,24,1,1,'Bouira Bouira'),
(51,531,24,1,1,'ghhhhhh'),
(52,531,24,1,1,'hfjfbdbd'),
(53,531,24,1,1,'gsjdvdj'),
(54,531,24,1,1,'dodo'),
(55,165,24,1,1,'chft'),
(56,187,24,1,1,'cc'),
(57,187,24,1,1,'cc'),
(58,187,24,1,1,'cc'),
(59,389,24,1,1,'ehhhh duc'),
(60,531,24,1,1,'ehhhh duc'),
(61,239,24,1,1,'ehhhh duc'),
(62,546,24,1,1,'FF'),
(63,244,24,1,1,'wowwww'),
(64,401,24,1,1,'the best '),
(65,344,24,1,1,'the best '),
(66,305,24,1,1,'the best '),
(67,296,54,1,0,'gg'),
(68,440,54,1,0,'gg'),
(69,439,54,1,0,'gg'),
(70,549,54,1,1,''),
(71,549,54,1,1,''),
(72,276,54,1,0,'hh');
/*!40000 ALTER TABLE `command` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `commentaire`
--

DROP TABLE IF EXISTS `commentaire`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `commentaire` (
  `ID_comment` int(11) NOT NULL AUTO_INCREMENT,
  `ID_Utilisateur` int(11) NOT NULL,
  `ID_Stock` int(11) NOT NULL,
  `comment` varchar(45) DEFAULT NULL,
  `stars` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID_comment`,`ID_Utilisateur`,`ID_Stock`),
  KEY `ID_commentStock_idx` (`ID_Stock`),
  KEY `ID_commentUser_idx` (`ID_Utilisateur`),
  CONSTRAINT `ID_commentStock` FOREIGN KEY (`ID_Stock`) REFERENCES `stock` (`ID_stock`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `ID_commentUser` FOREIGN KEY (`ID_Utilisateur`) REFERENCES `utilisateur` (`ID_U`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `commentaire`
--

LOCK TABLES `commentaire` WRITE;
/*!40000 ALTER TABLE `commentaire` DISABLE KEYS */;
INSERT INTO `commentaire` VALUES
(10,24,371,'yooooo',NULL),
(12,24,73,'wow this thing is huge ',NULL),
(13,24,331,'I don\'t like electric cars',NULL),
(14,24,114,'she',NULL),
(15,24,187,'very cheap',NULL),
(16,24,257,'wussup',NULL),
(17,37,397,'wussup this is good',NULL),
(18,33,203,'cc cc\'d sure can keep',NULL),
(19,33,203,'I think that this car is a piece of trash',NULL),
(20,24,334,'ok this works',NULL),
(21,24,19,'wow',NULL),
(22,24,401,'what a nice car',NULL),
(23,47,241,'weeee',NULL),
(24,47,241,'weeee',NULL),
(25,47,241,'weeee',NULL),
(26,47,241,'weeee',NULL),
(27,47,241,'weeee',NULL),
(28,47,241,'weeee',NULL),
(29,47,241,'weeee',NULL),
(30,47,121,'wina wa7da fihoum red pr grey?',NULL),
(31,54,262,'BETS ',NULL),
(32,54,262,'BETS ',NULL),
(33,54,262,'BETS ',NULL),
(34,54,262,'BETS yyh',NULL),
(35,54,262,'BETS yyh',NULL),
(36,54,262,'BETS yyh',NULL),
(37,54,276,'gg',NULL),
(38,54,276,'I can\'t buy it ',NULL);
/*!40000 ALTER TABLE `commentaire` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `coupon`
--

DROP TABLE IF EXISTS `coupon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `coupon` (
  `ID_Coupon` int(11) NOT NULL AUTO_INCREMENT,
  `Code` varchar(5) NOT NULL,
  `Reduction` int(11) NOT NULL,
  `ID_Magasin` int(11) NOT NULL,
  PRIMARY KEY (`ID_Coupon`),
  KEY `ID_magazinC_idx` (`ID_Magasin`),
  CONSTRAINT `ID_magazinC` FOREIGN KEY (`ID_Magasin`) REFERENCES `magazin` (`ID_magazin`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coupon`
--

LOCK TABLES `coupon` WRITE;
/*!40000 ALTER TABLE `coupon` DISABLE KEYS */;
INSERT INTO `coupon` VALUES
(1,'AEZA',50,52),
(3,'AZER',35,22),
(5,'A',100,55),
(7,'NoRed',1,57),
(8,'2024',25,58),
(9,'AEZ',10,59);
/*!40000 ALTER TABLE `coupon` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `magazin`
--

DROP TABLE IF EXISTS `magazin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `magazin` (
  `ID_magazin` int(11) NOT NULL AUTO_INCREMENT,
  `PName` varchar(45) NOT NULL,
  `ID_Mag` int(11) NOT NULL,
  PRIMARY KEY (`ID_magazin`),
  KEY `ID_Mag_idx` (`ID_Mag`),
  CONSTRAINT `ID_Mag` FOREIGN KEY (`ID_Mag`) REFERENCES `magaziner` (`ID_Mag`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=60 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `magazin`
--

LOCK TABLES `magazin` WRITE;
/*!40000 ALTER TABLE `magazin` DISABLE KEYS */;
INSERT INTO `magazin` VALUES
(22,'hhh',2),
(29,'this is it',2),
(31,'ouassim',2),
(37,'free_auto',2),
(39,'parts sell',1),
(41,'diff',2),
(42,'Auto quest',4),
(43,'Velocity',4),
(44,'Prime auto',4),
(45,'Horizon',4),
(46,'DriveTime',4),
(52,'nice',2),
(55,'full',1),
(57,'weee2',10),
(58,'ENAM_BREAK',11),
(59,'magazin',16);
/*!40000 ALTER TABLE `magazin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `magaziner`
--

DROP TABLE IF EXISTS `magaziner`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `magaziner` (
  `ID_Mag` int(11) NOT NULL AUTO_INCREMENT,
  `ID_Utilis` int(11) NOT NULL,
  `active` tinyint(4) NOT NULL DEFAULT 1,
  PRIMARY KEY (`ID_Mag`),
  KEY `ID_UT_idx` (`ID_Utilis`),
  CONSTRAINT `ID_UT` FOREIGN KEY (`ID_Utilis`) REFERENCES `utilisateur` (`ID_U`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `magaziner`
--

LOCK TABLES `magaziner` WRITE;
/*!40000 ALTER TABLE `magaziner` DISABLE KEYS */;
INSERT INTO `magaziner` VALUES
(1,25,1),
(2,29,1),
(4,38,1),
(5,39,1),
(8,43,1),
(9,46,1),
(10,48,1),
(11,49,1),
(12,55,1),
(13,56,1),
(14,57,1),
(15,59,1),
(16,60,1);
/*!40000 ALTER TABLE `magaziner` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `panier`
--

DROP TABLE IF EXISTS `panier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `panier` (
  `ID_panier` int(11) NOT NULL AUTO_INCREMENT,
  `ID_Client` int(11) NOT NULL,
  PRIMARY KEY (`ID_panier`),
  KEY `ID_client_idx` (`ID_Client`),
  CONSTRAINT `ID_clientP` FOREIGN KEY (`ID_Client`) REFERENCES `client` (`ID_C`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `panier`
--

LOCK TABLES `panier` WRITE;
/*!40000 ALTER TABLE `panier` DISABLE KEYS */;
/*!40000 ALTER TABLE `panier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produit`
--

DROP TABLE IF EXISTS `produit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `produit` (
  `ID_P` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(45) NOT NULL,
  `Categorie` varchar(45) NOT NULL,
  `brand` varchar(45) NOT NULL,
  PRIMARY KEY (`ID_P`)
) ENGINE=InnoDB AUTO_INCREMENT=558 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produit`
--

LOCK TABLES `produit` WRITE;
/*!40000 ALTER TABLE `produit` DISABLE KEYS */;
INSERT INTO `produit` VALUES
(3,'Toyta supra 2021','cars','toyota'),
(5,'zrig','cars','toyota'),
(6,'zrig','cars','toyota'),
(7,'zrig','cars','toyota'),
(8,'zrig','cars','toyota'),
(9,'zrig','cars','toyota'),
(10,'zrig','cars','toyota'),
(11,'zrig','cars','toyota'),
(12,'zrigr','cars','toyota'),
(13,'zrigr','cars','toyota'),
(14,'bmw m-5','cars','BMW'),
(15,'sign','cars','toyota'),
(16,'sign','cars','toyota'),
(17,'sign','cars','toyota'),
(18,'sign','cars','toyota'),
(19,'sign','cars','toyota'),
(20,'sign','cars','toyota'),
(21,'sign','cars','toyota'),
(22,'Tesla model 3','cars','Tesla'),
(23,'Tesla model s','cars','Tesla'),
(24,'Lexus LFA','cars','Lexus'),
(25,'Toyota supra 2021','cars','Toyota'),
(26,'Toyota supra mk4','cars','Toyota'),
(27,'Mercedes AMG one','cars','Mercedes'),
(28,'BMW M3 E46','cars','BMW'),
(32,'audi r8','cars','Audi'),
(33,'r8 toy','cars','Audi'),
(34,'audi r8 toy','cars','Audi'),
(35,'just shit ','cars','toyota'),
(36,'ghhhhhh','cars','toyota'),
(37,'ghhhhhh','cars','toyota'),
(38,'just trying','cars','toyota'),
(39,'ehhhh','cars','toyota'),
(40,'oh no','cars','toyota'),
(41,'wings','cars','Lexus'),
(42,'wow','cars','toyota'),
(43,'FL','cars','toyota'),
(44,'FL','cars','toyota'),
(45,'cl','cars','toyota'),
(46,'cl','cars','toyota'),
(47,'du','cars','toyota'),
(48,'sourus','cars','Ford'),
(50,'Nissan GTR','cars','Nissan'),
(51,'Toyota transmission ','parts','toyota'),
(52,'crank shaft audi','parts','Audi'),
(53,'engine valves lexsus','parts','Lexus'),
(54,'valve return springs','parts','Lexus'),
(55,'piston head chevrolet','parts','Chevrolet'),
(57,'Nissan. GTR c hood','parts','Nissan'),
(58,'nsx pro rims','parts','BMW'),
(60,'engine block mustang','parts','Ford'),
(61,'Audi R8','cars','Audi'),
(62,'Audi R8','cars','Audi'),
(63,'Audi R8','cars','Audi'),
(64,'Audi R8','cars','Audi'),
(65,'Audi R8','cars','Audi'),
(66,'Audi R8','cars','Audi'),
(67,'Audi R8','cars','Audi'),
(68,'Audi R8','cars','Audi'),
(69,'Audi R8','cars','Audi'),
(70,'Audi R8','cars','Audi'),
(71,'Audi R8','cars','Audi'),
(72,'Audi R8','cars','Audi'),
(73,'Audi R8','cars','Audi'),
(74,'Audi Liliz','cars','Mazda'),
(75,'Audi R8','cars','Audi'),
(76,'Audi R8','cars','Audi'),
(77,'Audi R8','cars','Audi'),
(78,'Audi R8','cars','Audi'),
(79,'Audi R8','cars','Audi'),
(80,'Audi R8','cars','Audi'),
(121,'Mazda miata','cars','Mazda'),
(122,'Madza Miata','cars','Mazda'),
(123,'Madza Miata','cars','Mazda'),
(124,'Madza Miata','cars','Mazda'),
(125,'Madza Miata','cars','Mazda'),
(126,'Madza Miata','cars','Mazda'),
(127,'Madza Miata','cars','Mazda'),
(128,'Madza Miata','cars','Mazda'),
(129,'Madza Miata','cars','Mazda'),
(130,'Madza Miata','cars','Mazda'),
(131,'Madza rx8','cars','Mazda'),
(132,'Madza rx8','cars','Mazda'),
(133,'Madza rx8','cars','Mazda'),
(134,'Madza rx8','cars','Mazda'),
(135,'Madza rx8','cars','Mazda'),
(136,'Madza rx8','cars','Mazda'),
(137,'Madza rx8','cars','Mazda'),
(138,'Madza rx8','cars','Mazda'),
(139,'Madza rx8','cars','Mazda'),
(140,'Madza rx8','cars','Mazda'),
(141,'Lexsus LFA','cars','Lexus'),
(142,'Lexsus LFA','cars','Lexus'),
(143,'Lexsus LFA','cars','Lexus'),
(144,'Lexsus LFA','cars','Lexus'),
(145,'Lexsus LFA','cars','Lexus'),
(146,'Lexsus LFA','cars','Lexus'),
(157,'BMW m3 E46','cars','BMW'),
(158,'BMW m3 E46','cars','BMW'),
(159,'BMW m3 E46','cars','BMW'),
(160,'BMW m3 E46','cars','BMW'),
(161,'BMW m3 E46','cars','BMW'),
(162,'BMW m3 E46','cars','BMW'),
(163,'BMW m3 E46','cars','BMW'),
(164,'BMW m3 E46','cars','BMW'),
(165,'BMW m3 E46','cars','BMW'),
(166,'BMW m3 E46','cars','BMW'),
(167,'BMW E36','cars','BMW'),
(168,'BMW E36','cars','BMW'),
(169,'BMW E36','cars','BMW'),
(170,'BMW E36','cars','BMW'),
(171,'BMW E36','cars','BMW'),
(172,'BMW E36','cars','BMW'),
(173,'BMW E36','cars','BMW'),
(174,'BMW E36','cars','BMW'),
(175,'BMW E36','cars','BMW'),
(176,'BMW E36','cars','BMW'),
(187,'BMW E30','cars','BMW'),
(188,'BMW E30','cars','BMW'),
(189,'BMW E30','cars','BMW'),
(190,'BMW E30','cars','BMW'),
(191,'BMW E30','cars','BMW'),
(192,'BMW E30','cars','BMW'),
(193,'BMW E30','cars','BMW'),
(194,'BMW E30','cars','BMW'),
(195,'BMW E30','cars','BMW'),
(196,'BMW M2','cars','BMW'),
(197,'BMW M2','cars','BMW'),
(198,'BMW M2','cars','BMW'),
(199,'BMW M2','cars','BMW'),
(200,'BMW M2','cars','BMW'),
(201,'BMW M2','cars','BMW'),
(202,'BMW M2','cars','BMW'),
(203,'BMW M2','cars','BMW'),
(204,'BMW M2','cars','BMW'),
(205,'BMW M2','cars','BMW'),
(206,'BMW i4','cars','BMW'),
(207,'BMW i4','cars','BMW'),
(208,'BMW i4','cars','BMW'),
(209,'BMW i4','cars','BMW'),
(210,'BMW i4','cars','BMW'),
(211,'BMW i4','cars','BMW'),
(212,'BMW i4','cars','BMW'),
(213,'BMW i4','cars','BMW'),
(214,'BMW i4','cars','BMW'),
(215,'BMW i4','cars','BMW'),
(216,'Mercedes SLS AMG','cars','Mercedes'),
(217,'Mercedes SLS AMG','cars','Mercedes'),
(218,'Mercedes SLS AMG','cars','Mercedes'),
(219,'Mercedes SLS AMG','cars','Mercedes'),
(220,'Mercedes SLS AMG','cars','Mercedes'),
(221,'Mercedes SLS AMG','cars','Mercedes'),
(222,'Mercedes SLS AMG','cars','Mercedes'),
(223,'Mercedes SLS AMG','cars','Mercedes'),
(224,'Mercedes SLS AMG','cars','Mercedes'),
(225,'Mercedes SLS AMG','cars','Mercedes'),
(226,'Mercedes AMG GT','cars','Mercedes'),
(227,'Mercedes AMG GT','cars','Mercedes'),
(228,'Mercedes AMG GT','cars','Mercedes'),
(229,'Mercedes AMG GT','cars','Mercedes'),
(230,'Mercedes AMG GT','cars','Mercedes'),
(231,'Mercedes AMG GT','cars','Mercedes'),
(232,'Mercedes AMG GT','cars','Mercedes'),
(233,'Mercedes AMG GT','cars','Mercedes'),
(234,'Mercedes AMG GT','cars','Mercedes'),
(235,'Mercedes AMG GT','cars','Mercedes'),
(236,'Mercedes AMG one','cars','Mercedes'),
(237,'Mercedes AMG one','cars','Mercedes'),
(238,'Mercedes AMG one','cars','Mercedes'),
(239,'Mercedes AMG one','cars','Mercedes'),
(240,'Mercedes AMG one','cars','Mercedes'),
(241,'Mercedes AMG one','cars','Mercedes'),
(242,'Mercedes AMG one','cars','Mercedes'),
(243,'Mercedes AMG one','cars','Mercedes'),
(244,'Mercedes AMG one','cars','Mercedes'),
(245,'Mercedes AMG one','cars','Mercedes'),
(246,'Chevrolet corvette','cars','Chevrolet'),
(247,'Chevrolet corvette','cars','Chevrolet'),
(248,'Chevrolet corvette','cars','Chevrolet'),
(249,'Chevrolet corvette','cars','Chevrolet'),
(250,'Chevrolet corvette','cars','Chevrolet'),
(251,'Chevrolet corvette','cars','Chevrolet'),
(252,'Chevrolet corvette','cars','Chevrolet'),
(253,'Chevrolet corvette','cars','Chevrolet'),
(254,'Chevrolet corvette','cars','Chevrolet'),
(255,'Chevrolet corvette','cars','Chevrolet'),
(256,'chevrolet camaro','cars','Chevrolet'),
(257,'chevrolet camaro','cars','Chevrolet'),
(258,'chevrolet camaro','cars','Chevrolet'),
(259,'chevrolet camaro','cars','Chevrolet'),
(260,'chevrolet camaro','cars','Chevrolet'),
(261,'chevrolet camaro','cars','Chevrolet'),
(262,'chevrolet camaro','cars','Chevrolet'),
(263,'chevrolet camaro','cars','Chevrolet'),
(264,'chevrolet camaro','cars','Chevrolet'),
(265,'chevrolet camaro','cars','Chevrolet'),
(266,'ford mustang','cars','Ford'),
(267,'ford mustang','cars','Ford'),
(268,'ford mustang','cars','Ford'),
(269,'ford mustang','cars','Ford'),
(270,'ford mustang','cars','Ford'),
(271,'ford mustang','cars','Ford'),
(272,'ford mustang','cars','Ford'),
(273,'ford mustang','cars','Ford'),
(274,'ford mustang','cars','Ford'),
(275,'ford mustang','cars','Ford'),
(276,'ford fiesta','cars','Ford'),
(277,'ford fiesta','cars','Ford'),
(278,'ford fiesta','cars','Ford'),
(279,'ford fiesta','cars','Ford'),
(280,'ford fiesta','cars','Ford'),
(281,'ford fiesta','cars','Ford'),
(282,'ford fiesta','cars','Ford'),
(283,'ford fiesta','cars','Ford'),
(284,'ford fiesta','cars','Ford'),
(285,'ford fiesta','cars','Ford'),
(286,'ford gt','cars','Ford'),
(287,'ford gt','cars','Ford'),
(288,'ford gt','cars','Ford'),
(289,'ford gt','cars','Ford'),
(290,'ford gt','cars','Ford'),
(291,'ford gt','cars','Ford'),
(292,'ford gt','cars','Ford'),
(293,'ford gt','cars','Ford'),
(294,'ford gt','cars','Ford'),
(295,'ford gt','cars','Ford'),
(296,'Honda civic','cars','Honda'),
(297,'Honda civic','cars','Honda'),
(298,'Honda civic','cars','Honda'),
(299,'Honda civic','cars','Honda'),
(300,'Honda civic','cars','Honda'),
(301,'Honda civic','cars','Honda'),
(302,'Honda civic','cars','Honda'),
(303,'Honda civic','cars','Honda'),
(304,'Honda civic','cars','Honda'),
(305,'Honda civic','cars','Honda'),
(306,'Honda civic','cars','Honda'),
(307,'Honda civic typeR','cars','Honda'),
(308,'Honda civic typeR','cars','Honda'),
(309,'Honda civic typeR','cars','Honda'),
(310,'Honda civic typeR','cars','Honda'),
(311,'Honda civic typeR','cars','Honda'),
(312,'Honda civic typeR','cars','Honda'),
(313,'Honda civic typeR','cars','Honda'),
(314,'Honda civic typeR','cars','Honda'),
(315,'Honda civic typeR','cars','Honda'),
(316,'Honda NSX','cars','Honda'),
(317,'Honda NSX','cars','Honda'),
(318,'Honda NSX','cars','Honda'),
(319,'Honda NSX','cars','Honda'),
(320,'Honda NSX','cars','Honda'),
(321,'Honda NSX','cars','Honda'),
(322,'Honda NSX','cars','Honda'),
(323,'Honda NSX','cars','Honda'),
(324,'Honda NSX','cars','Honda'),
(325,'Honda NSX','cars','Honda'),
(326,'honda civic sport','cars','Honda'),
(327,'honda civic sport','cars','Honda'),
(328,'honda civic sport','cars','Honda'),
(329,'honda civic sport','cars','Honda'),
(330,'honda civic sport','cars','Honda'),
(331,'honda civic sport','cars','Honda'),
(332,'honda civic sport','cars','Honda'),
(333,'honda civic sport','cars','Honda'),
(334,'honda civic sport','cars','Honda'),
(335,'honda civic sport','cars','Honda'),
(336,'tesla Model S','cars','Tesla'),
(337,'tesla Model S','cars','Tesla'),
(338,'tesla Model S','cars','Tesla'),
(339,'tesla Model S','cars','Tesla'),
(340,'tesla Model S','cars','Tesla'),
(341,'tesla Model S','cars','Tesla'),
(342,'tesla Model S','cars','Tesla'),
(343,'tesla Model S','cars','Tesla'),
(344,'tesla Model S','cars','Tesla'),
(345,'tesla Model 3','cars','Tesla'),
(346,'tesla Model 3','cars','Tesla'),
(347,'tesla Model 3','cars','Tesla'),
(348,'tesla Model 3','cars','Tesla'),
(349,'tesla Model 3','cars','Tesla'),
(350,'tesla Model 3','cars','Tesla'),
(351,'tesla Model 3','cars','Tesla'),
(352,'tesla Model 3','cars','Tesla'),
(353,'tesla Model 3','cars','Tesla'),
(354,'tesla Model 3','cars','Tesla'),
(355,'tesla Model Y','cars','Tesla'),
(356,'tesla Model Y','cars','Tesla'),
(357,'tesla Model Y','cars','Tesla'),
(358,'tesla Model Y','cars','Tesla'),
(359,'tesla Model Y','cars','Tesla'),
(360,'tesla Model Y','cars','Tesla'),
(361,'tesla Model Y','cars','Tesla'),
(362,'tesla Model Y','cars','Tesla'),
(363,'tesla Model Y','cars','Tesla'),
(364,'tesla Model Y','cars','Tesla'),
(365,'tesla cyber Truck','cars','Tesla'),
(366,'tesla cyber Truck','cars','Tesla'),
(367,'tesla cyber Truck','cars','Tesla'),
(368,'tesla cyber Truck','cars','Tesla'),
(369,'tesla cyber Truck','cars','Tesla'),
(370,'tesla cyber Truck','cars','Tesla'),
(371,'tesla cyber Truck','cars','Tesla'),
(372,'tesla cyber Truck','cars','Tesla'),
(373,'tesla cyber Truck','cars','Tesla'),
(374,'tesla cyber Truck','cars','Tesla'),
(375,'Nissan GTR','cars','Nissan'),
(376,'Nissan GTR','cars','Nissan'),
(377,'Nissan GTR','cars','Nissan'),
(378,'Nissan GTR','cars','Nissan'),
(379,'Nissan GTR','cars','Nissan'),
(380,'Nissan GTR','cars','Nissan'),
(381,'Nissan GTR','cars','Nissan'),
(382,'Nissan GTR','cars','Nissan'),
(383,'Nissan GTR','cars','Nissan'),
(384,'Nissan GTR','cars','Nissan'),
(385,'Nissan skyline','cars','Nissan'),
(386,'Nissan skyline','cars','Nissan'),
(387,'Nissan skyline','cars','Nissan'),
(388,'Nissan skyline','cars','Nissan'),
(389,'Nissan skyline','cars','Nissan'),
(390,'Nissan skyline','cars','Nissan'),
(391,'Nissan skyline','cars','Nissan'),
(392,'Nissan skyline','cars','Nissan'),
(393,'Nissan skyline','cars','Nissan'),
(394,'Nissan skyline','cars','Nissan'),
(395,'Nissan 240sx','cars','Nissan'),
(396,'Nissan 240sx','cars','Nissan'),
(397,'Nissan 240sx','cars','Nissan'),
(398,'Toyota Supra','cars','toyota'),
(399,'Toyota Supra','cars','toyota'),
(400,'Toyota Supra','cars','toyota'),
(401,'Toyota Supra','cars','toyota'),
(402,'Toyota Supra','cars','toyota'),
(403,'Toyota Supra','cars','toyota'),
(404,'Toyota Supra','cars','toyota'),
(405,'Toyota Supra','cars','toyota'),
(406,'Toyota Supra','cars','toyota'),
(407,'Toyota Supra','cars','toyota'),
(408,'Toyota Yaris','cars','toyota'),
(409,'Toyota Yaris','cars','toyota'),
(410,'Toyota Yaris','cars','toyota'),
(411,'Toyota Yaris','cars','toyota'),
(412,'Toyota Yaris','cars','toyota'),
(413,'Toyota Yaris','cars','toyota'),
(414,'Toyota Yaris','cars','toyota'),
(415,'Toyota Yaris','cars','toyota'),
(416,'Toyota Yaris','cars','toyota'),
(417,'Toyota Yaris','cars','toyota'),
(421,'Engine Block','parts','toyota'),
(422,'Engine Block','parts','toyota'),
(423,'Engine Block','parts','toyota'),
(424,'Engine Block','parts','toyota'),
(425,'Engine Block','parts','toyota'),
(426,'Engine Block','parts','toyota'),
(427,'Engine Block','parts','toyota'),
(428,'Engine Block','parts','toyota'),
(429,'Engine Block','parts','toyota'),
(430,'Engine Block','parts','toyota'),
(431,'crankshaft','parts','Mazda'),
(432,'crankshaft','parts','Mazda'),
(433,'engine piston','parts','Mazda'),
(434,'engine piston','parts','Mazda'),
(435,'engine piston','parts','Mazda'),
(436,'engine piston','parts','Mazda'),
(437,'engine piston','parts','Mazda'),
(438,'engine piston','parts','Mazda'),
(439,'engine piston','parts','Mazda'),
(440,'engine piston','parts','Mazda'),
(441,'engine piston','parts','Mazda'),
(442,'engine piston','parts','Mazda'),
(443,'Transmition','parts','Mazda'),
(444,'Transmition','parts','Mazda'),
(445,'Transmition','parts','Mazda'),
(446,'Transmition','parts','Mazda'),
(447,'Transmition','parts','Mazda'),
(448,'Transmition','parts','Mazda'),
(449,'Transmition','parts','Mazda'),
(450,'Transmition','parts','Mazda'),
(451,'Transmition','parts','Mazda'),
(452,'Transmition','parts','Mazda'),
(529,'lilia threch','parts','Tesla'),
(530,'lilia zoz','parts','Tesla'),
(531,'hada','cars','toyota'),
(532,'wide','cars','toyota'),
(533,'Toyota Prius ','cars','toyota'),
(534,'Honda neon','cars','Honda'),
(535,'headlight ','parts','Audi'),
(536,'injecteur ','parts','Mercedes'),
(537,'break rotor','parts','Chevrolet'),
(538,'Promo car','cars','Nissan'),
(539,'promo car','cars','toyota'),
(540,'lucid air','cars','Tesla'),
(541,'rani nsiyo','cars','toyota'),
(542,'chaha','cars','toyota'),
(543,'cc','cars','toyota'),
(544,'cc','cars','toyota'),
(545,'cygyctc','cars','toyota'),
(546,'cc','cars','toyota'),
(547,'week if','cars','toyota'),
(548,'fungi','cars','toyota'),
(549,'cc','cars','toyota'),
(550,' hfycycuch','cars','toyota'),
(551,'chauffeur y','cars','toyota'),
(552,'fullpromo','cars','toyota'),
(553,'vyvtv','cars','toyota'),
(554,'full','cars','toyota'),
(555,'ajou','cars','toyota'),
(556,'caaaaar','parts','toyota'),
(557,'SARDINE AKUD BANANE','parts','toyota');
/*!40000 ALTER TABLE `produit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reclamation`
--

DROP TABLE IF EXISTS `reclamation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `reclamation` (
  `ID_Rec` int(11) NOT NULL AUTO_INCREMENT,
  `Reclamations` varchar(255) NOT NULL,
  `ID_U` int(11) NOT NULL,
  PRIMARY KEY (`ID_Rec`),
  KEY `ID_U_idx` (`ID_U`),
  CONSTRAINT `ID_U` FOREIGN KEY (`ID_U`) REFERENCES `utilisateur` (`ID_U`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reclamation`
--

LOCK TABLES `reclamation` WRITE;
/*!40000 ALTER TABLE `reclamation` DISABLE KEYS */;
INSERT INTO `reclamation` VALUES
(1,'wlh 3labalk sra mochkil wlh',24),
(2,'sd9ni Rahi m9wda 3liya Rani hab \'nmot',24),
(3,'ma3jb\'ich l half wlh',24),
(5,'CH bb king cc bb crying cc cc\'d cc nanny clingy need full many flu grill bb bb vu',24),
(6,'CH bb king cc bb crying cc cc\'d cc nanny clingy need full many flu grill bb bb vu',24),
(7,'CH bb king cc bb crying cc cc\'d cc nanny clingy need full many flu grill bb bb vu',24),
(8,'I don\'t know why it was gone but now it\'s back and working',24),
(9,'fgg Glenn',24),
(10,'7ab neshki w 5las',47),
(11,'I HAVE BOUGHT A BROKEN MOTOR\nU damn you',49);
/*!40000 ALTER TABLE `reclamation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock`
--

DROP TABLE IF EXISTS `stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `stock` (
  `ID_stock` int(11) NOT NULL AUTO_INCREMENT,
  `ID_magazin` int(11) NOT NULL,
  `ID_Produit` int(11) NOT NULL,
  `Price` int(11) NOT NULL,
  `QTE` int(11) NOT NULL,
  `Image_Url` varchar(45) NOT NULL,
  PRIMARY KEY (`ID_stock`,`ID_magazin`,`ID_Produit`),
  KEY `ID_Prod_idx` (`ID_Produit`),
  KEY `ID_magazinP_idx` (`ID_magazin`),
  CONSTRAINT `ID_Prod` FOREIGN KEY (`ID_Produit`) REFERENCES `produit` (`ID_P`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `ID_magazinP` FOREIGN KEY (`ID_magazin`) REFERENCES `magazin` (`ID_magazin`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=550 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock`
--

LOCK TABLES `stock` WRITE;
/*!40000 ALTER TABLE `stock` DISABLE KEYS */;
INSERT INTO `stock` VALUES
(16,37,22,15000,2,'1000005950.jpg'),
(17,37,23,19000,3,'1000005949.jpg'),
(18,37,24,20000,1,'1000005948.jpg'),
(19,37,25,15000,10,'1000005947.jpg'),
(20,37,26,30000,1,'1000005946.jpg'),
(22,37,28,6000,2,'1000005944.jpg'),
(44,37,50,30000,2,'1000005975.jpg'),
(45,39,51,200,2,'1000005985.jpg'),
(46,39,52,100,1,'1000005984.jpg'),
(47,39,53,20,1,'1000005983.jpg'),
(48,39,54,30,2,'1000005982.jpg'),
(49,39,55,60,3,'1000005981.jpg'),
(51,39,57,200,10,'1000005979.jpg'),
(52,39,58,500,30,'1000005978.jpg'),
(54,39,60,500,2,'1000005976.jpg'),
(68,22,75,5285,9,'car_1714431344984_6.jpg'),
(69,22,76,2810,3,'car_1714431344981_1.jpg'),
(70,22,77,2677,3,'car_1714431344984_5.jpg'),
(71,22,78,7072,7,'car_1714431344982_3.jpg'),
(72,22,79,8243,9,'car_1714431344985_7.jpg'),
(73,22,80,5500,2,'car_1714431344983_4.jpg'),
(114,22,121,5000,3,'1000005943.jpg'),
(115,22,122,8713,2,'car_1714431906825_1.jpg'),
(116,22,123,8354,10,'car_1714431906826_3.jpg'),
(117,22,124,6028,8,'car_1714431906828_6.jpg'),
(118,22,125,8170,1,'car_1714431906825_2.jpg'),
(119,22,126,3060,3,'car_1714431906829_8.jpg'),
(120,22,127,3434,9,'car_1714431906830_9.jpg'),
(121,22,128,8853,1,'car_1714431906829_7.jpg'),
(122,22,129,2792,9,'car_1714431906823_0.jpg'),
(123,22,130,9609,5,'car_1714431906827_5.jpg'),
(124,22,131,6750,6,'car_1714431938782_8.jpg'),
(126,22,133,5843,9,'car_1714431938780_5.jpg'),
(127,22,134,7123,7,'car_1714431938779_3.jpg'),
(128,22,135,6240,6,'car_1714431938778_2.jpg'),
(129,22,136,2911,2,'car_1714431938783_9.jpg'),
(130,22,137,7000,8,'car_1714431938779_4.jpg'),
(131,22,138,8532,8,'car_1714431938781_7.jpg'),
(132,22,139,5937,7,'car_1714431938776_0.jpg'),
(133,22,140,7024,3,'car_1714431938777_1.jpg'),
(134,22,141,3799,7,'car_1714431985789_1.jpg'),
(135,22,142,1012,2,'car_1714431985790_3.jpg'),
(136,22,143,5557,3,'car_1714431985791_4.jpg'),
(137,22,144,7824,3,'car_1714431985788_0.jpg'),
(138,22,145,1457,2,'car_1714431985790_2.jpg'),
(139,22,146,1020,6,'car_1714431985792_5.jpg'),
(150,22,157,9395,6,'car_1714432186075_8.jpg'),
(151,22,158,9227,6,'car_1714432186075_7.jpg'),
(152,22,159,8568,2,'car_1714432186073_4.jpg'),
(153,22,160,1730,10,'car_1714432186074_6.jpg'),
(154,22,161,9273,1,'car_1714432186072_3.jpg'),
(155,22,162,1989,7,'car_1714432186073_5.jpg'),
(156,22,163,8921,7,'car_1714432186070_1.jpg'),
(157,22,164,3808,1,'car_1714432186071_2.jpg'),
(158,22,165,7591,4,'car_1714432186069_0.jpg'),
(159,22,166,1876,9,'car_1714432186076_9.jpg'),
(160,22,167,2789,7,'car_1714432206815_6.jpg'),
(161,22,168,4260,6,'car_1714432206816_7.jpg'),
(162,22,169,4221,1,'car_1714432206817_9.jpg'),
(163,22,170,2777,9,'car_1714432206816_8.jpg'),
(164,22,171,4738,7,'car_1714432206812_2.jpg'),
(165,22,172,6274,7,'car_1714432206812_1.jpg'),
(166,22,173,5081,5,'car_1714432206810_0.jpg'),
(167,22,174,3930,8,'car_1714432206814_5.jpg'),
(168,22,175,9028,5,'car_1714432206813_3.jpg'),
(169,22,176,4546,8,'car_1714432206814_4.jpg'),
(180,22,187,1920,10,'car_1714432325326_3.jpg'),
(181,22,188,2266,2,'car_1714432325325_2.jpg'),
(182,22,189,7840,8,'car_1714432325329_8.jpg'),
(183,22,190,1237,10,'car_1714432325323_0.jpg'),
(184,22,191,5016,9,'car_1714432325326_4.jpg'),
(185,22,192,3066,1,'car_1714432325330_9.jpg'),
(186,22,193,9522,2,'car_1714432325324_1.jpg'),
(187,22,194,7869,8,'car_1714432325327_5.jpg'),
(188,22,195,8153,4,'car_1714432325329_7.jpg'),
(189,22,196,2231,10,'car_1714432370904_2.jpg'),
(190,22,197,3250,5,'car_1714432370909_9.jpg'),
(191,22,198,3400,6,'car_1714432370904_1.jpg'),
(192,22,199,2486,3,'car_1714432370908_7.jpg'),
(193,22,200,5843,8,'car_1714432370906_5.jpg'),
(194,22,201,6081,6,'car_1714432370907_6.jpg'),
(195,22,202,8497,4,'car_1714432370902_0.jpg'),
(196,22,203,9321,3,'car_1714432370905_3.jpg'),
(197,22,204,8864,8,'car_1714432370908_8.jpg'),
(198,22,205,1095,7,'car_1714432370906_4.jpg'),
(199,22,206,9508,10,'car_1714432412545_3.jpg'),
(200,22,207,1141,5,'car_1714432412550_9.jpg'),
(201,22,208,2628,1,'car_1714432412547_5.jpg'),
(202,22,209,6094,7,'car_1714432412549_8.jpg'),
(203,22,210,6317,7,'car_1714432412546_4.jpg'),
(204,22,211,4014,10,'car_1714432412545_2.jpg'),
(205,22,212,5832,10,'car_1714432412544_1.jpg'),
(206,22,213,6422,7,'car_1714432412543_0.jpg'),
(207,22,214,4343,3,'car_1714432412548_7.jpg'),
(208,22,215,2867,1,'car_1714432412547_6.jpg'),
(209,22,216,6985,8,'car_1714432492431_4.jpg'),
(210,22,217,2176,9,'car_1714432492431_5.jpg'),
(211,22,218,9853,9,'car_1714432492430_3.jpg'),
(212,22,219,3895,9,'car_1714432492429_1.jpg'),
(213,22,220,8414,9,'car_1714432492432_6.jpg'),
(214,22,221,8225,2,'car_1714432492434_9.jpg'),
(215,22,222,1847,6,'car_1714432492433_8.jpg'),
(216,22,223,2227,6,'car_1714432492429_2.jpg'),
(217,22,224,9002,9,'car_1714432492433_7.jpg'),
(218,22,225,5608,4,'car_1714432492427_0.jpg'),
(219,22,226,5877,1,'car_1714432538735_8.jpg'),
(220,22,227,8373,6,'car_1714432538732_4.jpg'),
(221,22,228,3784,10,'car_1714432538736_9.jpg'),
(222,22,229,5445,7,'car_1714432538731_3.jpg'),
(223,22,230,4237,7,'car_1714432538729_1.jpg'),
(224,22,231,6349,1,'car_1714432538732_5.jpg'),
(225,22,232,8042,2,'car_1714432538728_0.jpg'),
(226,22,233,6384,6,'car_1714432538730_2.jpg'),
(227,22,234,3645,8,'car_1714432538733_6.jpg'),
(228,22,235,1456,2,'car_1714432538734_7.jpg'),
(229,22,236,9804,3,'car_1714432549990_6.jpg'),
(230,22,237,3118,3,'car_1714432549986_1.jpg'),
(231,22,238,5039,3,'car_1714432549988_3.jpg'),
(232,22,239,8182,6,'car_1714432549992_8.jpg'),
(233,22,240,3814,1,'car_1714432549985_0.jpg'),
(234,22,241,9389,5,'car_1714432549989_4.jpg'),
(235,22,242,8745,4,'car_1714432549991_7.jpg'),
(236,22,243,5917,3,'car_1714432549993_9.jpg'),
(237,22,244,4491,4,'car_1714432549987_2.jpg'),
(238,22,245,9051,4,'car_1714432549989_5.jpg'),
(239,22,246,5918,2,'car_1714432635350_3.jpg'),
(240,22,247,6135,4,'car_1714432635353_8.jpg'),
(241,22,248,1651,3,'car_1714432635352_6.jpg'),
(242,22,249,8139,8,'car_1714432635349_2.jpg'),
(243,22,250,7951,7,'car_1714432635354_9.jpg'),
(244,22,251,6559,4,'car_1714432635349_1.jpg'),
(245,22,252,1422,2,'car_1714432635351_5.jpg'),
(246,22,253,9222,2,'car_1714432635351_4.jpg'),
(247,22,254,5589,9,'car_1714432635347_0.jpg'),
(248,22,255,9287,8,'car_1714432635353_7.jpg'),
(249,22,256,2961,1,'car_1714432679312_4.jpg'),
(250,22,257,4826,4,'car_1714432679311_3.jpg'),
(251,22,258,4131,1,'car_1714432679315_9.jpg'),
(252,22,259,6062,7,'car_1714432679313_6.jpg'),
(253,22,260,4242,6,'car_1714432679309_1.jpg'),
(254,22,261,8482,6,'car_1714432679308_0.jpg'),
(255,22,262,1721,6,'car_1714432679312_5.jpg'),
(256,22,263,9421,8,'car_1714432679314_8.jpg'),
(257,22,264,9778,4,'car_1714432679310_2.jpg'),
(258,22,265,5116,2,'car_1714432679314_7.jpg'),
(259,22,266,3842,6,'car_1714432738520_1.jpg'),
(260,22,267,8292,2,'car_1714432738518_0.jpg'),
(261,22,268,2444,6,'car_1714432738524_8.jpg'),
(262,22,269,2207,2,'car_1714432738521_3.jpg'),
(263,22,270,8982,8,'car_1714432738523_6.jpg'),
(264,22,271,8415,8,'car_1714432738520_2.jpg'),
(265,22,272,9249,7,'car_1714432738524_7.jpg'),
(266,22,273,5133,10,'car_1714432738522_5.jpg'),
(267,22,274,9968,10,'car_1714432738522_4.jpg'),
(268,22,275,9759,3,'car_1714432738525_9.jpg'),
(269,22,276,4959,2,'car_1714432774882_3.jpg'),
(270,22,277,2241,5,'car_1714432774881_1.jpg'),
(271,22,278,4319,7,'car_1714432774883_5.jpg'),
(272,22,279,8508,5,'car_1714432774883_4.jpg'),
(273,22,280,3915,8,'car_1714432774885_8.jpg'),
(274,22,281,2404,5,'car_1714432774881_2.jpg'),
(275,22,282,4439,5,'car_1714432774885_7.jpg'),
(276,22,283,6616,6,'car_1714432774886_9.jpg'),
(277,22,284,7159,9,'car_1714432774884_6.jpg'),
(278,22,285,6372,8,'car_1714432774879_0.jpg'),
(279,22,286,6590,4,'car_1714432805377_5.jpg'),
(280,22,287,9048,10,'car_1714432805375_2.jpg'),
(281,22,288,2453,2,'car_1714432805380_9.jpg'),
(282,22,289,6367,4,'car_1714432805373_0.jpg'),
(283,22,290,7693,5,'car_1714432805376_3.jpg'),
(284,22,291,9220,6,'car_1714432805378_6.jpg'),
(285,22,292,8187,10,'car_1714432805376_4.jpg'),
(286,22,293,3722,6,'car_1714432805378_7.jpg'),
(287,22,294,8323,4,'car_1714432805379_8.jpg'),
(288,22,295,4787,1,'car_1714432805374_1.jpg'),
(289,22,296,5061,8,'car_1714432866027_8.jpg'),
(290,22,297,7818,7,'car_1714432879506_8.jpg'),
(291,22,298,3606,5,'car_1714432879500_0.jpg'),
(292,22,299,7145,1,'car_1714432879502_1.jpg'),
(293,22,300,9132,3,'car_1714432879507_9.jpg'),
(294,22,301,5810,2,'car_1714432879502_2.jpg'),
(295,22,302,7070,5,'car_1714432879506_7.jpg'),
(296,22,303,4479,3,'car_1714432879505_6.jpg'),
(297,22,304,3542,3,'car_1714432879503_3.jpg'),
(298,22,305,6539,1,'car_1714432879504_4.jpg'),
(299,22,306,9611,2,'car_1714432879504_5.jpg'),
(300,22,307,4386,6,'car_1714432893142_1.jpg'),
(301,22,308,4933,6,'car_1714432893146_8.jpg'),
(302,22,309,8300,2,'car_1714432893142_2.jpg'),
(303,22,310,6568,6,'car_1714432893147_9.jpg'),
(304,22,311,1444,3,'car_1714432893143_3.jpg'),
(305,22,312,2773,5,'car_1714432893144_4.jpg'),
(306,22,313,7156,3,'car_1714432893140_0.jpg'),
(307,22,314,6912,2,'car_1714432893144_5.jpg'),
(308,22,315,2845,9,'car_1714432893145_6.jpg'),
(309,22,316,4369,6,'car_1714432928089_3.jpg'),
(310,22,317,9536,2,'car_1714432928092_6.jpg'),
(311,22,318,5380,9,'car_1714432928088_2.jpg'),
(312,22,319,8620,5,'car_1714432928092_7.jpg'),
(313,22,320,4200,10,'car_1714432928091_5.jpg'),
(314,22,321,2742,5,'car_1714432928087_1.jpg'),
(315,22,322,5576,4,'car_1714432928093_8.jpg'),
(316,22,323,2057,6,'car_1714432928090_4.jpg'),
(317,22,324,2199,5,'car_1714432928094_9.jpg'),
(318,22,325,5821,6,'car_1714432928085_0.jpg'),
(319,22,326,2289,7,'car_1714432979228_7.jpg'),
(320,22,327,1917,9,'car_1714432979222_0.jpg'),
(321,22,328,3943,2,'car_1714432979227_6.jpg'),
(322,22,329,8806,4,'car_1714432979228_8.jpg'),
(323,22,330,4927,10,'car_1714432979224_1.jpg'),
(324,22,331,9310,6,'car_1714432979226_5.jpg'),
(325,22,332,3984,2,'car_1714432979224_2.jpg'),
(326,22,333,7660,9,'car_1714432979229_9.jpg'),
(327,22,334,8138,7,'car_1714432979225_3.jpg'),
(328,22,335,3696,9,'car_1714432979226_4.jpg'),
(329,22,336,2689,4,'car_1714433020777_4.jpg'),
(330,22,337,8338,6,'car_1714433020780_8.jpg'),
(331,22,338,3817,1,'car_1714433020776_2.jpg'),
(332,22,339,3657,2,'car_1714433020774_0.jpg'),
(333,22,340,4879,5,'car_1714433020778_5.jpg'),
(334,22,341,5807,9,'car_1714433020781_9.jpg'),
(335,22,342,1559,1,'car_1714433020777_3.jpg'),
(336,22,343,6895,7,'car_1714433020780_7.jpg'),
(337,22,344,9107,2,'car_1714433020779_6.jpg'),
(338,22,345,8671,4,'car_1714433039770_9.jpg'),
(339,22,346,4602,7,'car_1714433039767_4.jpg'),
(340,22,347,8340,9,'car_1714433039767_5.jpg'),
(341,22,348,7645,3,'car_1714433039769_8.jpg'),
(342,22,349,4204,5,'car_1714433039766_3.jpg'),
(343,22,350,4375,6,'car_1714433039765_2.jpg'),
(344,22,351,6261,9,'car_1714433039763_0.jpg'),
(345,22,352,2429,3,'car_1714433039768_6.jpg'),
(346,22,353,8407,6,'car_1714433039769_7.jpg'),
(347,22,354,2488,6,'car_1714433039765_1.jpg'),
(348,22,355,8007,3,'car_1714433058104_4.jpg'),
(349,22,356,7312,7,'car_1714433058102_2.jpg'),
(350,22,357,6953,4,'car_1714433058100_0.jpg'),
(351,22,358,7033,4,'car_1714433058105_6.jpg'),
(352,22,359,3026,5,'car_1714433058107_9.jpg'),
(353,22,360,4840,7,'car_1714433058104_5.jpg'),
(354,22,361,6868,10,'car_1714433058103_3.jpg'),
(355,22,362,8531,2,'car_1714433058102_1.jpg'),
(356,22,363,6785,6,'car_1714433058106_8.jpg'),
(357,22,364,4224,7,'car_1714433058106_7.jpg'),
(358,22,365,6414,2,'car_1714433100791_5.jpg'),
(359,22,366,1339,1,'car_1714433100790_3.jpg'),
(360,22,367,8274,10,'car_1714433100792_6.jpg'),
(361,22,368,8753,8,'car_1714433100789_1.jpg'),
(362,22,369,8303,5,'car_1714433100791_4.jpg'),
(363,22,370,1693,2,'car_1714433100787_0.jpg'),
(364,22,371,1489,5,'car_1714433100789_2.jpg'),
(365,22,372,2338,3,'car_1714433100793_8.jpg'),
(366,22,373,3920,4,'car_1714433100793_7.jpg'),
(367,22,374,5464,10,'car_1714433100794_9.jpg'),
(368,22,375,6092,5,'car_1714433145887_2.jpg'),
(369,22,376,3695,5,'car_1714433145891_9.jpg'),
(370,22,377,1296,9,'car_1714433145884_0.jpg'),
(371,22,378,4908,4,'car_1714433145889_5.jpg'),
(372,22,379,1896,10,'car_1714433145886_1.jpg'),
(373,22,380,2991,6,'car_1714433145888_4.jpg'),
(374,22,381,3002,4,'car_1714433145891_8.jpg'),
(375,22,382,7361,6,'car_1714433145887_3.jpg'),
(376,22,383,2765,5,'car_1714433145890_7.jpg'),
(377,22,384,1724,2,'car_1714433145889_6.jpg'),
(378,22,385,2724,2,'car_1714433160962_6.jpg'),
(379,22,386,1471,3,'car_1714433160958_1.jpg'),
(380,22,387,5209,4,'car_1714433160963_8.jpg'),
(381,22,388,7333,2,'car_1714433160957_0.jpg'),
(382,22,389,2419,9,'car_1714433160961_4.jpg'),
(383,22,390,7588,1,'car_1714433160965_9.jpg'),
(384,22,391,5088,6,'car_1714433160959_2.jpg'),
(385,22,392,2519,10,'car_1714433160960_3.jpg'),
(386,22,393,7092,8,'car_1714433160961_5.jpg'),
(387,22,394,4603,8,'car_1714433160963_7.jpg'),
(388,22,395,9781,8,'car_1714433180175_0.jpg'),
(389,22,396,2216,8,'car_1714433180179_5.jpg'),
(390,22,397,8871,10,'car_1714433180178_4.jpg'),
(391,22,398,4444,4,'car_1714436443711_6.jpg'),
(392,22,399,2531,8,'car_1714436443709_3.jpg'),
(393,22,400,9326,7,'car_1714436443713_9.jpg'),
(394,22,401,5544,8,'car_1714436443712_7.jpg'),
(395,22,402,1473,4,'car_1714436443708_1.jpg'),
(396,22,403,8336,2,'car_1714436443708_2.jpg'),
(397,22,404,4821,9,'car_1714436443710_4.jpg'),
(398,22,405,4339,3,'car_1714436443706_0.jpg'),
(399,22,406,4047,7,'car_1714436443712_8.jpg'),
(400,22,407,7649,7,'car_1714436443710_5.jpg'),
(401,22,408,6965,9,'car_1714436462725_7.jpg'),
(402,22,409,5935,6,'car_1714436462719_0.jpg'),
(403,22,410,7207,8,'car_1714436462721_1.jpg'),
(404,22,411,3136,8,'car_1714436462724_6.jpg'),
(405,22,412,5667,9,'car_1714436462723_4.jpg'),
(406,22,413,4366,1,'car_1714436462722_2.jpg'),
(407,22,414,1471,9,'car_1714436462724_5.jpg'),
(408,22,415,8479,5,'car_1714436462722_3.jpg'),
(409,22,416,3335,9,'car_1714436462726_9.jpg'),
(410,22,417,8519,4,'car_1714436462726_8.jpg'),
(414,22,421,4749,6,'car_1714436576469_0.jpg'),
(415,22,422,4559,6,'car_1714436576474_6.jpg'),
(416,22,423,3416,8,'car_1714436576472_4.jpg'),
(417,22,424,8061,9,'car_1714436576471_3.jpg'),
(418,22,425,9711,8,'car_1714436576476_9.jpg'),
(419,22,426,3450,1,'car_1714436576470_1.jpg'),
(420,22,427,2754,4,'car_1714436576473_5.jpg'),
(421,22,428,1879,3,'car_1714436576475_8.jpg'),
(422,22,429,3898,9,'car_1714436576471_2.jpg'),
(423,22,430,6484,10,'car_1714436576474_7.jpg'),
(424,22,431,5361,7,'car_1714436638390_0.jpg'),
(425,22,432,4936,5,'car_1714436638391_1.jpg'),
(426,22,433,6124,4,'car_1714436663945_9.jpg'),
(427,22,434,1145,9,'car_1714436663941_3.jpg'),
(428,22,435,4195,5,'car_1714436663940_1.jpg'),
(429,22,436,4648,7,'car_1714436663940_2.jpg'),
(430,22,437,1396,8,'car_1714436663943_6.jpg'),
(431,22,438,2214,4,'car_1714436663944_7.jpg'),
(432,22,439,9567,1,'car_1714436663938_0.jpg'),
(433,22,440,8212,4,'car_1714436663944_8.jpg'),
(434,22,441,9865,5,'car_1714436663942_5.jpg'),
(435,22,442,3526,6,'car_1714436663942_4.jpg'),
(436,22,443,8671,3,'car_1714436776208_9.jpg'),
(437,22,444,1097,5,'car_1714436775970_4.jpg'),
(438,22,445,5315,10,'car_1714436775919_3.jpg'),
(439,22,446,3887,2,'car_1714436776168_8.jpg'),
(440,22,447,7967,1,'car_1714436776134_7.jpg'),
(441,22,448,9327,5,'car_1714436775873_2.jpg'),
(442,22,449,5316,6,'car_1714436776099_6.jpg'),
(443,22,450,2894,10,'car_1714436775835_1.jpg'),
(444,22,451,2143,3,'car_1714436776047_5.jpg'),
(445,22,452,8375,1,'car_1714436775776_0.jpg'),
(524,41,532,23,2,'1000011229.jpg'),
(525,42,533,10000,3,'1000011702.jpg'),
(526,42,534,20000,1,'1000011703.jpg'),
(527,43,535,200,20,'1000011711.jpg'),
(528,43,536,100,20,'1000011710.jpg'),
(529,43,537,100,20,'1000011709.jpg'),
(531,52,539,1000,1,'1000011702.jpg'),
(546,55,554,10000,2,'1000011703.jpg'),
(548,57,556,1000,10,'1000073221.jpg'),
(549,58,557,200,1,'1000045987.jpg');
/*!40000 ALTER TABLE `stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `utilisateur`
--

DROP TABLE IF EXISTS `utilisateur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `utilisateur` (
  `ID_U` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(45) NOT NULL,
  `type` varchar(45) NOT NULL,
  `email` varchar(45) NOT NULL,
  `password` varchar(45) NOT NULL,
  `Active` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID_U`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `utilisateur`
--

LOCK TABLES `utilisateur` WRITE;
/*!40000 ALTER TABLE `utilisateur` DISABLE KEYS */;
INSERT INTO `utilisateur` VALUES
(9,'hallo','Client','test2','1234',1),
(14,'hallo','Client','test2','1234',1),
(15,'hallo','Client','test2','1234',1),
(17,'hallo','Client','test2','1234',1),
(19,'hallo','Client','test2','1234',1),
(22,'hallo','Client','test2','1234',1),
(24,'Ouassim','Client','a','a',1),
(25,'b','Magaziner','b','b',1),
(26,'r','Magaziner','r','r',1),
(28,'t','Magaziner','t','t',1),
(29,'o','Magaziner','o','o',1),
(33,'ouassim azib','Client','ouassim.azib@gmail.com','Harkatbouira2',1),
(36,'z','Client','z','z',1),
(37,'ouassim.azib','Client','ouassim.azib.pro@gmail.com','aezakmi',1),
(38,'magazinexample','Magaziner','magazinexample@gmail.com','aezakmi',1),
(39,'no way home','Magaziner','email@gmail.com','aezakmi',1),
(42,'userinactive','Client','inactiveclient@gmail.com','123',1),
(43,'n','Magaziner','n','n',1),
(45,'ad','Admin','ad','ad',1),
(46,'j','Magaziner','j','j',1),
(47,'weeee','Client','abdelkoudous.lebcir@gmail.com','123',1),
(48,'nbiCars','Magaziner','IloveCars@gmail.com','caaars',1),
(49,'_yourHacker','Magaziner','hhhhhhYougotme@blondmail.com','plaintextashesaid@',1),
(50,'slim ','Client','slim@blon','q',0),
(51,'ss','Client','ss','ss',1),
(52,'abdoubmk','Client','timibamekki49@gmail.com ','12345678',1),
(53,'jj','Client','jj','jj',0),
(54,'hh','Client','hh','hh',0),
(55,'jduje','Magaziner','abamekki49@gmail.com ','12345678',1),
(56,'jduje','Magaziner','abamekki49@gmail.com ','12345678',0),
(57,'tt','Magaziner','tt','tt',0),
(58,'test','Client','test_@gmail.com','123',0),
(59,'magaziner','Magaziner','magazinexample@gmail.com','123',0),
(60,'mag','Magaziner','mag@gmail.com','1234',0);
/*!40000 ALTER TABLE `utilisateur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `élement`
--

DROP TABLE IF EXISTS `élement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `élement` (
  `ID_élement` int(11) NOT NULL AUTO_INCREMENT,
  `ID_Stock` int(11) NOT NULL,
  `ID_Utilisateur` int(11) NOT NULL,
  `QTE` int(11) NOT NULL DEFAULT 1,
  PRIMARY KEY (`ID_élement`,`ID_Stock`,`ID_Utilisateur`),
  KEY `ID_élementS_idx` (`ID_Stock`),
  KEY `UID_élementu_idx` (`ID_Utilisateur`),
  CONSTRAINT `ID_élementS` FOREIGN KEY (`ID_Stock`) REFERENCES `stock` (`ID_stock`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `UID_élementu` FOREIGN KEY (`ID_Utilisateur`) REFERENCES `utilisateur` (`ID_U`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=179 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `élement`
--

LOCK TABLES `élement` WRITE;
/*!40000 ALTER TABLE `élement` DISABLE KEYS */;
INSERT INTO `élement` VALUES
(40,22,36,1),
(41,162,36,1),
(43,203,36,1),
(44,181,36,1),
(45,199,36,1),
(46,169,36,1),
(47,152,36,1),
(48,224,36,1),
(49,211,36,1),
(50,383,36,1),
(116,238,37,1),
(117,46,37,1),
(118,435,37,1),
(166,437,47,1),
(167,51,47,1),
(168,241,47,1),
(169,126,24,1),
(170,73,24,1),
(175,276,54,1),
(176,211,58,1),
(177,209,58,1);
/*!40000 ALTER TABLE `élement` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-05-28 12:45:22
