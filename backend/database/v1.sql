-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: workshop_management_system_db
-- ------------------------------------------------------
-- Server version	8.0.41

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',2,'add_permission'),(6,'Can change permission',2,'change_permission'),(7,'Can delete permission',2,'delete_permission'),(8,'Can view permission',2,'view_permission'),(9,'Can add group',3,'add_group'),(10,'Can change group',3,'change_group'),(11,'Can delete group',3,'delete_group'),(12,'Can view group',3,'view_group'),(13,'Can add user',4,'add_user'),(14,'Can change user',4,'change_user'),(15,'Can delete user',4,'delete_user'),(16,'Can view user',4,'view_user'),(17,'Can add content type',5,'add_contenttype'),(18,'Can change content type',5,'change_contenttype'),(19,'Can delete content type',5,'delete_contenttype'),(20,'Can view content type',5,'view_contenttype'),(21,'Can add session',6,'add_session'),(22,'Can change session',6,'change_session'),(23,'Can delete session',6,'delete_session'),(24,'Can view session',6,'view_session'),(25,'Can add participant type',7,'add_participanttype'),(26,'Can change participant type',7,'change_participanttype'),(27,'Can delete participant type',7,'delete_participanttype'),(28,'Can view participant type',7,'view_participanttype'),(29,'Can add workshop',8,'add_workshop'),(30,'Can change workshop',8,'change_workshop'),(31,'Can delete workshop',8,'delete_workshop'),(32,'Can view workshop',8,'view_workshop'),(33,'Can add session',9,'add_session'),(34,'Can change session',9,'change_session'),(35,'Can delete session',9,'delete_session'),(36,'Can view session',9,'view_session'),(37,'Can add trainer',10,'add_trainer'),(38,'Can change trainer',10,'change_trainer'),(39,'Can delete trainer',10,'delete_trainer'),(40,'Can view trainer',10,'view_trainer'),(41,'Can add trainer session',11,'add_trainersession'),(42,'Can change trainer session',11,'change_trainersession'),(43,'Can delete trainer session',11,'delete_trainersession'),(44,'Can view trainer session',11,'view_trainersession'),(45,'Can add participant',12,'add_participant'),(46,'Can change participant',12,'change_participant'),(47,'Can delete participant',12,'delete_participant'),(48,'Can view participant',12,'view_participant'),(49,'Can add registration',13,'add_registration'),(50,'Can change registration',13,'change_registration'),(51,'Can delete registration',13,'delete_registration'),(52,'Can view registration',13,'view_registration'),(53,'Can add feedback question',14,'add_feedbackquestion'),(54,'Can change feedback question',14,'change_feedbackquestion'),(55,'Can delete feedback question',14,'delete_feedbackquestion'),(56,'Can view feedback question',14,'view_feedbackquestion'),(57,'Can add feedback response',15,'add_feedbackresponse'),(58,'Can change feedback response',15,'change_feedbackresponse'),(59,'Can delete feedback response',15,'delete_feedbackresponse'),(60,'Can view feedback response',15,'view_feedbackresponse'),(61,'Can add session feedback',16,'add_sessionfeedback'),(62,'Can change session feedback',16,'change_sessionfeedback'),(63,'Can delete session feedback',16,'delete_sessionfeedback'),(64,'Can view session feedback',16,'view_sessionfeedback'),(65,'Can add participant feedback reminder',17,'add_participantfeedbackreminder'),(66,'Can change participant feedback reminder',17,'change_participantfeedbackreminder'),(67,'Can delete participant feedback reminder',17,'delete_participantfeedbackreminder'),(68,'Can view participant feedback reminder',17,'view_participantfeedbackreminder'),(69,'Can add session statistics',18,'add_sessionstatistics'),(70,'Can change session statistics',18,'change_sessionstatistics'),(71,'Can delete session statistics',18,'delete_sessionstatistics'),(72,'Can view session statistics',18,'view_sessionstatistics'),(73,'Can add workshop statistics',19,'add_workshopstatistics'),(74,'Can change workshop statistics',19,'change_workshopstatistics'),(75,'Can delete workshop statistics',19,'delete_workshopstatistics'),(76,'Can view workshop statistics',19,'view_workshopstatistics'),(77,'Can add trainer statistics',20,'add_trainerstatistics'),(78,'Can change trainer statistics',20,'change_trainerstatistics'),(79,'Can delete trainer statistics',20,'delete_trainerstatistics'),(80,'Can view trainer statistics',20,'view_trainerstatistics');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(3,'auth','group'),(2,'auth','permission'),(4,'auth','user'),(5,'contenttypes','contenttype'),(6,'sessions','session'),(14,'workshop_app','feedbackquestion'),(15,'workshop_app','feedbackresponse'),(12,'workshop_app','participant'),(17,'workshop_app','participantfeedbackreminder'),(7,'workshop_app','participanttype'),(13,'workshop_app','registration'),(9,'workshop_app','session'),(16,'workshop_app','sessionfeedback'),(18,'workshop_app','sessionstatistics'),(10,'workshop_app','trainer'),(11,'workshop_app','trainersession'),(20,'workshop_app','trainerstatistics'),(8,'workshop_app','workshop'),(19,'workshop_app','workshopstatistics');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2025-04-29 08:24:00.844659'),(2,'auth','0001_initial','2025-04-29 08:24:01.506183'),(3,'admin','0001_initial','2025-04-29 08:24:01.658277'),(4,'admin','0002_logentry_remove_auto_add','2025-04-29 08:24:01.666254'),(5,'admin','0003_logentry_add_action_flag_choices','2025-04-29 08:24:01.676229'),(6,'contenttypes','0002_remove_content_type_name','2025-04-29 08:24:01.843992'),(7,'auth','0002_alter_permission_name_max_length','2025-04-29 08:24:01.936809'),(8,'auth','0003_alter_user_email_max_length','2025-04-29 08:24:01.970200'),(9,'auth','0004_alter_user_username_opts','2025-04-29 08:24:01.980276'),(10,'auth','0005_alter_user_last_login_null','2025-04-29 08:24:02.053003'),(11,'auth','0006_require_contenttypes_0002','2025-04-29 08:24:02.055259'),(12,'auth','0007_alter_validators_add_error_messages','2025-04-29 08:24:02.063238'),(13,'auth','0008_alter_user_username_max_length','2025-04-29 08:24:02.136519'),(14,'auth','0009_alter_user_last_name_max_length','2025-04-29 08:24:02.210060'),(15,'auth','0010_alter_group_name_max_length','2025-04-29 08:24:02.232417'),(16,'auth','0011_update_proxy_permissions','2025-04-29 08:24:02.244263'),(17,'auth','0012_alter_user_first_name_max_length','2025-04-29 08:24:02.324016'),(18,'sessions','0001_initial','2025-04-29 08:24:02.356338'),(19,'workshop_app','0001_initial','2025-04-29 08:24:02.915498'),(20,'workshop_app','0002_feedbackquestion_feedbackresponse_and_more','2025-04-30 06:14:51.677685'),(21,'workshop_app','0003_alter_feedbackquestion_response_type','2025-04-30 06:54:42.534437'),(22,'workshop_app','0004_session_token','2025-05-09 11:42:50.003028'),(23,'workshop_app','0005_sessionstatistics','2025-05-14 08:53:46.792382'),(24,'workshop_app','0006_remove_participant_first_name_and_more','2025-05-14 11:16:47.406491'),(25,'workshop_app','0007_trainerstatistics_workshopstatistics','2025-05-16 05:07:38.372740');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workshop_app_feedbackquestion`
--

DROP TABLE IF EXISTS `workshop_app_feedbackquestion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workshop_app_feedbackquestion` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `question_text` longtext NOT NULL,
  `response_type` varchar(20) NOT NULL,
  `options` json DEFAULT NULL,
  `session_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `workshop_app_feedbac_session_id_b2f63ae5_fk_workshop_` (`session_id`),
  CONSTRAINT `workshop_app_feedbac_session_id_b2f63ae5_fk_workshop_` FOREIGN KEY (`session_id`) REFERENCES `workshop_app_session` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workshop_app_feedbackquestion`
--

LOCK TABLES `workshop_app_feedbackquestion` WRITE;
/*!40000 ALTER TABLE `workshop_app_feedbackquestion` DISABLE KEYS */;
INSERT INTO `workshop_app_feedbackquestion` VALUES (1,'Rate the relavance of the topics covred in this workshop to your areas of work and work goals/objective','rating',NULL,1),(2,'What are the challenges you have in desgning, implementing, managing, maintaining the software / digital systems you work with?','paragraph',NULL,1),(3,'What are your plans to design and develop your digital systems in line with Digital Economy Bluprint and Govenment Enterprise architectuer?','paragraph',NULL,1),(4,'⁠What other sessions / workshops similar to this would you like to attend?','text',NULL,1),(5,'What was the most useful part of the workshop?','paragraph',NULL,1),(6,'What could be improved for future workshops?','paragraph',NULL,1),(7,'Any other comments or suggestions?','paragraph',NULL,1),(8,'question1','checkbox','[\"opt1\", \"opt2\", \"opt3\"]',2),(9,'ques2','paragraph',NULL,2),(10,'quest3','yes_no',NULL,2),(11,'ques4','rating',NULL,2);
/*!40000 ALTER TABLE `workshop_app_feedbackquestion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workshop_app_feedbackresponse`
--

DROP TABLE IF EXISTS `workshop_app_feedbackresponse`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workshop_app_feedbackresponse` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `response` longtext NOT NULL,
  `participant_id` bigint NOT NULL,
  `question_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `workshop_app_feedbac_participant_id_55170655_fk_workshop_` (`participant_id`),
  KEY `workshop_app_feedbac_question_id_c054cea7_fk_workshop_` (`question_id`),
  CONSTRAINT `workshop_app_feedbac_participant_id_55170655_fk_workshop_` FOREIGN KEY (`participant_id`) REFERENCES `workshop_app_participant` (`id`),
  CONSTRAINT `workshop_app_feedbac_question_id_c054cea7_fk_workshop_` FOREIGN KEY (`question_id`) REFERENCES `workshop_app_feedbackquestion` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=110 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workshop_app_feedbackresponse`
--

LOCK TABLES `workshop_app_feedbackresponse` WRITE;
/*!40000 ALTER TABLE `workshop_app_feedbackresponse` DISABLE KEYS */;
INSERT INTO `workshop_app_feedbackresponse` VALUES (1,'5',76,1),(2,'Lack of knowledge to the staff',76,2),(3,'Reengineering program is been implemented end of this year. We plan to digitize our some of services provided to the customers incorporating with that.e t',76,3),(4,'Business process Reengineering',76,4),(5,'none',76,5),(6,'none',76,6),(7,'none',76,7),(8,'5',6,1),(9,'Adoption dealing with clients and their attitudes,  management decisions, procurement delays',6,2),(10,'Since most of the areas already digitised in SLPA need to have a plan to map with the blueprint',6,3),(11,'Suggest to have  group discussions on how we can align with the blue print since we are having so many standalone IT systems and some are got integrated',6,4),(12,'none',6,5),(13,'none',6,6),(14,'none',6,7),(15,'5',7,1),(16,'Process re engineering and change management, Taking decisions about IT systems by non IT management, personal politics.',7,2),(17,'There are several plans, but difficult to implement without management help.',7,3),(18,'Please try to participate management to this kind of workshops and educate them about importance of IT systems and IT personnels.',7,4),(19,'none',7,5),(20,'none',7,6),(21,'none',7,7),(22,'10',8,1),(23,'Lack of basic computer knowladge of non IT staff. And resistance to accept rapidly developing  technology.',8,2),(24,'Encourage employees to use systems. Provide user traing sessions and user suppot.',8,3),(25,'Cyber secirity- Colombo plan',8,4),(26,'none',8,5),(27,'none',8,6),(28,'none',8,7),(29,'10',9,1),(30,'Expertise and enough funds',9,2),(31,'Evaluate the current systems against the blueprint',9,3),(32,'Sessions related to information and cyber security',9,4),(33,'none',9,5),(34,'none',9,6),(35,'none',9,7),(36,'9',19,1),(37,'Need to infastrucur lik fast internet',19,2),(38,'ceate the app for Our operations aystem',19,3),(39,'Blue print of the digitalization and ai tecnology',19,4),(40,'none',19,5),(41,'none',19,6),(42,'none',19,7),(43,'3',20,1),(44,'User training',20,2),(45,'Prioritizing digital services to enhance accessibility',20,3),(46,'Training on Government Digital Services and e-Governance',20,4),(47,'none',20,5),(48,'none',20,6),(49,'none',20,7),(50,'8',26,1),(51,'Lack of trust on the value addition through digitaized solutiins by the figures who needto spearhead the tadks,, outdated knowledge.',26,2),(52,'Develop a digitaluzation roadmap by a cross stakeholder committre and get the professional assistance  from the digitalization miisyry to revirew and imlement the roadmap.takeholder committee',26,3),(53,'Digitalization roadmap formulation',26,4),(54,'none',26,5),(55,'none',26,6),(56,'none',26,7),(57,'8',35,1),(58,'Not supported by the management',35,2),(59,'Positive',35,3),(60,'Yes, please inform us',35,4),(61,'none',35,5),(62,'none',35,6),(63,'none',35,7),(64,'8',38,1),(65,'Implementation cost and Human resources for implementing',38,2),(66,'Plan to Building ERP system for organisation operation',38,3),(67,'Sessions regarding Ai and use case of Ai for future development',38,4),(68,'none',38,5),(69,'none',38,6),(70,'none',38,7),(71,'7',39,1),(72,'Data entering slowly',39,2),(73,'We need a single system that can handle all the information in our institutions, from employee arrivals to goods pickups.',39,3),(74,'Yes',39,4),(75,'none',39,5),(76,'none',39,6),(77,'none',39,7),(78,'7',41,1),(79,'Not adapted normal works, no power to do something.',41,2),(80,'Smart ticketing is now in development stage.Using microservices, Creating more usable softwares in verticle senario to deliver APIs or get API directly from other offices',41,3),(81,'I like to participate session and workshops regards ICT Cloud security etc related to ICT',41,4),(82,'none',41,5),(83,'none',41,6),(84,'none',41,7),(85,'5',59,1),(86,'Lack of guidance',59,2),(87,'Develop a system consist of multiple module to improve public transportation.',59,3),(88,'Not sure',59,4),(89,'none',59,5),(90,'none',59,6),(91,'none',59,7),(92,'8',64,1),(93,'Trust, no trasparency and lack of IT kowledge',64,2),(94,'Since we are the ministry. We are in the process of discussing with institutions',64,3),(95,'AI, cashless sytems',64,4),(96,'none',64,5),(97,'none',64,6),(98,'none',64,7),(99,'9',66,1),(100,'Knowledge gaps',66,2),(101,'Design dashboards',66,3),(102,'Yes',66,4),(103,'none',66,5),(104,'none',66,6),(105,'none',66,7),(106,'[\"opt2\",\"opt3\"]',77,8),(107,'ans2',77,9),(108,'No',77,10),(109,'7',77,11);
/*!40000 ALTER TABLE `workshop_app_feedbackresponse` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workshop_app_participant`
--

DROP TABLE IF EXISTS `workshop_app_participant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workshop_app_participant` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(254) NOT NULL,
  `contact_number` varchar(20) NOT NULL,
  `nic` varchar(20) NOT NULL,
  `dob` date NOT NULL,
  `district` varchar(100) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `properties` json NOT NULL,
  `participant_type_id` bigint DEFAULT NULL,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `nic` (`nic`),
  KEY `workshop_app_partici_participant_type_id_4d10823a_fk_workshop_` (`participant_type_id`),
  CONSTRAINT `workshop_app_partici_participant_type_id_4d10823a_fk_workshop_` FOREIGN KEY (`participant_type_id`) REFERENCES `workshop_app_participanttype` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=78 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workshop_app_participant`
--

LOCK TABLES `workshop_app_participant` WRITE;
/*!40000 ALTER TABLE `workshop_app_participant` DISABLE KEYS */;
INSERT INTO `workshop_app_participant` VALUES (1,'merchant_shippingad@yahoo.com','0718313604','200000000002','1994-04-25','Colombo','Female','{\"Institute\": \"Merchant Shipping Secretariat\", \"Designation\": \"Director (Admin)\"}',4,'Mr.S.D.S.A.Rupasinghe'),(2,'madusanka1055@gmail.com','0718313604','200000000003','1999-03-11','Colombo','Male','{\"Institute\": \"Merchant Shipping Secretariat\", \"Designation\": \"Assistant Director (IT)\"}',4,'Mr.I.M.M.Illankoon'),(3,'madushamsd@gmail.com','0714414476','200000000004','1998-10-14','Colombo','Female','{\"Institute\": \"Merchant Shipping Secretariat\", \"Designation\": \"Assistant Shipping Officer\"}',4,'Mr.M.R. Edirisinghe'),(4,'janithnalkotuwa@gmail.com','0779399086','200000000005','1990-12-16','Colombo','Male','{\"Institute\": \"Merchant Shipping Secretariat\", \"Designation\": \"Development Officer\"}',4,'Mr.M.J.A.Malkotuwa'),(5,'nadunwijesekara95@gmail.com','0785000528','200000000006','1998-01-01','Colombo','Male','{\"Institute\": \"Merchant Shipping Secretariat\", \"Designation\": \"Development Officer\"}',4,'Mr.W.A.D.N.A.Malshan'),(6,'husheni@slpa.lk','0718553647','200000000007','2003-03-22','Colombo','Other','{\"Institute\": \"Sri Lanka Ports Authority\", \"Designation\": \"Deputy Chief Manager (IS)\"}',4,'Ms. H.L.Hewagajaman'),(7,'kusal@slpa.lk','0713257867','200000000008','1997-08-25','Colombo','Male','{\"Institute\": \"Sri Lanka Ports Authority\", \"Designation\": \"Senior manager(IS)\"}',4,'Mr K J Lokugama'),(8,'thilinir@slpa.lk','0779706259','200000000009','1993-06-12','Colombo','Other','{\"Institute\": \"Sri Lanka Ports Authority\", \"Designation\": \"Asst . Manager(IS)\"}',4,'Mrs. MS Thilini Kumari'),(9,'harshiw@slpa.lk','0772207897','200000000010','1997-05-07','Colombo','Female','{\"Institute\": \"Sri Lanka Ports Authority\", \"Designation\": \"Asst. Manager(IS)\"}',4,'Ms Harshi Wanigarathna'),(10,'sysanalyst@cscl.lk','0718146795','200000000011','1990-03-02','Colombo','Male','{\"Institute\": \"Ceylong Shipping Corporation Ltd\", \"Designation\": \"System Analyst\"}',4,'Mrs. K.W.A. Lakmali'),(11,'agm-docu@cscl.lk','0710215704','200000000012','1996-10-23','Colombo','Male','{\"Institute\": \"Ceylong Shipping Corporation Ltd\", \"Designation\": \"AGM (Log)\"}',4,'Mr. K.L.M.Madhuraja'),(12,'dm-fin@cscl.lk','0776680734','200000000013','2003-03-07','Colombo','Female','{\"Institute\": \"Ceylong Shipping Corporation Ltd\", \"Designation\": \"DM(F)\"}',4,'Mr. EC Muthuhara Dias'),(13,'dm-tech@cscl.lk','0710215712','200000000014','2004-08-25','Colombo','Other','{\"Institute\": \"Ceylong Shipping Corporation Ltd\", \"Designation\": \"DM (T)\"}',4,'Mr.HWKD Sampath Kumara'),(14,'rusiru@cscl.lk','0713087903','200000000015','2001-12-20','Colombo','Other','{\"Institute\": \"Ceylong Shipping Corporation Ltd\", \"Designation\": \"AM(C&A)\"}',4,'Mr.YKDR Thishakya'),(15,'viraj@cscl.lk','0713428317','200000000016','1995-03-21','Colombo','Other','{\"Institute\": \"Ceylong Shipping Corporation Ltd\", \"Designation\": \"Act.DM(HR)\"}',4,'Mr.TMVL Muthugama'),(16,'ajantha@cscl.lk','0706542990','200000000017','1993-07-17','Colombo','Female','{\"Institute\": \"Ceylong Shipping Corporation Ltd\", \"Designation\": \"HOA\"}',4,'Miss AMAD Munasinghe'),(17,'jctfinance.dimuthu@gmail.com','0714546151','200000000018','1993-02-10','Colombo','Male','{\"Institute\": \"Jaya Container Terminals Limited\", \"Designation\": \"Accounts Assistant\"}',4,'Mr.A.A.D.Chathuranga'),(18,'nadeeshc775@gmail.com','0713634675','200000000019','1998-11-24','Colombo','Other','{\"Institute\": \"Jaya Container Terminals Limited\", \"Designation\": \"Storeman\"}',4,'Mr.E.D.N.C.Jayawardena'),(19,'skc.krishantha@gmail.com','070 l 327649','200000000020','2001-04-01','Colombo','Other','{\"Institute\": \"Jaya Container Terminals Limited\", \"Designation\": \"Executive Assistant\"}',4,'Mr.S.K.C.Krishantha'),(20,'ganguliviranga@gmail.com','0704082074','200000000021','1993-09-24','Colombo','Other','{\"Institute\": \"Jaya Container Terminals Limited\", \"Designation\": \"Management Assistant\"}',4,'Ms.S.G.Viranga'),(21,'shanakaamantha@gmail.com','0773236823','200000000022','1996-11-04','Colombo','Male','{\"Institute\": \"SL Port Management and Consultancy Services (Pvt) Ltd\", \"Designation\": \"IT Asistant\"}',4,'Mr. Betram Shanaka Lakshan Fernando'),(22,'shiwankap@gmail.com','0728409370','200000000023','1990-10-13','Colombo','Male','{\"Institute\": \"SL Port Management and Consultancy Services (Pvt) Ltd\", \"Designation\": \"Executive Assistant\"}',4,'P.S.G. Piyaadigama'),(23,'dephead.it@airport.l k','0768242620','200000000024','1993-04-29','Colombo','Female','{\"Institute\": \"Airport & Aviation Services (Sri Lanka) (Private) Limited\", \"Designation\": \"Deputy Head of lnformation Technology\"}',4,'Mr Lilan Wijesiriwardena'),(24,'head.am@airport.lk','0773047661','200000000025','2004-04-09','Colombo','Female','{\"Institute\": \"Airport & Aviation Services (Sri Lanka) (Private) Limited\", \"Designation\": \"Head of Airport Management\"}',4,'Mr Aruna Rajapakse'),(25,'karunarathna.director@airport.lk','771111111','200000000026','1995-02-09','Colombo','Other','{\"Institute\": \"Airport & Aviation Services (Sri Lanka) (Private) Limited\", \"Designation\": \"Director\"}',4,'Mr. Karunarathna'),(26,'head.sm@airport.lk','0778957776','200000000027','1993-09-04','Colombo','Male','{\"Institute\": \"Airport & Aviation Services (Sri Lanka) (Private) Limited\", \"Designation\": \"Head of Stratergic Management\"}',4,'Mrs. Yamuna Chandani'),(27,'mgrict@caa.lk','076 720 3700','200000000028','1994-07-01','Colombo','Male','{\"Institute\": \"Civil Aviation Authority of Sri Lanka\", \"Designation\": \"Manager (Information and Communication Technology)\"}',4,'Mr. Takura Ramawickrama'),(28,'taitnw@caa.lk','077 230 6347','200000000029','1994-12-21','Colombo','Other','{\"Institute\": \"Civil Aviation Authority of Sri Lanka\", \"Designation\": \"Technical Assistant (Network and System Operations)\"}',4,'Mr. Ravin Thalagala'),(29,'taitdb@caa.lk','077 979 2376','200000000030','1997-11-28','Colombo','Male','{\"Institute\": \"Civil Aviation Authority of Sri Lanka\", \"Designation\": \"Technical Assistant (Database and Software Operations)\"}',4,'Mr. Asanka Kasthuriarachchi'),(30,'salwavindana@gmail.com','0773179261','200000000031','1995-06-14','Colombo','Female','{\"Institute\": \"Road Development Authority\", \"Designation\": \"Additional Director (IS&NM)\"}',4,'Mr. S. T Salwavidana'),(31,'aroshauduwaralla@gmail.com','0718355119','200000000032','1995-10-25','Colombo','Female','{\"Institute\": \"Road Development Authority\", \"Designation\": \"Executive Assistant\"}',4,'Mr A M B Uduwaralla'),(32,'roshan.ediri@gmail.com','0772563344','200000000033','1997-01-17','Colombo','Other','{\"Institute\": \"Road Development Authority\", \"Designation\": \"Computer Engineer\"}',4,'Mr N R E Jayasooriya'),(33,'lakmal.gunasekara@gmail.com','0714437639','200000000034','2004-01-30','Colombo','Male','{\"Institute\": \"Road Development Authority\", \"Designation\": \"Snr. Database/Network Administrator\"}',4,'Mr G SL Gunasekara'),(34,'dummyemail1@gmail.com','0714392307','200000000035','1999-10-13','Colombo','Male','{\"Institute\": \"Road Development Authority\", \"Designation\": \"Snr. Database/Network Administrator\"}',4,'Ms R P Mahagamage.'),(35,'induni_2@yahoo.com','0714419228','200000000036','2003-03-29','Colombo','Other','{\"Institute\": \"Road Development Authority\", \"Designation\": \"Snr. Database/Network Administrator\"}',4,'Ms CI Raddella'),(36,'suranga19900211@gmail.com','0702063286','200000000037','1993-02-10','Colombo','Other','{\"Institute\": \"State Development & Construction Corporation\", \"Designation\": \"Civil Engineer\"}',4,'Eng. WASS Weththasinghe'),(37,'ndeera.kanchana@gmail.com','0773497862','200000000038','1999-04-02','Colombo','Other','{\"Institute\": \"State Development & Construction Corporation\", \"Designation\": \"IT Manager\"}',4,'Mr.DM Nadeera Kanchana'),(38,'shalithamorapitiya@gmail.com','0702021282','200000000039','2000-10-08','Colombo','Other','{\"Institute\": \"State Development & Construction Corporation\", \"Designation\": \"Civil Engineer\"}',4,'Eng.MSD Morapitya'),(39,'lakeeshalakshamal811@gmail.com','0775675181','200000000040','2000-12-17','Colombo','Male','{\"Institute\": \"State Development & Construction Corporation\", \"Designation\": \"IT Technician\"}',4,'Mr. JA.Lakeesha Lakshamal'),(40,'dummyemail2@gmail.com','772222222','200000000041','1990-03-04','Colombo','Other','{\"Institute\": \"Sri Lanka Railways\", \"Designation\": \"Deputy Chief Engineer (Signal)\"}',4,'Mr. Thusiyanthan'),(41,'kivindi@yahoo.com','773333333','200000000042','1992-12-24','Colombo','Female','{\"Institute\": \"Sri Lanka Railways\", \"Designation\": \"Assistant Director (Information Technology)\"}',4,'Mrs. Kiwidi Siriwardena'),(42,'dmtcomit@gmail.com','0711494409','200000000043','2003-05-02','Colombo','Male','{\"Institute\": \"department of Motor Traffic\", \"Designation\": \"Commissioner (ICT)\"}',4,'Ms. Y.K.S.Jeewamala'),(43,'pradeep@ntc.gov.lk,','0718627895','200000000044','2005-07-15','Colombo','Female','{\"Institute\": \"National Transport Commission\", \"Designation\": \"Assistant Director (Information Technology),\"}',4,'Mr. P.N.P.K. Fernando'),(44,'s.i.kumaran@hotmail.com','0777584433','200000000045','2005-09-13','Colombo','Other','{\"Institute\": \"National Transport Commission\", \"Designation\": \"Transport Engineer\"}',4,'Mr. S. Illangkumaran'),(45,'dhanushka@ntc.gov.lk','0715856877','200000000046','1999-05-21','Colombo','Male','{\"Institute\": \"National Transport Commission\", \"Designation\": \"Transport System\"}',4,'Mr.AD Priyadarshana'),(46,'ntcchinthana@gmail.com','0716191570','200000000047','1990-05-13','Colombo','Other','{\"Institute\": \"National Transport Commission\", \"Designation\": \"Analyst  Transport System Analyst\"}',4,'Mr. Chinthana \nDeshapriya'),(47,'kadisuruudeshika@gmail.com','0716191908','200000000048','1995-06-09','Colombo','Female','{\"Institute\": \"National Transport Commission\", \"Designation\": \"Management Assistant\"}',4,'Mr. K.A.D. Isuru \nUdeshika'),(48,'ncrstransport@gmail.com','0714474170','200000000049','1990-02-28','Colombo','Male','{\"Institute\": \"National Council for Road Safety\", \"Designation\": \"Director\"}',4,'Mr. R.L.Molagoda'),(49,'ncrstransport1@gmail.com','0717326613','200000000050','2002-01-17','Colombo','Male','{\"Institute\": \"National Council for Road Safety\", \"Designation\": \"Development Officer\"}',4,'Mr.K.D.C.Chathuranga'),(50,'ncrstransport2@gmail.com','0766057882','200000000051','1992-03-22','Colombo','Other','{\"Institute\": \"National Council for Road Safety\", \"Designation\": \"Development Officer\"}',4,'Mr.M.A.N.S.Jayathilake'),(51,'lakdiwaengco@gmail.com','0762574731','200000000052','2000-04-21','Colombo','Female','{\"Institute\": \"Lakdiva Engineering Company\", \"Designation\": \"Administrative Officer\"}',4,'Mr. Sajith Ravindra Iluksooriya'),(52,'lakdiwaengco1@gmail.com','0716885143','200000000053','1997-04-10','Colombo','Male','{\"Institute\": \"Lakdiva Engineering Company\", \"Designation\": \"Account\"}',4,'Mr. Manjula Sri Sampath Perera'),(53,'lakdiwaengco2@gmail.com','0775683416','200000000054','2003-11-26','Colombo','Female','{\"Institute\": \"Lakdiva Engineering Company\", \"Designation\": \"Management Assistant\"}',4,'Mrs. Manaram Achini'),(54,'lakdiwaengco3@gmail.com','0765605342','200000000055','2002-08-25','Colombo','Female','{\"Institute\": \"Lakdiva Engineering Company\", \"Designation\": \"Management Assistant\"}',4,'Ms. Deeni Ravihari'),(55,'amalya@doctors.org.uk','+61466384635','200000000056','2003-04-16','Colombo','Female','{\"Institute\": \"National Transport Medical Institute\", \"Designation\": \"Chairperson /CEO\"}',4,'Dr.Arosha Vidyabhushana'),(56,'lalntmi@gmail.com','94718021225','200000000057','1998-05-02','Colombo','Male','{\"Institute\": \"National Transport Medical Institute\", \"Designation\": \"System Analyst\"}',4,'Mr.WAPP Wickramasinghe'),(57,'msgunathilake@gmail.com','0777391139','200000000058','1991-01-22','Colombo','Female','{\"Institute\": \"Sri lanka Transport Board\", \"Designation\": \"Executive officer grade 1\"}',4,'Mr.Manoj Gunathilaka'),(58,'depictmanager@sltb.lk','0771056203','200000000059','2003-11-03','Colombo','Female','{\"Institute\": \"Sri lanka Transport Board\", \"Designation\": \"Deputy ICT Manager\"}',4,'Mr. B.J. Weerasooriya'),(59,'hranmuthu@gmail.com','0777420211','200000000060','1996-04-17','Colombo','Female','{\"Institute\": \"NTC\", \"Designation\": \"NTC Board memeber\"}',4,'Mr. Harshana Ranmitha'),(60,'dmtcomit1@gmail.com','0711494409','200000000061','1994-07-17','Colombo','Male','{\"Institute\": \"department of Motor Traffic\", \"Designation\": \"Commissioner (ICT)\"}',4,'Ms. Y.K.S. Jeewamala'),(61,'dummyemail21@gmail.com','774444444','200000000062','1994-01-13','Colombo','Female','{\"Institute\": \"Ministry of Transport Highways, Ports and Civil Aviation - Highways Division\", \"Designation\": \"Additional Secretary (Development)\"}',4,'MRs. HKSS Gunasekara'),(62,'dummyemail3@gmail.com','775555555','200000000063','1997-11-24','Colombo','Other','{\"Institute\": \"Ministry of Transport Highways, Ports and Civil Aviation - Highways Division\", \"Designation\": \"Senior Assistant Secretary ((Development)\"}',4,'Mr.HMSR Karunarathne'),(63,'ruwankumarasrmasrk@gmail.com','776666666','200000000064','2002-06-19','Colombo','Other','{\"Institute\": \"Ministry of Transport Highways, Ports and Civil Aviation - Highways Division\", \"Designation\": \"Acting IT Officer\"}',4,'Mr.RMASRK Samaradiwakara'),(64,'senaratneawanthi@gmail.com','777777777','200000000065','1992-03-21','Colombo','Female','{\"Institute\": \"Ministry of Transport Highways, Ports and Civil Aviation - Transport Division\", \"Designation\": \"Additional Secretary (Development)\"}',4,'Mrs. Awanthi Senaratne'),(65,'tharanianoja32@gmail.com','0714448455','200000000066','1992-01-24','Colombo','Female','{\"Institute\": \"Ministry of Transport Highways, Ports and Civil Aviation - Ports Division\", \"Designation\": \"Additional Secretary (Development)\"}',4,'Mrs. Tharani Anoja Gamage'),(66,'hsirinama@yahoo.com','0724785889','200000000067','2004-04-05','Colombo','Other','{\"Institute\": \"Ministry of Transport Highways, Ports and Civil Aviation - Ports Division\", \"Designation\": \"Director (Development)\"}',4,'Mrs. HR Sirinama'),(67,'dummyemai4@gmail.com','778888888','200000000068','1999-12-19','Colombo','Male','{\"Institute\": \"Ministry of Transport Highways, Ports and Civil Aviation - Ports Division\", \"Designation\": \"Director (Planning)\"}',4,'Mrs. RP Hettiarachchi'),(68,'dummyemail5@gmail.com','0767667023','200000000069','1994-06-14','Colombo','Male','{\"Institute\": \"Ministry of Transport Highways, Ports and Civil Aviation - Ports Division\", \"Designation\": \"Development Officer\"}',4,'Ms. Iresha Upamali'),(69,'dummyemail6@gmail.com','0770488104','200000000070','1993-07-26','Colombo','Other','{\"Institute\": \"Ministry of Transport Highways, Ports and Civil Aviation - Ports Division\", \"Designation\": \"Devlopment Officer\"}',4,'Ms. GGRM Silva'),(70,'dummyemail7@gmail.com','779999999','200000000071','1995-10-06','Colombo','Female','{\"Institute\": \"Ministry of Transport Highways, Ports and Civil Aviation - Ports Division\", \"Designation\": \"Development Officer\"}',4,'Mr. Nadeeshan Pathirana'),(71,'dummyemail8@gmail.com','770000000','200000000072','2004-07-15','Colombo','Female','{\"Institute\": \"Ministry of Transport Highways, Ports and Civil Aviation - Ports Division\", \"Designation\": \"Management Assistnat\"}',4,'Ms. Dinusha Lakmali'),(72,'ayushka.nugaliyadda@undp.org','0777815800','200000000073','1997-02-16','Colombo','Female','{\"Institute\": \"Citra Lab/UNDP Sri Lanka\", \"Designation\": \"Economist\"}',4,'Ayushka Nugaliyadda'),(73,'saranijayawardena@gmail.com','0775222659','200000000074','2005-11-24','Colombo','Male','{\"Institute\": \"Citra Lab/UNDP Sri Lanka\", \"Designation\": \"Consultant\"}',4,'Sarani Jayawardena'),(74,'shashikala.w1@gmail.com','0768530336','200000000075','1994-06-03','Colombo','Other','{\"Institute\": \"undp\", \"Designation\": \"strategy n policy consultant\"}',4,'Ralani shashikala'),(75,'dummyemail9@gmail.com','0714474170','200000000076','1992-11-28','Colombo','Other','{\"Institute\": \"National Council for Road Safety\", \"Designation\": \"Director\"}',4,'Mr. R.L.Molagoda'),(76,'arunaatapattu@gmail.com','0779535354','200000000001','2004-04-10','Colombo','Female','{\"Institute\": \"Merchant Shipping Secretariat\", \"Designation\": \"Director (License)\"}',4,'Mr.A.M.A.B. Atapattu'),(77,'sr@gmail.com','0456987123','123654789951','2025-05-06','Hambantota','Male','{\"Company\": \"abc company\", \"Designation\": \"manager\"}',5,'sample registrant');
/*!40000 ALTER TABLE `workshop_app_participant` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workshop_app_participantfeedbackreminder`
--

DROP TABLE IF EXISTS `workshop_app_participantfeedbackreminder`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workshop_app_participantfeedbackreminder` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `reminder_sent` tinyint(1) NOT NULL,
  `reminder_sent_at` datetime(6) DEFAULT NULL,
  `participant_id` bigint NOT NULL,
  `session_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `workshop_app_partici_participant_id_54ce9be4_fk_workshop_` (`participant_id`),
  KEY `workshop_app_partici_session_id_cccfe64e_fk_workshop_` (`session_id`),
  CONSTRAINT `workshop_app_partici_participant_id_54ce9be4_fk_workshop_` FOREIGN KEY (`participant_id`) REFERENCES `workshop_app_participant` (`id`),
  CONSTRAINT `workshop_app_partici_session_id_cccfe64e_fk_workshop_` FOREIGN KEY (`session_id`) REFERENCES `workshop_app_session` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workshop_app_participantfeedbackreminder`
--

LOCK TABLES `workshop_app_participantfeedbackreminder` WRITE;
/*!40000 ALTER TABLE `workshop_app_participantfeedbackreminder` DISABLE KEYS */;
/*!40000 ALTER TABLE `workshop_app_participantfeedbackreminder` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workshop_app_participanttype`
--

DROP TABLE IF EXISTS `workshop_app_participanttype`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workshop_app_participanttype` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  `properties` json NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workshop_app_participanttype`
--

LOCK TABLES `workshop_app_participanttype` WRITE;
/*!40000 ALTER TABLE `workshop_app_participanttype` DISABLE KEYS */;
INSERT INTO `workshop_app_participanttype` VALUES (1,'University Student','A university student who is currently pursuing an undergraduate or postgraduate academic program at a recognized higher education institution. This participant type is primarily targeted for workshops designed to enhance knowledge, technical skills, or career readiness. Student participants are required to provide details such as the name of their university, the academic degree they are pursuing, and their current year of study. This allows the system to tailor workshop recommendations, feedback mechanisms, and performance insights specific to their academic background.','[\"university\", \"degree\", \"year\"]'),(2,'School Student','A student enrolled in a primary or secondary school. This type focuses on early awareness of technology, digital skills, and career guidance.','[\"school_name\", \"grade\", \"stream\"]'),(3,'Vocational Training Center Student','An individual receiving hands-on skills training at a recognized vocational training institute. This type is used to understand skill-building needs and match workshops with practical career pathways.','[\"training_center\", \"course\"]'),(4,'Governement Sector Employee','A professional working under a ministry, department, or government agency. This type supports capacity building and digital transformation within the public sector.','[\"Institute\", \"Designation\"]'),(5,'Private Sector Employee','An employee working in a private organization or business. Workshops for this group aim to improve professional development, productivity, and industry competitiveness.','[\"Company\", \"Designation\"]'),(6,'Freelancer','An independent worker or self-employed professional offering services on a project basis (e.g., software, design, content writing). This type ensures outreach to the gig economy and remote workforce.','[\"freelancing_type\", \"description\"]'),(7,'Other/General Public','Individuals not categorized in the predefined groups but interested in participating in workshops. Useful for community engagement and broader outreach.','[\"Occupation\", \"Interest_area\"]');
/*!40000 ALTER TABLE `workshop_app_participanttype` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workshop_app_registration`
--

DROP TABLE IF EXISTS `workshop_app_registration`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workshop_app_registration` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `registered_on` datetime(6) NOT NULL,
  `attendance` tinyint(1) NOT NULL,
  `participant_id` bigint NOT NULL,
  `session_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `workshop_app_registratio_participant_id_session_i_1467af64_uniq` (`participant_id`,`session_id`),
  KEY `workshop_app_registr_session_id_d86e94f0_fk_workshop_` (`session_id`),
  CONSTRAINT `workshop_app_registr_participant_id_c0e373f2_fk_workshop_` FOREIGN KEY (`participant_id`) REFERENCES `workshop_app_participant` (`id`),
  CONSTRAINT `workshop_app_registr_session_id_d86e94f0_fk_workshop_` FOREIGN KEY (`session_id`) REFERENCES `workshop_app_session` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=78 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workshop_app_registration`
--

LOCK TABLES `workshop_app_registration` WRITE;
/*!40000 ALTER TABLE `workshop_app_registration` DISABLE KEYS */;
INSERT INTO `workshop_app_registration` VALUES (1,'2025-05-15 10:15:59.481473',1,1,1),(2,'2025-05-15 10:15:59.481473',1,2,1),(3,'2025-05-15 10:15:59.481473',1,3,1),(4,'2025-05-15 10:15:59.481473',1,4,1),(5,'2025-05-15 10:15:59.481473',1,5,1),(6,'2025-05-15 10:15:59.481473',1,6,1),(7,'2025-05-15 10:15:59.481473',1,7,1),(8,'2025-05-15 10:15:59.481473',1,8,1),(9,'2025-05-15 10:15:59.481473',1,9,1),(10,'2025-05-15 10:15:59.481473',1,10,1),(11,'2025-05-15 10:15:59.481473',1,11,1),(12,'2025-05-15 10:15:59.481473',1,12,1),(13,'2025-05-15 10:15:59.481473',1,13,1),(14,'2025-05-15 10:15:59.481473',1,14,1),(15,'2025-05-15 10:15:59.481473',1,15,1),(16,'2025-05-15 10:15:59.481473',1,16,1),(17,'2025-05-15 10:15:59.481473',1,17,1),(18,'2025-05-15 10:15:59.481473',1,18,1),(19,'2025-05-15 10:15:59.481473',1,19,1),(20,'2025-05-15 10:15:59.481473',1,20,1),(21,'2025-05-15 10:15:59.481473',1,21,1),(22,'2025-05-15 10:15:59.481473',1,22,1),(23,'2025-05-15 10:15:59.481473',1,23,1),(24,'2025-05-15 10:15:59.481473',1,24,1),(25,'2025-05-15 10:15:59.481473',1,25,1),(26,'2025-05-15 10:15:59.481473',1,26,1),(27,'2025-05-15 10:15:59.481473',1,27,1),(28,'2025-05-15 10:15:59.481473',1,28,1),(29,'2025-05-15 10:15:59.481473',1,29,1),(30,'2025-05-15 10:15:59.481473',1,30,1),(31,'2025-05-15 10:15:59.482469',1,31,1),(32,'2025-05-15 10:15:59.482469',1,32,1),(33,'2025-05-15 10:15:59.482469',1,33,1),(34,'2025-05-15 10:15:59.482469',1,34,1),(35,'2025-05-15 10:15:59.482469',1,35,1),(36,'2025-05-15 10:15:59.482469',1,36,1),(37,'2025-05-15 10:15:59.482469',1,37,1),(38,'2025-05-15 10:15:59.482469',1,38,1),(39,'2025-05-15 10:15:59.482469',1,39,1),(40,'2025-05-15 10:15:59.482469',1,40,1),(41,'2025-05-15 10:15:59.482469',1,41,1),(42,'2025-05-15 10:15:59.482469',1,42,1),(43,'2025-05-15 10:15:59.482469',1,43,1),(44,'2025-05-15 10:15:59.482469',1,44,1),(45,'2025-05-15 10:15:59.482469',1,45,1),(46,'2025-05-15 10:15:59.482469',1,46,1),(47,'2025-05-15 10:15:59.482469',1,47,1),(48,'2025-05-15 10:15:59.482469',1,48,1),(49,'2025-05-15 10:15:59.482469',1,49,1),(50,'2025-05-15 10:15:59.482469',1,50,1),(51,'2025-05-15 10:15:59.482469',1,51,1),(52,'2025-05-15 10:15:59.482469',1,52,1),(53,'2025-05-15 10:15:59.482469',1,53,1),(54,'2025-05-15 10:15:59.482469',1,54,1),(55,'2025-05-15 10:15:59.482469',1,55,1),(56,'2025-05-15 10:15:59.482469',1,56,1),(57,'2025-05-15 10:15:59.482469',1,57,1),(58,'2025-05-15 10:15:59.482469',1,58,1),(59,'2025-05-15 10:15:59.482469',1,59,1),(60,'2025-05-15 10:15:59.482469',1,60,1),(61,'2025-05-15 10:15:59.482469',1,61,1),(62,'2025-05-15 10:15:59.482469',1,62,1),(63,'2025-05-15 10:15:59.482469',1,63,1),(64,'2025-05-15 10:15:59.482469',1,64,1),(65,'2025-05-15 10:15:59.482469',1,65,1),(66,'2025-05-15 10:15:59.482469',1,66,1),(67,'2025-05-15 10:15:59.482469',1,67,1),(68,'2025-05-15 10:15:59.482469',1,68,1),(69,'2025-05-15 10:15:59.482469',1,69,1),(70,'2025-05-15 10:15:59.482469',1,70,1),(71,'2025-05-15 10:15:59.482469',1,71,1),(72,'2025-05-15 10:15:59.482469',1,72,1),(73,'2025-05-15 10:15:59.482469',1,73,1),(74,'2025-05-15 10:15:59.482469',1,74,1),(75,'2025-05-15 10:15:59.482469',1,75,1),(76,'2025-05-15 10:31:51.378929',1,76,1),(77,'2025-05-19 05:41:12.948853',1,77,2);
/*!40000 ALTER TABLE `workshop_app_registration` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workshop_app_session`
--

DROP TABLE IF EXISTS `workshop_app_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workshop_app_session` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `date_time` datetime(6) NOT NULL,
  `location` varchar(255) NOT NULL,
  `target_audience` varchar(255) NOT NULL,
  `registration_deadline` datetime(6) DEFAULT NULL,
  `workshop_id` bigint NOT NULL,
  `token` char(32) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `token` (`token`),
  KEY `workshop_app_session_workshop_id_9bb336e2_fk_workshop_` (`workshop_id`),
  CONSTRAINT `workshop_app_session_workshop_id_9bb336e2_fk_workshop_` FOREIGN KEY (`workshop_id`) REFERENCES `workshop_app_workshop` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workshop_app_session`
--

LOCK TABLES `workshop_app_session` WRITE;
/*!40000 ALTER TABLE `workshop_app_session` DISABLE KEYS */;
INSERT INTO `workshop_app_session` VALUES (1,'2025-05-08 03:00:00.000000','Auditorium, No.490 ICTA, R.A.De Mel Mawatha, Colombo 03','Government Officials from Ministry of Transport, Highways, Civil Aviation and Ports','2025-05-06 18:31:00.000000',1,'ee4dc8d4761d42a6ace31b771aa7c1df'),(2,'2025-06-20 02:30:00.000000','ICTA auditorium','target audience1,target audience2','2025-05-31 05:37:00.000000',2,'21e1c02ae8924b398a88db77038e4cf9');
/*!40000 ALTER TABLE `workshop_app_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workshop_app_sessionfeedback`
--

DROP TABLE IF EXISTS `workshop_app_sessionfeedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workshop_app_sessionfeedback` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `total_responses` int unsigned NOT NULL,
  `average_rating` double DEFAULT NULL,
  `session_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `workshop_app_session_session_id_fd1b85de_fk_workshop_` (`session_id`),
  CONSTRAINT `workshop_app_session_session_id_fd1b85de_fk_workshop_` FOREIGN KEY (`session_id`) REFERENCES `workshop_app_session` (`id`),
  CONSTRAINT `workshop_app_sessionfeedback_chk_1` CHECK ((`total_responses` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workshop_app_sessionfeedback`
--

LOCK TABLES `workshop_app_sessionfeedback` WRITE;
/*!40000 ALTER TABLE `workshop_app_sessionfeedback` DISABLE KEYS */;
/*!40000 ALTER TABLE `workshop_app_sessionfeedback` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workshop_app_sessionstatistics`
--

DROP TABLE IF EXISTS `workshop_app_sessionstatistics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workshop_app_sessionstatistics` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `registered_count` int unsigned NOT NULL,
  `attended_count` int unsigned NOT NULL,
  `attendance_percentage` double NOT NULL,
  `average_rating` double DEFAULT NULL,
  `impact_summary` longtext,
  `improvement_suggestions` json NOT NULL,
  `session_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `session_id` (`session_id`),
  CONSTRAINT `workshop_app_session_session_id_988d02a9_fk_workshop_` FOREIGN KEY (`session_id`) REFERENCES `workshop_app_session` (`id`),
  CONSTRAINT `workshop_app_sessionstatistics_chk_1` CHECK ((`registered_count` >= 0)),
  CONSTRAINT `workshop_app_sessionstatistics_chk_2` CHECK ((`attended_count` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workshop_app_sessionstatistics`
--

LOCK TABLES `workshop_app_sessionstatistics` WRITE;
/*!40000 ALTER TABLE `workshop_app_sessionstatistics` DISABLE KEYS */;
INSERT INTO `workshop_app_sessionstatistics` VALUES (1,76,76,100,7.13,'Lack of knowledge to the staff\nAdoption dealing with clients and their attitudes,  management decisions, procurement delays\nProcess re engineering and change management, Taking decisions about IT systems by non IT management, personal politics.\nLack of basic computer knowladge of non IT staff. And resistance to accept rapidly developing  technology.\nExpertise and enough funds','[\"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\", \"none\"]',1),(2,1,1,100,7,'ans2','[]',2);
/*!40000 ALTER TABLE `workshop_app_sessionstatistics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workshop_app_trainer`
--

DROP TABLE IF EXISTS `workshop_app_trainer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workshop_app_trainer` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `designation` varchar(255) NOT NULL,
  `email` varchar(254) NOT NULL,
  `contact_number` varchar(20) NOT NULL,
  `expertise` longtext NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workshop_app_trainer`
--

LOCK TABLES `workshop_app_trainer` WRITE;
/*!40000 ALTER TABLE `workshop_app_trainer` DISABLE KEYS */;
INSERT INTO `workshop_app_trainer` VALUES (1,'Dr. Manodha Gamage','Advisor to the Ministry of Digital Economy','random@gmail.com','0112369099','Digital Transformation'),(2,'Dr. Hans Wijayasuriya','Chairman, ICTA','hans@hw.lk','0112369099','Digital Economy, Telecommunication');
/*!40000 ALTER TABLE `workshop_app_trainer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workshop_app_trainersession`
--

DROP TABLE IF EXISTS `workshop_app_trainersession`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workshop_app_trainersession` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `session_id` bigint NOT NULL,
  `trainer_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `workshop_app_trainersession_trainer_id_session_id_57473eb2_uniq` (`trainer_id`,`session_id`),
  KEY `workshop_app_trainer_session_id_157efb6e_fk_workshop_` (`session_id`),
  CONSTRAINT `workshop_app_trainer_session_id_157efb6e_fk_workshop_` FOREIGN KEY (`session_id`) REFERENCES `workshop_app_session` (`id`),
  CONSTRAINT `workshop_app_trainer_trainer_id_0d628090_fk_workshop_` FOREIGN KEY (`trainer_id`) REFERENCES `workshop_app_trainer` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workshop_app_trainersession`
--

LOCK TABLES `workshop_app_trainersession` WRITE;
/*!40000 ALTER TABLE `workshop_app_trainersession` DISABLE KEYS */;
INSERT INTO `workshop_app_trainersession` VALUES (1,1,1),(2,1,2),(4,2,2);
/*!40000 ALTER TABLE `workshop_app_trainersession` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workshop_app_workshop`
--

DROP TABLE IF EXISTS `workshop_app_workshop`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workshop_app_workshop` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `description` longtext NOT NULL,
  `status` varchar(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workshop_app_workshop`
--

LOCK TABLES `workshop_app_workshop` WRITE;
/*!40000 ALTER TABLE `workshop_app_workshop` DISABLE KEYS */;
INSERT INTO `workshop_app_workshop` VALUES (1,'Workshop for Government employees','description about workshop','Upcoming'),(2,'sample workshop','description for sample workshop','Upcoming');
/*!40000 ALTER TABLE `workshop_app_workshop` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-05-19 15:08:03
