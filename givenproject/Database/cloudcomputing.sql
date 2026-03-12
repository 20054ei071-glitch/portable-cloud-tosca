-- MySQL dump 10.11
--
-- Host: localhost    Database: cloudcomputing
-- ------------------------------------------------------
-- Server version	5.0.67-community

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
-- Table structure for table `emp_details`
--

DROP TABLE IF EXISTS `emp_details`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
CREATE TABLE `emp_details` (
  `emp_id` int(10) unsigned NOT NULL auto_increment,
  `org_id` int(11) NOT NULL,
  `team_id` int(11) default NULL,
  `emp_name` varchar(150) NOT NULL,
  `emp_desig` varchar(50) default NULL,
  `p_id` int(11) default NULL,
  `emp_logid` varchar(45) default NULL,
  `emp_mail` varchar(45) default NULL,
  PRIMARY KEY  (`emp_id`)
);

--
-- Dumping data for table `emp_details`
--

LOCK TABLES `emp_details` WRITE;
/*!40000 ALTER TABLE `emp_details` DISABLE KEYS */;
INSERT INTO `emp_details` VALUES (1,4,NULL,'neoapp',NULL,5,NULL,NULL),(2,4,4,'sharmila','software',4,'sharmila','sharmila@gmail.com'),(3,4,NULL,'neoapp',NULL,5,NULL,NULL),(4,4,5,'srb','admin',4,'srb','srb@gmail.com'),(5,6,NULL,'sharmila',NULL,5,NULL,NULL),(6,6,6,'nithisha','nikil',4,'nithisha','nithisha@gmail.com'),(7,6,6,'nithisha','nikil',4,'nithisha','nithisha@gmail.com'),(8,6,6,'nithisha','nikil',4,'nithisha','nithisha@gmail.com'),(9,6,6,'sharmilareddy','sw',4,'sharmireddy','sharmireddy@gmail.com'),(10,7,NULL,'sharmilareddy',NULL,5,NULL,NULL),(11,7,7,'nikil','sw',4,'javatech','javatech@gmail.com');
/*!40000 ALTER TABLE `emp_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `file_details`
--

DROP TABLE IF EXISTS `file_details`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
CREATE TABLE `file_details` (
  `f_id` int(10) unsigned NOT NULL auto_increment,
  `emp_id` int(10) unsigned NOT NULL,
  `org_id` int(10) unsigned NOT NULL,
  `team_id` varchar(45) NOT NULL,
  `file_name` varchar(145) NOT NULL,
  `location` varchar(450) NOT NULL,
  `date_upload` datetime NOT NULL,
  `file_tid` int(10) unsigned NOT NULL,
  `fileview` varchar(45) default NULL,
  PRIMARY KEY  (`f_id`)
) ;

--
-- Dumping data for table `file_details`
--

LOCK TABLES `file_details` WRITE;
/*!40000 ALTER TABLE `file_details` DISABLE KEYS */;
INSERT INTO `file_details` VALUES (1,2,1,'1','sachin.pdf','\\Uploads\\softxper\\Java\\sachin.pdf','2011-11-14 11:41:32',2,'view'),(2,2,1,'1','sachin1.doc','\\Uploads\\softxper\\Java\\sachin1.doc','2011-11-14 11:44:37',1,'view'),(3,30,3,'2','Winter.jpg','/Uploads/softkrish/java/Winter.jpg','2012-03-19 19:46:12',4,'view'),(4,4,4,'5','flowers12.jpg','/Uploads/neoapp/neoteam1/flowers12.jpg','2012-07-21 15:57:20',4,'view'),(5,4,4,'5','srb.doc.doc','\\Uploads\\neoapp\\neoteam1\\srb.doc.doc','2012-07-21 15:57:48',1,'view'),(6,4,4,'5','srbbb.doc','\\Uploads\\neoapp\\neoteam1\\srbbb.doc','2012-07-21 15:58:27',1,'view'),(7,4,4,'5','sharmi.doc','\\Uploads\\neoapp\\neoteam1\\sharmi.doc','2012-07-21 15:59:24',1,'view'),(8,4,4,'5','ujj.doc','\\Uploads\\neoapp\\neoteam1\\ujj.doc','2012-07-21 16:00:50',1,'view'),(9,4,4,'5','flowers10.jpg','/Uploads/neoapp/neoteam1/flowers10.jpg','2012-07-21 16:01:18',4,'view'),(10,4,4,'5','hai.pdf','\\Uploads\\neoapp\\neoteam1\\hai.pdf','2012-07-21 16:16:16',2,'Deleted'),(11,4,4,'5','flowers10.jpg','/Uploads/neoapp/neoteam1/flowers10.jpg','2012-07-21 16:18:48',4,'view'),(12,4,4,'5','haiii.doc','\\Uploads\\neoapp\\neoteam1\\haiii.doc','2012-07-21 16:40:10',1,'view'),(13,9,6,'6','aaa.doc','\\Uploads\\softtech\\softteam\\aaa.doc','2007-07-31 19:01:58',1,'view'),(14,9,6,'6','LOVEFLO5.JPG','/Uploads/softtech/softteam/LOVEFLO5.JPG','2007-07-31 19:03:55',4,'view'),(15,11,7,'7','dh.pdf','\\Uploads\\javatech\\javatech\\dh.pdf','2007-08-01 10:06:27',2,'view'),(16,11,7,'7','gg.doc','\\Uploads\\javatech\\javatech\\gg.doc','2007-08-01 10:09:23',1,'view'),(17,11,7,'7','as.doc','\\Uploads\\javatech\\javatech\\as.doc','2007-08-01 10:09:41',1,'view');
/*!40000 ALTER TABLE `file_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `history`
--

DROP TABLE IF EXISTS `history`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
CREATE TABLE `history` (
  `h_id` int(10) unsigned NOT NULL auto_increment,
  `f_id` int(10) unsigned NOT NULL,
  `emp_id` int(10) unsigned NOT NULL,
  `act_id` int(10) unsigned NOT NULL,
  `download_type` int(10) unsigned NOT NULL,
  `date_download` datetime NOT NULL,
  PRIMARY KEY  (`h_id`)
) ;

--
-- Dumping data for table `history`
--

LOCK TABLES `history` WRITE;
/*!40000 ALTER TABLE `history` DISABLE KEYS */;
/*!40000 ALTER TABLE `history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `login_details`
--

DROP TABLE IF EXISTS `login_details`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
CREATE TABLE `login_details` (
  `login_id` int(10) unsigned NOT NULL auto_increment,
  `emp_id` int(10) unsigned default NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `r_id` int(10) unsigned NOT NULL,
  `status` varchar(45) NOT NULL,
  `activationkey` varchar(45) character set utf8 collate utf8_bin default NULL,
  `secure_pwd` varchar(45) character set utf8 collate utf8_bin default NULL,
  `key1` varchar(45) default NULL,
  `key2` varchar(45) default NULL,
  `image` blob,
  `adminstatus` varchar(45) default NULL,
  `log_status` smallint(5) unsigned default '0',
  PRIMARY KEY  (`login_id`)
) ;--
-- Dumping data for table `login_details`
--

LOCK TABLES `login_details` WRITE;
/*!40000 ALTER TABLE `login_details` DISABLE KEYS */;
INSERT INTO `login_details` VALUES (1,0,'admin','admin',1,'Active',NULL,NULL,NULL,NULL,'',NULL,0);
/*!40000 ALTER TABLE `login_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mst_action`
--

DROP TABLE IF EXISTS `mst_action`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
CREATE TABLE `mst_action` (
  `act_id` int(10) unsigned NOT NULL auto_increment,
  `act_name` varchar(45) NOT NULL,
  PRIMARY KEY  (`act_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `mst_action`
--

LOCK TABLES `mst_action` WRITE;
/*!40000 ALTER TABLE `mst_action` DISABLE KEYS */;
INSERT INTO `mst_action` VALUES (1,'upload'),(2,'download'),(3,'delete');
/*!40000 ALTER TABLE `mst_action` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mst_file_type`
--

DROP TABLE IF EXISTS `mst_file_type`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
CREATE TABLE `mst_file_type` (
  `file_tid` int(10) unsigned NOT NULL auto_increment,
  `type_name` varchar(45) NOT NULL,
  PRIMARY KEY  (`file_tid`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `mst_file_type`
--

LOCK TABLES `mst_file_type` WRITE;
/*!40000 ALTER TABLE `mst_file_type` DISABLE KEYS */;
INSERT INTO `mst_file_type` VALUES (1,'.doc'),(2,'.pdf'),(3,'.txt'),(4,'.jpg'),(5,'.png'),(6,'.gif');
/*!40000 ALTER TABLE `mst_file_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mst_permissions`
--

DROP TABLE IF EXISTS `mst_permissions`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
CREATE TABLE `mst_permissions` (
  `p_id` int(10) unsigned NOT NULL auto_increment,
  `p_type _name` varchar(100) NOT NULL,
  PRIMARY KEY  (`p_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `mst_permissions`
--

LOCK TABLES `mst_permissions` WRITE;
/*!40000 ALTER TABLE `mst_permissions` DISABLE KEYS */;
INSERT INTO `mst_permissions` VALUES (1,'upload only'),(2,'upload & download within team only'),(3,'upload & download only'),(4,'upload, download & delete within team only'),(5,'upload, download & delete');
/*!40000 ALTER TABLE `mst_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mst_role`
--

DROP TABLE IF EXISTS `mst_role`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
CREATE TABLE `mst_role` (
  `r_id` int(10) unsigned NOT NULL auto_increment,
  `r_name` varchar(45) NOT NULL,
  PRIMARY KEY  (`r_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `mst_role`
--

LOCK TABLES `mst_role` WRITE;
/*!40000 ALTER TABLE `mst_role` DISABLE KEYS */;
INSERT INTO `mst_role` VALUES (1,'admin'),(2,'organization head'),(3,'employee');
/*!40000 ALTER TABLE `mst_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `org_details`
--

DROP TABLE IF EXISTS `org_details`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
CREATE TABLE `org_details` (
  `org_id` int(10) unsigned NOT NULL auto_increment,
  `org_name` varchar(150) NOT NULL,
  `address` varchar(450) NOT NULL,
  `phone` varchar(50) NOT NULL,
  `no_of_emp` int(10) unsigned default NULL,
  `org_website` varchar(45) NOT NULL,
  `org_mail` varchar(45) NOT NULL,
  `org_adminname` varchar(45) default NULL,
  PRIMARY KEY  (`org_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `org_details`
--

LOCK TABLES `org_details` WRITE;
/*!40000 ALTER TABLE `org_details` DISABLE KEYS */;
INSERT INTO `org_details` VALUES (1,'softxper','chennai','9245370843',NULL,'www.softxper.com','info@softxper.com','softxper'),(2,'krishnan','chennai','9245370843',NULL,'www.krishnan.com','krishnanmou@gamil.com','krishnan'),(3,'softkrish','chennai','9000000000',NULL,'www.krishnan.com','java.xper@gmail.com','softkrish'),(4,'neoapp','hyd','9618232931',NULL,'neoapp','sha@gmail.com','neoapp'),(5,'neoapp','hyd','9618232931',NULL,'www.neo.com','neo@gmail.com','neoapp'),(6,'softtech','hyd','9618232931',NULL,'www.softech.com','sharmila@gmail.com','sharmila'),(7,'javatech','hitech','9618232931',NULL,'www.javatech.com','javatech@gmail.com','sharmilareddy');
/*!40000 ALTER TABLE `org_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `team_details`
--

DROP TABLE IF EXISTS `team_details`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
CREATE TABLE `team_details` (
  `team_id` int(10) unsigned NOT NULL auto_increment,
  `org_id` int(10) unsigned NOT NULL,
  `team_name` varchar(100) NOT NULL,
  `description` varchar(150) default NULL,
  PRIMARY KEY  (`team_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `team_details`
--

LOCK TABLES `team_details` WRITE;
/*!40000 ALTER TABLE `team_details` DISABLE KEYS */;
INSERT INTO `team_details` VALUES (1,1,'Java','Java'),(2,3,'java','its good'),(3,3,'Java','Java'),(4,4,'neoteam','neodevelopers'),(5,4,'neoteam1','neoteamm'),(6,6,'softteam','softteam'),(7,7,'javatech','sharmila');
/*!40000 ALTER TABLE `team_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `temp_filedetails`
--

DROP TABLE IF EXISTS `temp_filedetails`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
CREATE TABLE `temp_filedetails` (
  `f_id` varchar(10) default NULL,
  `emp_id` int(10) unsigned default NULL,
  `org_id` int(10) unsigned default NULL,
  `team_id` varchar(45) default NULL,
  `file_name` varchar(145) default NULL,
  `location` varchar(450) default NULL,
  `date_upload` datetime default NULL,
  `file_tid` int(11) default NULL,
  `delete_id` int(10) unsigned NOT NULL auto_increment,
  PRIMARY KEY  (`delete_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `temp_filedetails`
--

LOCK TABLES `temp_filedetails` WRITE;
/*!40000 ALTER TABLE `temp_filedetails` DISABLE KEYS */;
/*!40000 ALTER TABLE `temp_filedetails` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wallet`
--

DROP TABLE IF EXISTS `wallet`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
CREATE TABLE `wallet` (
  `Username` varchar(30) NOT NULL,
  `SecurePasswrd` varchar(45) NOT NULL,
  `url` varchar(145) NOT NULL,
  `User_Pwd` varchar(45) NOT NULL,
  `ID` int(10) unsigned NOT NULL auto_increment,
  PRIMARY KEY  (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `wallet`
--

LOCK TABLES `wallet` WRITE;
/*!40000 ALTER TABLE `wallet` DISABLE KEYS */;
INSERT INTO `wallet` VALUES ('krishnan','123456','ValidateWallet.jsp?login=true&key=I4Rj0obY','RhQdcGZG',1),('krish','krish','ValidateWallet.jsp?login=true&key=LigO9ZRN','vZvSkm8R',2),('krish1','krish1','ValidateWallet.jsp?login=true&key=NaauKPXb','A0nM0kIF',3),('sharmila','ssv2z7','ValidateWallet.jsp?login=true&key=1EgD848f','z5OBuXI4',4),('srb','1c7eia','ValidateWallet.jsp?login=true&key=AsmXEUvK','Rd5oFbaL',5),('nithisha','yinsmw','ValidateWallet.jsp?login=true&key=gxpgtc7c','oocwfcsG',6),('nithisha','yinsmw','ValidateWallet.jsp?login=true&key=Iae0KBNb','oocwfcsG',7),('nithisha','yinsmw','ValidateWallet.jsp?login=true&key=CELUEypa','oocwfcsG',8),('sharmireddy','ewd7pv','ValidateWallet.jsp?login=true&key=aSxPWOUx','WblXYoJX',9),('javatech','duz5wf','ValidateWallet.jsp?login=true&key=dttJX8r5','q2IQO2qy',10);
/*!40000 ALTER TABLE `wallet` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2007-08-02  5:59:33
