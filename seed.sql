/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.19-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: ctfd
-- ------------------------------------------------------
-- Server version	10.11.19-MariaDB-ubu2204

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `alembic_version`
--

DROP TABLE IF EXISTS `alembic_version`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `alembic_version` (
  `version_num` varchar(32) NOT NULL,
  PRIMARY KEY (`version_num`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alembic_version`
--

LOCK TABLES `alembic_version` WRITE;
/*!40000 ALTER TABLE `alembic_version` DISABLE KEYS */;
INSERT INTO `alembic_version` VALUES
('48d8250d19bd');
/*!40000 ALTER TABLE `alembic_version` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `awards`
--

DROP TABLE IF EXISTS `awards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `awards` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `name` varchar(80) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `date` datetime(6) DEFAULT NULL,
  `value` int(11) DEFAULT NULL,
  `category` varchar(80) DEFAULT NULL,
  `icon` text DEFAULT NULL,
  `requirements` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`requirements`)),
  `type` varchar(80) DEFAULT 'standard',
  PRIMARY KEY (`id`),
  KEY `awards_ibfk_1` (`team_id`),
  KEY `awards_ibfk_2` (`user_id`),
  CONSTRAINT `awards_ibfk_1` FOREIGN KEY (`team_id`) REFERENCES `teams` (`id`) ON DELETE CASCADE,
  CONSTRAINT `awards_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `awards`
--

LOCK TABLES `awards` WRITE;
/*!40000 ALTER TABLE `awards` DISABLE KEYS */;
INSERT INTO `awards` VALUES
(1,3,NULL,'Hint 1','Hint for CASE FILE Stage 0001 - \"The Altered ID\"','2026-10-10 17:02:50.701136',0,'hints',NULL,NULL,'standard'),
(2,3,NULL,'Hint 13','Hint for CASE FILE Stage 0005 - \"The Forgotten Permission\"','2026-11-27 18:57:23.811311',0,'hints',NULL,NULL,'standard'),
(3,3,NULL,'Hint 14','Hint for CASE FILE Stage 0005 - \"The Forgotten Permission\"','2026-11-27 18:57:28.828192',-10,'hints',NULL,NULL,'standard'),
(4,3,NULL,'Hint 15','Hint for CASE FILE Stage 0005 - \"The Forgotten Permission\"','2026-11-27 18:57:58.657809',-14,'hints',NULL,NULL,'standard'),
(5,3,NULL,'Hint 4','Hint for CASE FILE Stage 0003 - \"Who is Lizard?\"','2026-11-28 01:21:18.779301',0,'hints',NULL,NULL,'standard'),
(6,3,NULL,'Hint 5','Hint for CASE FILE Stage 0003 - \"Who is Lizard?\"','2026-11-28 01:21:23.872841',-6,'hints',NULL,NULL,'standard');
/*!40000 ALTER TABLE `awards` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `brackets`
--

DROP TABLE IF EXISTS `brackets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `brackets` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `type` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `brackets`
--

LOCK TABLES `brackets` WRITE;
/*!40000 ALTER TABLE `brackets` DISABLE KEYS */;
/*!40000 ALTER TABLE `brackets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `challenge_topics`
--

DROP TABLE IF EXISTS `challenge_topics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `challenge_topics` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `challenge_id` int(11) DEFAULT NULL,
  `topic_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `challenge_id` (`challenge_id`),
  KEY `topic_id` (`topic_id`),
  CONSTRAINT `challenge_topics_ibfk_1` FOREIGN KEY (`challenge_id`) REFERENCES `challenges` (`id`) ON DELETE CASCADE,
  CONSTRAINT `challenge_topics_ibfk_2` FOREIGN KEY (`topic_id`) REFERENCES `topics` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `challenge_topics`
--

LOCK TABLES `challenge_topics` WRITE;
/*!40000 ALTER TABLE `challenge_topics` DISABLE KEYS */;
/*!40000 ALTER TABLE `challenge_topics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `challenges`
--

DROP TABLE IF EXISTS `challenges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `challenges` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(80) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `max_attempts` int(11) DEFAULT NULL,
  `value` int(11) DEFAULT NULL,
  `category` varchar(80) DEFAULT NULL,
  `type` varchar(80) DEFAULT NULL,
  `state` varchar(80) NOT NULL,
  `requirements` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`requirements`)),
  `connection_info` text DEFAULT NULL,
  `next_id` int(11) DEFAULT NULL,
  `attribution` text DEFAULT NULL,
  `logic` varchar(80) NOT NULL,
  `initial` int(11) DEFAULT NULL,
  `minimum` int(11) DEFAULT NULL,
  `decay` int(11) DEFAULT NULL,
  `function` varchar(32) DEFAULT NULL,
  `position` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `next_id` (`next_id`),
  CONSTRAINT `challenges_ibfk_1` FOREIGN KEY (`next_id`) REFERENCES `challenges` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `challenges`
--

LOCK TABLES `challenges` WRITE;
/*!40000 ALTER TABLE `challenges` DISABLE KEYS */;
INSERT INTO `challenges` VALUES
(1,'CASE FILE Stage 0001 - \"The Altered ID\"','It\'s Ms. Fluffy Rabbit\'s first day at Nile Technologies.\r\n\r\nShe was hired as an R&D Analyst, replacing someone who left the company under... unfriendly circumstances. But her first day has not gone to plan. When she tries to log in to her brand-new company account, the system refuses her. A notification politely informs her:\r\n\r\n**\"Company policy does not permit more than one credential change within a one-hour window. Please try again later.\"**\r\n\r\nFluffy hasn\'t changed her credentials. She hasn\'t even logged in yet.\r\n\r\nShe calls Support Services. Mr. Joy, checks the records and confirms that a credential change was requested against her account just minutes before she arrived. It was approved. And it wasn\'t her.\r\n\r\nSupport escalates the case to you.\r\n\r\nYou are an investigator with Nile Technologies\' IT Security\r\nDivision (ITSD). Your first job is simple, but it matters:\r\n\r\n*   Someone submitted a photo of Fluffy\'s company ID as part of  the credential change process.\r\n*   That photo is now sitting in front of you.\r\n*   Something about it doesn\'t add up.\r\n\r\n\r\n**YOUR TASK**\r\n\r\nExamine the ID image attached to this case file. It may not be the innocent photo it appears to be.\r\n\r\n**Objective**\r\n*  Inspect the provided image and its metadata.\r\n*  Determine whether it has been modified.\r\n*  Recover any hidden content inside it.\r\n\r\n***Suggested Tools***\r\n* ExifTool: for reading image metadata.\r\n* Steghide: for inspecting and extracting hidden data.\r\n\r\n**Flag Format**\r\nFLAG{...}\r\n\r\n**Note**\r\nHints are available above. The first one is free.',0,15,'Steganography','standard','visible','{\"prerequisites\": [2], \"anonymize\": false}',NULL,3,NULL,'any',NULL,NULL,NULL,'static',0),
(2,'Welcome to Operation: Rabbit!','**--NILE TECHNOLOGIES ΓÇö IT SECURITY DIVISION--**\r\n\r\n **WELCOME, INVESTIGATOR!**\r\n\r\nYou\'ve been assigned to a live case.\r\n\r\nMs. Fluffy Rabbit, a new R&D Analyst at Nile Technologies, arrived for her first day of work only to find that she cannot log in to\r\nher company account. Someone changed her credentials before she even sat down at her desk. She never requested it.\r\n\r\nSupport Services confirmed the change was approved this morning. ITSD has flagged the incident as suspicious, and the case is now\r\nin your hands.\r\n\r\nThe investigation will take you through six stages across steganography, cryptography, OSINT, digital forensics, Linux system security, and network analysis. Each stage reveals part of the story and the next.\r\n\r\nSolving this welcome briefing grants you **10 points** as your\r\ninitial investigation budget.\r\n\r\nUse them wisely hints in later stages cost points, and the\r\nfinal scoreboard rewards efficiency.\r\n\r\n**READY TO BEGIN?**\r\n\r\nSubmit the flag below to acknowledge your briefing and receive your funds. Then open **Stage 1: The Altered ID** to start the\r\ninvestigation.\r\n\r\nFLAG{stage_0_investigator_welcome}\r\n\r\nGood luck! The clock is ticking....',0,10,'Introduction','standard','visible',NULL,NULL,1,NULL,'any',NULL,NULL,NULL,'static',0),
(3,'CASE FILE Stage 0002 - The Lizard Cipher','The ID image was hiding something after all!\r\n\r\nEmbedded inside it was a message, and inside that message was a name:\r\n\r\n**Leopold Lizard.**\r\n\r\nMr. Lizard works at Nile Technologies. He was present during Fluffy\'s onboarding and helped introduce her to the company\'s systems. Whether that means anything yet, you don\'t know. But it puts him on the list.\r\n\r\nThe hidden message also left behind a second string. A block of letters and numbers that doesn\'t read as plain English. Lizard didn\'t leave it there by accident. He wanted someone to find it. He also wanted that someone to work for it.\r\n\r\n**YOUR TASK**\r\n\r\nDecode the attached message. Recover what Lizard was hiding.\r\n\r\n**Objective**\r\n* Examine the provided encoded message.\r\n* Identify the encoding used.\r\n* Decode it, then reverse the classical cipher protecting it.\r\n* Extract the flag.\r\n\r\n**Suggested Tools**\r\n* CyberChef  - a browser-based decoding tool. No install needed.\r\n* Python 3  -  if you prefer to script the decode.\r\n\r\n**Flag Format**\r\nFLAG{...}\r\n\r\n**Note**\r\nHints are available above.',0,20,'Cryptography','standard','visible','{\"prerequisites\": [1, 2], \"anonymize\": false}',NULL,4,NULL,'any',NULL,NULL,NULL,'static',0),
(4,'CASE FILE Stage 0003 - \"Who is Lizard?\"','Leopold Lizard keeps appearing.\r\n\r\nHe works at Nile Technologies. He was present during Fluffy\'s onboarding. He helped introduce her to the company\'s systems. And\r\nhe had access to the accounts and records that made the credential change possible.\r\n\r\nNone of it proves anything on its own. But it\'s enough to make him a person of interest.\r\n\r\nNow you need to know who he actually is. What\'s his role? What projects has he worked on? What\'s his relationship with Fluffy? Is there a reason for him to want her account?\r\n\r\nThe company maintains an internal employee portal. Profiles, project listings, onboarding records, and more,  all in one place. It\'s not elegant, but it\'s what you have. \r\n\r\n**YOUR TASK**\r\n\r\nInvestigate the company intranet. Identify Lizard, his role, his history, and any records tied to him.\r\n\r\n**Objective**\r\nBrowse the company intranet portal.\r\nLocate Lizard\'s employee profile.\r\nCorrelate his profile, project history, and connections to Fluffy.\r\nFind the hidden record that reveals the flag.\r\n\r\n**Suggested Tools**\r\n A web browser.\r\n\r\n**Intranet URL**\r\nhttp://<ubuntu-ip>:8080\r\n\r\n**Flag Format**\r\nFLAG{...}\r\n\r\n**Note**\r\nHints are available above.',0,25,'OSINT / Reconnaissance','standard','visible','{\"prerequisites\": [1, 2, 3], \"anonymize\": false}',NULL,5,NULL,'any',NULL,NULL,NULL,'static',0),
(5,'CASE FILE Stage 0004 - \"The Onboarding Evidence\"','You\'ve confirmed it. Leopold Lizard downloaded a copy of Fluffy Rabbit\'s identification document during her onboarding session.\r\n\r\nBut \"Lizard did it\" isn\'t enough for a case file. You need evidence. Timestamps. A trail. Proof that holds up under review.\r\n\r\nThe forensics team pulled a snapshot of the onboarding portal for the relevant period. Three pieces of evidence landed on your desk:\r\n\r\n*    A file access record\r\n*    An authentication log\r\n*    Case notes from the forensics team\r\n\r\nCross-reference them. Find the trail. Build the case.\r\n\r\n**YOUR TASK**\r\n\r\nAnalyze the evidence and answer:\r\n\r\n* Which user downloaded the target file?\r\n* What was the filename?\r\n* At what exact UTC timestamp did the download occur?\r\n* What is the associated case identifier?**\r\n\r\n**Objective**\r\n* Examine the CSV, log, and case notes.\r\n* Correlate the events across sources to build a timeline.\r\n* Identify the responsible user, the target file, the timestamp, and the case identifier.\r\n* Assemble the findings into the flag.\r\n\r\n**Suggested Tools**\r\n* Any text editor or spreadsheet tool.\r\n* Command-line utilities.\r\n\r\n**Evidence Files**\r\nDownload from the links below.\r\n\r\n**Flag Format**\r\nFLAG{[username]_[file_keyword]_[timestamp]_[case_id]}\r\n\r\n**Note**\r\nHints are available above.',0,30,'Digital Forensics ','standard','visible','{\"prerequisites\": [1, 2, 3, 4], \"anonymize\": false}',NULL,NULL,NULL,'any',NULL,NULL,NULL,'static',0),
(6,'CASE FILE Stage 0005 - \"The Forgotten Permission\"','Lizard downloaded the ID. That part is confirmed.\r\n\r\nBut how did he still have access?\r\n\r\nHis account was active. His login worked. But this was an onboarding record. Those live behind restricted project storage. Lizard wasn\'t part of the current onboarding team. He shouldn\'t have been able to reach it. \r\nDigging through the HR system, you find it. Lizard used to be on a project called \"legacy_proj.\" That project ended six months ago. But nobody removed him from its group. \r\n\r\nThe access was never revoked. And that stale membership is what let him walk straight into the onboarding evidence.\r\n\r\nThe onboarding server is still running. You\'ve been given SSH access as a low-privilege investigator account. Find out how far Lizard\'s leftover privileges actually reach.\r\n\r\n**YOUR TASK**\r\n\r\nSSH into the challenge container. Investigate Lizard\'s access,\r\nidentify the stale group membership, and use it to read the\r\nrestricted onboarding evidence file.\r\n\r\n**Objective**\r\n* Log in as the investigator.\r\n* Examine what sudo permissions you have.\r\n* Determine how to act as Lizard.\r\n* Identify the legacy_proj group and its files.\r\n* Read the restricted onboarding evidence.\r\n* Extract the flag.\r\n\r\n**SSH Access**\r\nHost:     192.168.188.128\r\nPort:     2222\r\nUser:     investigator\r\nPassword: investigator123\r\n\r\nCommand:\r\nssh investigator@192.168.188.128 -p 2222\r\n\r\n**Suggested Tools**\r\n* SSH client\r\n* Linux terminal / Bash\r\n\r\n**Flag Format**\r\nFLAG{...}\r\n\r\n**Note**\r\nHints are available above.',0,35,'Linux / System Security','standard','visible','{\"prerequisites\": [1, 2, 3, 4, 5], \"anonymize\": false}','ssh inestigator@<ubuntu-ip> -p 2222   , Password: investigator123',7,NULL,'any',NULL,NULL,NULL,'static',0),
(7,'CASE FILE Stage 0006 - \"The Final Trace\"','Lizard\'s access has been confirmed. The stale group membership has been documented. The onboarding evidence was downloaded. But there\'s one question the case file can\'t answer yet:\r\n\r\n**Where did the data go?**\r\n\r\nYou have Lizard\'s trail up to the point of download. What you don\'t have is what happened after. Somewhere between the download and now, Fluffy\'s ID left the company. If you can trace the outbound transfer, you can link the data to its destination and close the case.\r\n\r\nITSD pulled a network capture from the server Rabbit\'s account had access to, covering the exact window in which the credential change occurred. Somewhere in that capture is the transaction you need.\r\n\r\n**YOUR TASK**\r\n\r\n**Analyze the packet capture. Identify:**\r\n\r\n* The suspicious network conversation.\r\n* The application-level transfer identifier.\r\n* The transferred filename.\r\n* The intended destination.\r\n\r\n**Objective**\r\n* Open the capture in Wireshark.\r\n* Review conversations and TCP traffic.\r\n* Identify the suspicious destination and service.\r\n* Follow the TCP stream to inspect application data.\r\n* Record the requested values.\r\n* Assemble the findings into the flag.\r\n\r\n**Suggested Tools**\r\nWireshark\r\n\r\n**Evidence File**\r\nDownload rabbit_traffic.pcap from the link below.\r\n\r\n**Flag Format**\r\nFLAG{...}\r\n\r\n**Note**\r\nHints are available above.\r\n\r\n**Safety**\r\nThis capture contains synthetic, offline-generated training traffic. It does not represent a real incident and does not require external network access.',0,45,'Networking','standard','visible','{\"prerequisites\": [1, 2, 3, 4, 5, 6], \"anonymize\": false}',NULL,NULL,NULL,'any',NULL,NULL,NULL,'static',0);
/*!40000 ALTER TABLE `challenges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comments`
--

DROP TABLE IF EXISTS `comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `comments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(80) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `date` datetime(6) DEFAULT NULL,
  `author_id` int(11) DEFAULT NULL,
  `challenge_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `page_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `author_id` (`author_id`),
  KEY `challenge_id` (`challenge_id`),
  KEY `page_id` (`page_id`),
  KEY `team_id` (`team_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `comments_ibfk_1` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `comments_ibfk_2` FOREIGN KEY (`challenge_id`) REFERENCES `challenges` (`id`) ON DELETE CASCADE,
  CONSTRAINT `comments_ibfk_3` FOREIGN KEY (`page_id`) REFERENCES `pages` (`id`) ON DELETE CASCADE,
  CONSTRAINT `comments_ibfk_4` FOREIGN KEY (`team_id`) REFERENCES `teams` (`id`) ON DELETE CASCADE,
  CONSTRAINT `comments_ibfk_5` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comments`
--

LOCK TABLES `comments` WRITE;
/*!40000 ALTER TABLE `comments` DISABLE KEYS */;
/*!40000 ALTER TABLE `comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `config` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `key` text DEFAULT NULL,
  `value` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES
(1,'ctf_version','3.8.8'),
(2,'dynamic_challenges_alembic_version','93284ed9c099'),
(3,'ctf_name','Operation Rabbit'),
(4,'ctf_description','Credential Alteration Investigation'),
(5,'user_mode','users'),
(6,'ctf_theme','core'),
(7,'theme_header','<style id=\"theme-color\">\r\n:root {--theme-color: #0C1487;}\r\n.navbar{background-color: var(--theme-color) !important;}\r\n.jumbotron{background-color: var(--theme-color) !important;}\r\n</style>\r\n'),
(8,'start',''),
(9,'end',''),
(10,'freeze',NULL),
(11,'challenge_visibility','public'),
(12,'registration_visibility','public'),
(13,'score_visibility','public'),
(14,'account_visibility','public'),
(15,'verify_emails','false'),
(16,'social_shares','true'),
(17,'team_size',''),
(18,'mail_server',NULL),
(19,'mail_port',NULL),
(20,'mail_tls',NULL),
(21,'mail_ssl',NULL),
(22,'mail_username',NULL),
(23,'mail_password',NULL),
(24,'mail_useauth',NULL),
(25,'setup','1'),
(26,'version_latest','https://github.com/CTFd/CTFd/releases/tag/3.8.9'),
(27,'next_update_check','1795875558'),
(28,'ctf_logo','a5b6f76f2fda923833985d68fb9f25cf/L1_Edited_Edited.png'),
(29,'theme_footer',''),
(30,'theme_settings','');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dynamic_challenge`
--

DROP TABLE IF EXISTS `dynamic_challenge`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `dynamic_challenge` (
  `id` int(11) NOT NULL,
  `dynamic_initial` int(11) DEFAULT NULL,
  `dynamic_minimum` int(11) DEFAULT NULL,
  `dynamic_decay` int(11) DEFAULT NULL,
  `dynamic_function` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `dynamic_challenge_ibfk_1` FOREIGN KEY (`id`) REFERENCES `challenges` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dynamic_challenge`
--

LOCK TABLES `dynamic_challenge` WRITE;
/*!40000 ALTER TABLE `dynamic_challenge` DISABLE KEYS */;
/*!40000 ALTER TABLE `dynamic_challenge` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `field_entries`
--

DROP TABLE IF EXISTS `field_entries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `field_entries` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(80) DEFAULT NULL,
  `value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`value`)),
  `field_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `field_id` (`field_id`),
  KEY `team_id` (`team_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `field_entries_ibfk_1` FOREIGN KEY (`field_id`) REFERENCES `fields` (`id`) ON DELETE CASCADE,
  CONSTRAINT `field_entries_ibfk_2` FOREIGN KEY (`team_id`) REFERENCES `teams` (`id`) ON DELETE CASCADE,
  CONSTRAINT `field_entries_ibfk_3` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `field_entries`
--

LOCK TABLES `field_entries` WRITE;
/*!40000 ALTER TABLE `field_entries` DISABLE KEYS */;
/*!40000 ALTER TABLE `field_entries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fields`
--

DROP TABLE IF EXISTS `fields`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fields` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` text DEFAULT NULL,
  `type` varchar(80) DEFAULT NULL,
  `field_type` varchar(80) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `required` tinyint(1) DEFAULT NULL,
  `public` tinyint(1) DEFAULT NULL,
  `editable` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fields`
--

LOCK TABLES `fields` WRITE;
/*!40000 ALTER TABLE `fields` DISABLE KEYS */;
/*!40000 ALTER TABLE `fields` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `files`
--

DROP TABLE IF EXISTS `files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `files` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(80) DEFAULT NULL,
  `location` text DEFAULT NULL,
  `challenge_id` int(11) DEFAULT NULL,
  `page_id` int(11) DEFAULT NULL,
  `sha1sum` varchar(40) DEFAULT NULL,
  `solution_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `page_id` (`page_id`),
  KEY `files_ibfk_1` (`challenge_id`),
  KEY `solution_id` (`solution_id`),
  CONSTRAINT `files_ibfk_1` FOREIGN KEY (`challenge_id`) REFERENCES `challenges` (`id`) ON DELETE CASCADE,
  CONSTRAINT `files_ibfk_2` FOREIGN KEY (`page_id`) REFERENCES `pages` (`id`),
  CONSTRAINT `files_ibfk_3` FOREIGN KEY (`solution_id`) REFERENCES `solutions` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `files`
--

LOCK TABLES `files` WRITE;
/*!40000 ALTER TABLE `files` DISABLE KEYS */;
INSERT INTO `files` VALUES
(16,'standard','a5b6f76f2fda923833985d68fb9f25cf/L1_Edited_Edited.png',NULL,NULL,'8e64a9779c9f032e6701f395b28665f44fa93dd7',NULL),
(17,'challenge','b75bd7ba83ffd49d99b5a093ca466476/rabbit_id.jpg',1,NULL,'1abedf277558c945565367e132b81ff72f10560c',NULL),
(18,'challenge','c3ca5783772f48ee9e4bf80e8ba06197/encoded_message.txt',3,NULL,'5df08a1befea74b858134d0393fd2557882f84cb',NULL),
(19,'challenge','28b9925dc311adf1aa5fbaa205ae3316/employees.html',4,NULL,'1ad1cbd17f0381cb7f13e3809f48005ec8ddd121',NULL),
(20,'challenge','0eab58103a0ca6a4cee475f303fbca18/index.html',4,NULL,'d03852e700e6135cd170fa94989c42728375ad73',NULL),
(21,'challenge','f1b84f4778596e52b360149e3ffa84c9/lizard.html',4,NULL,'ea572004ae7b61de65c17f0b55fdc43de0cff4b2',NULL),
(22,'challenge','e65d2421d5ffb210ea5a02d9249f0520/onboarding.html',4,NULL,'c06b87d8f6dbc6e205850e5a782a093cff256646',NULL),
(23,'challenge','b0a99e4afb15ed9a9de7079eae91bffe/projects.html',4,NULL,'9a6a9b3220c0fbaf335e493545f3820c6b2262e7',NULL),
(24,'challenge','9ae0a700335a0b21767aa9353620a3ee/rabbit.html',4,NULL,'56d23eada36167e7ed47824541815a91e64f8939',NULL),
(25,'challenge','ec9b45a79dc50f881c8c7a71d7c46404/style.css',4,NULL,'1b9cb542c44caddb26b9f3becf3e8734468ec1f1',NULL),
(26,'challenge','cf1c4cafd2037f6ebf64df4234e611ab/LZ-042.html',4,NULL,'544f9fa4070e625ab08f8364f05aeac9a4b6256a',NULL),
(27,'challenge','254e8810665c87d475ee9e235816cf55/file_access.csv',5,NULL,'b5f43cdef5a51ca049528cadfa8e027f9fda79da',NULL),
(28,'challenge','c24b98c92202b5243626d777e5c0b861/case_notes.txt',5,NULL,'8fdcec2ac41a402cd36fd9ba57e8f160c853bccd',NULL),
(29,'challenge','9bc35bdaaca6fe7944d246ab288605e9/authentication.log',5,NULL,'e7c27b2a3f5983946cbb7bab447d924db23ab985',NULL),
(30,'challenge','943eee00924c708c39413cafdbcdfdd8/SHA256SUMS.json',5,NULL,'d7315f50a2c75afe2076fa00c010d53705913436',NULL),
(32,'challenge','abea47051b63069136722093c40a6dcd/rabbit_traffic1.pcap',7,NULL,'1fdf372333b646cb67789802e651445a11d3a069',NULL);
/*!40000 ALTER TABLE `files` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flags`
--

DROP TABLE IF EXISTS `flags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `flags` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `challenge_id` int(11) DEFAULT NULL,
  `type` varchar(80) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `data` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `flags_ibfk_1` (`challenge_id`),
  CONSTRAINT `flags_ibfk_1` FOREIGN KEY (`challenge_id`) REFERENCES `challenges` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flags`
--

LOCK TABLES `flags` WRITE;
/*!40000 ALTER TABLE `flags` DISABLE KEYS */;
INSERT INTO `flags` VALUES
(1,1,'static','FLAG{St3g4n0gr4phy_1s_Fun}',''),
(2,2,'static','FLAG{stage_0_investigator_welcome}',''),
(3,3,'static','FLAG{liz4rd_c1ph3r}',''),
(4,4,'static','FLAG{lz_042_0n_b0ard1ng}',''),
(5,5,'static','FLAG{l1z4rd_r4bb1t_1d_2026-08-01T09:42:18Z_CASE-ONB-2048}',''),
(6,7,'static','FLAG{XFER-6F2A-ONB2048_rabbit_id.jpg_fish@badcomp.com}',''),
(7,6,'static','FLAG{stale_gr0up_m3mb3rsh1p}','');
/*!40000 ALTER TABLE `flags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hints`
--

DROP TABLE IF EXISTS `hints`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hints` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(80) DEFAULT NULL,
  `challenge_id` int(11) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `cost` int(11) DEFAULT NULL,
  `requirements` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`requirements`)),
  `title` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `hints_ibfk_1` (`challenge_id`),
  CONSTRAINT `hints_ibfk_1` FOREIGN KEY (`challenge_id`) REFERENCES `challenges` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hints`
--

LOCK TABLES `hints` WRITE;
/*!40000 ALTER TABLE `hints` DISABLE KEYS */;
INSERT INTO `hints` VALUES
(1,'standard',1,'**Inspect the file before assuming it is an ordinary photograph**',0,'{\"prerequisites\": []}','Hint 1 (No deduction)'),
(2,'standard',1,'**Look for tools designed to detect hidden data in files. Try using Steghide to inspect the image.**',2,'{\"prerequisites\": [1]}','Hint 2 (-2 points)'),
(3,'standard',1,'**The extraction password is related to the scenario. Try rabbit.**',6,'{\"prerequisites\": [1, 2]}','Hint 3 (-6 points)'),
(4,'standard',4,'Start by investigating information about Lizard in the employee directory.\n\n',0,'{\"prerequisites\": []}','Hint 1 (No deduction)'),
(5,'standard',4,'Investigate project and employee relationships. Look for links between Lizard, Rabbit, and past projects.\n',6,'{\"prerequisites\": [4]}','Hint 2 (-6)'),
(6,'standard',4,'Look for Rabbit\'s first working day and system introduction. Lizard\'s employee ID will lead you to a hidden record page.',10,'{\"prerequisites\": [4, 5]}','Hint 3 (-10)'),
(7,'standard',3,'The message uses a common text encoding.\n',0,'{\"prerequisites\": []}','Hint 1 (No deduction)'),
(8,'standard',3,'CyberChef contains a Base64 decode operation.\n',4,'{\"prerequisites\": [7]}','Hint 2 (-4)'),
(9,'standard',3,' After decoding, try a classical Caesar shift.',8,'{\"prerequisites\": [7, 8]}','Hint 3 (-8)'),
(10,'standard',5,'Start with file_access.csv and locate the row containing rabbit_id.jpg.\n',0,'{\"prerequisites\": []}','Hint 1 (No deductions)'),
(11,'standard',5,'Check the user, action, timestamp, and case_id in that row.\n',8,'{\"prerequisites\": [10]}','Hint 2 (-8)'),
(12,'standard',5,'Cross-check the timestamp and user in authentication.log.',12,'{\"prerequisites\": [10, 11]}','Hint 3 (-12)'),
(13,'standard',6,'You are logging into a seperate challege box',0,'{\"prerequisites\": []}','Hint 1 (No deduction)'),
(14,'standard',6,'Linux groups can provide access to files and directories. Check the investigator account\'s sudo permissions.\n',10,'{\"prerequisites\": [13]}','Hint 2 (-10)'),
(15,'standard',6,'Look for a group related to an older project. Use sudo -u lizard to run commands as Lizard and search for files owned by that group.',14,'{\"prerequisites\": [13, 14]}',' Hint 3 (-14)'),
(16,'standard',7,'Start by checking the conversations and endpoints in Wireshark.\n',0,'{\"prerequisites\": []}','Hint 1 (No deduction)'),
(17,'standard',7,'Look for the TCP session involving the unusual external test-network address and port 8088.\n',12,'{\"prerequisites\": [16]}','Hint 2 (-12)'),
(18,'standard',7,'Select a packet from that conversation, then use Follow > TCP Stream. Inspect the HTTP-like request headers and body for the transfer evidence.',16,'{\"prerequisites\": [16, 17]}',' Hint 3 (-16)');
/*!40000 ALTER TABLE `hints` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text DEFAULT NULL,
  `content` text DEFAULT NULL,
  `date` datetime(6) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `team_id` (`team_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`team_id`) REFERENCES `teams` (`id`),
  CONSTRAINT `notifications_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pages`
--

DROP TABLE IF EXISTS `pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(80) DEFAULT NULL,
  `route` varchar(128) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `draft` tinyint(1) DEFAULT NULL,
  `hidden` tinyint(1) DEFAULT NULL,
  `auth_required` tinyint(1) DEFAULT NULL,
  `format` varchar(80) DEFAULT NULL,
  `link_target` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `route` (`route`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pages`
--

LOCK TABLES `pages` WRITE;
/*!40000 ALTER TABLE `pages` DISABLE KEYS */;
INSERT INTO `pages` VALUES
(1,'Operation Rabbit','index','<div class=\"row\">\n    <div class=\"col-md-6 offset-md-3\">\n        <img class=\"w-100 mx-auto d-block\" style=\"max-width: 500px;padding: 50px;padding-top: 14vh;\" src=\"/themes/core/static/img/logo.png?d=8e4e5dcb\" />\n        <h3 class=\"text-center\">\n            <p>A cool CTF platform from <a href=\"https://ctfd.io\">ctfd.io</a></p>\n            <p>Follow us on social media:</p>\n            <a href=\"https://twitter.com/ctfdio\"><i class=\"fab fa-twitter fa-2x\" aria-hidden=\"true\"></i></a>&nbsp;\n            <a href=\"https://facebook.com/ctfdio\"><i class=\"fab fa-facebook fa-2x\" aria-hidden=\"true\"></i></a>&nbsp;\n            <a href=\"https://github.com/ctfd\"><i class=\"fab fa-github fa-2x\" aria-hidden=\"true\"></i></a>\n        </h3>\n        <br>\n        <h4 class=\"text-center\">\n            <a href=\"admin\">Click here</a> to login and setup your CTF\n        </h4>\n    </div>\n</div>',0,NULL,NULL,'markdown',NULL);
/*!40000 ALTER TABLE `pages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ratings`
--

DROP TABLE IF EXISTS `ratings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ratings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `challenge_id` int(11) DEFAULT NULL,
  `value` int(11) DEFAULT NULL,
  `review` varchar(2000) DEFAULT NULL,
  `date` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`,`challenge_id`),
  KEY `challenge_id` (`challenge_id`),
  CONSTRAINT `ratings_ibfk_1` FOREIGN KEY (`challenge_id`) REFERENCES `challenges` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ratings_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ratings`
--

LOCK TABLES `ratings` WRITE;
/*!40000 ALTER TABLE `ratings` DISABLE KEYS */;
/*!40000 ALTER TABLE `ratings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `solutions`
--

DROP TABLE IF EXISTS `solutions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `solutions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `challenge_id` int(11) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `state` varchar(80) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `challenge_id` (`challenge_id`),
  CONSTRAINT `solutions_ibfk_1` FOREIGN KEY (`challenge_id`) REFERENCES `challenges` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `solutions`
--

LOCK TABLES `solutions` WRITE;
/*!40000 ALTER TABLE `solutions` DISABLE KEYS */;
/*!40000 ALTER TABLE `solutions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `solves`
--

DROP TABLE IF EXISTS `solves`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `solves` (
  `id` int(11) NOT NULL,
  `challenge_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `challenge_id` (`challenge_id`,`team_id`),
  UNIQUE KEY `challenge_id_2` (`challenge_id`,`user_id`),
  KEY `team_id` (`team_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `solves_ibfk_1` FOREIGN KEY (`challenge_id`) REFERENCES `challenges` (`id`) ON DELETE CASCADE,
  CONSTRAINT `solves_ibfk_2` FOREIGN KEY (`id`) REFERENCES `submissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `solves_ibfk_3` FOREIGN KEY (`team_id`) REFERENCES `teams` (`id`) ON DELETE CASCADE,
  CONSTRAINT `solves_ibfk_4` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `solves`
--

LOCK TABLES `solves` WRITE;
/*!40000 ALTER TABLE `solves` DISABLE KEYS */;
INSERT INTO `solves` VALUES
(1,2,3,NULL),
(2,1,3,NULL),
(4,3,3,NULL),
(5,4,3,NULL),
(7,5,3,NULL),
(8,6,3,NULL),
(9,7,3,NULL);
/*!40000 ALTER TABLE `solves` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `submissions`
--

DROP TABLE IF EXISTS `submissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `submissions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `challenge_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `ip` varchar(46) DEFAULT NULL,
  `provided` text DEFAULT NULL,
  `type` varchar(32) DEFAULT NULL,
  `date` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `challenge_id` (`challenge_id`),
  KEY `team_id` (`team_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `submissions_ibfk_1` FOREIGN KEY (`challenge_id`) REFERENCES `challenges` (`id`) ON DELETE CASCADE,
  CONSTRAINT `submissions_ibfk_2` FOREIGN KEY (`team_id`) REFERENCES `teams` (`id`) ON DELETE CASCADE,
  CONSTRAINT `submissions_ibfk_3` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `submissions`
--

LOCK TABLES `submissions` WRITE;
/*!40000 ALTER TABLE `submissions` DISABLE KEYS */;
INSERT INTO `submissions` VALUES
(1,2,3,NULL,'172.18.0.1','FLAG{stgae_0_inestigator_welcome}','correct','2026-10-11 06:50:48.325849'),
(2,1,3,NULL,'192.168.188.130','FLAG{St3g4n0gr4phy_1s_Fun}','correct','2026-11-27 18:49:19.004047'),
(3,3,3,NULL,'192.168.188.130','flag{liz4rd_c1ph3r}','incorrect','2026-11-27 18:50:40.608246'),
(4,3,3,NULL,'192.168.188.130','FLAG{liz4rd_c1ph3r}','correct','2026-11-27 18:51:12.035306'),
(5,4,3,NULL,'192.168.188.130','FLAG{lz_042_0n_b0ard1ng}','correct','2026-11-27 18:52:42.198517'),
(6,5,3,NULL,'192.168.188.130','FLAG{liz4rd_r4bb1t_1d_2026-08-01T09:42:18Z_CASE-ONB-2048}','incorrect','2026-11-27 18:54:41.942802'),
(7,5,3,NULL,'192.168.188.130','FLAG{l1z4rd_r4bb1t_1d_2026-08-01T09:42:18Z_CASE-ONB-2048}','correct','2026-11-27 18:54:59.767261'),
(8,6,3,NULL,'192.168.188.130','FLAG{stale_gr0up_m3mb3rsh1p}','correct','2026-11-27 19:02:22.382651'),
(9,7,3,NULL,'192.168.188.130','FLAG{XFER-6F2A-ONB2048_rabbit_id.jpg_fish@badcomp.com}','correct','2026-11-28 00:45:10.560485');
/*!40000 ALTER TABLE `submissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tags`
--

DROP TABLE IF EXISTS `tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tags` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `challenge_id` int(11) DEFAULT NULL,
  `value` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tags_ibfk_1` (`challenge_id`),
  CONSTRAINT `tags_ibfk_1` FOREIGN KEY (`challenge_id`) REFERENCES `challenges` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tags`
--

LOCK TABLES `tags` WRITE;
/*!40000 ALTER TABLE `tags` DISABLE KEYS */;
/*!40000 ALTER TABLE `tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teams`
--

DROP TABLE IF EXISTS `teams`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `teams` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `oauth_id` int(11) DEFAULT NULL,
  `name` varchar(128) DEFAULT NULL,
  `email` varchar(128) DEFAULT NULL,
  `password` varchar(128) DEFAULT NULL,
  `secret` varchar(128) DEFAULT NULL,
  `website` varchar(128) DEFAULT NULL,
  `affiliation` varchar(128) DEFAULT NULL,
  `country` varchar(32) DEFAULT NULL,
  `hidden` tinyint(1) DEFAULT NULL,
  `banned` tinyint(1) DEFAULT NULL,
  `created` datetime(6) DEFAULT NULL,
  `captain_id` int(11) DEFAULT NULL,
  `bracket_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `id` (`id`,`oauth_id`),
  UNIQUE KEY `oauth_id` (`oauth_id`),
  KEY `team_captain_id` (`captain_id`),
  KEY `bracket_id` (`bracket_id`),
  CONSTRAINT `team_captain_id` FOREIGN KEY (`captain_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `teams_ibfk_1` FOREIGN KEY (`bracket_id`) REFERENCES `brackets` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teams`
--

LOCK TABLES `teams` WRITE;
/*!40000 ALTER TABLE `teams` DISABLE KEYS */;
/*!40000 ALTER TABLE `teams` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tokens`
--

DROP TABLE IF EXISTS `tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tokens` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(32) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `created` datetime(6) DEFAULT NULL,
  `expiration` datetime(6) DEFAULT NULL,
  `value` varchar(128) DEFAULT NULL,
  `description` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `value` (`value`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `tokens_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tokens`
--

LOCK TABLES `tokens` WRITE;
/*!40000 ALTER TABLE `tokens` DISABLE KEYS */;
INSERT INTO `tokens` VALUES
(1,'user',2,'2026-10-11 07:57:08.938914','2026-11-10 07:57:08.938945','ctfd_80a1c3aeed204cedab567a6d542f8a5ff1d112eb57575a38b8d3fc93dabe05ff',NULL),
(2,'user',2,'2026-10-11 08:02:04.242019','2026-11-10 08:02:04.242032','ctfd_6b73c699bb04f7c63db2de51b25480964bfaee2abdc824c6349a22c8513dec46',NULL);
/*!40000 ALTER TABLE `tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `topics`
--

DROP TABLE IF EXISTS `topics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `topics` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `value` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `value` (`value`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `topics`
--

LOCK TABLES `topics` WRITE;
/*!40000 ALTER TABLE `topics` DISABLE KEYS */;
/*!40000 ALTER TABLE `topics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tracking`
--

DROP TABLE IF EXISTS `tracking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tracking` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(32) DEFAULT NULL,
  `ip` varchar(46) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `date` datetime(6) DEFAULT NULL,
  `target` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tracking_ibfk_1` (`user_id`),
  CONSTRAINT `tracking_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tracking`
--

LOCK TABLES `tracking` WRITE;
/*!40000 ALTER TABLE `tracking` DISABLE KEYS */;
INSERT INTO `tracking` VALUES
(1,NULL,'172.20.0.1',1,'2026-10-10 21:44:25.248692',NULL),
(2,NULL,'172.20.0.1',2,'2026-10-10 16:48:58.228334',NULL),
(3,NULL,'172.20.0.1',3,'2026-10-10 17:59:43.955712',NULL),
(4,'challenges.open','172.20.0.1',3,'2026-10-10 17:02:30.716555',1),
(5,NULL,'172.18.0.1',3,'2026-10-11 08:28:00.043305',NULL),
(6,NULL,'172.18.0.1',1,'2026-10-11 10:03:13.926207',NULL),
(7,'challenges.open','172.18.0.1',3,'2026-10-11 06:50:21.430126',2),
(8,NULL,'192.168.188.130',3,'2026-11-28 01:21:23.843724',NULL),
(9,NULL,'172.19.0.1',1,'2026-11-28 02:08:32.292311',NULL),
(10,'challenges.open','192.168.188.130',3,'2026-11-27 18:49:27.849520',3),
(11,'challenges.open','192.168.188.130',3,'2026-11-27 18:51:16.285400',4),
(12,'challenges.open','192.168.188.130',3,'2026-11-27 18:52:51.334823',5),
(13,'challenges.open','192.168.188.130',3,'2026-11-27 18:55:09.017825',6),
(14,'challenges.open','192.168.188.130',3,'2026-11-27 19:02:31.902808',7);
/*!40000 ALTER TABLE `tracking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `unlocks`
--

DROP TABLE IF EXISTS `unlocks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `unlocks` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `target` int(11) DEFAULT NULL,
  `date` datetime(6) DEFAULT NULL,
  `type` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `unlocks_ibfk_1` (`team_id`),
  KEY `unlocks_ibfk_2` (`user_id`),
  CONSTRAINT `unlocks_ibfk_1` FOREIGN KEY (`team_id`) REFERENCES `teams` (`id`) ON DELETE CASCADE,
  CONSTRAINT `unlocks_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `unlocks`
--

LOCK TABLES `unlocks` WRITE;
/*!40000 ALTER TABLE `unlocks` DISABLE KEYS */;
INSERT INTO `unlocks` VALUES
(1,3,NULL,1,'2026-10-10 17:02:50.704132','hints'),
(2,3,NULL,13,'2026-11-27 18:57:23.812653','hints'),
(3,3,NULL,14,'2026-11-27 18:57:28.828877','hints'),
(4,3,NULL,15,'2026-11-27 18:57:58.658631','hints'),
(5,3,NULL,4,'2026-11-28 01:21:18.782623','hints'),
(6,3,NULL,5,'2026-11-28 01:21:23.873954','hints');
/*!40000 ALTER TABLE `unlocks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `oauth_id` int(11) DEFAULT NULL,
  `name` varchar(128) DEFAULT NULL,
  `password` varchar(128) DEFAULT NULL,
  `email` varchar(128) DEFAULT NULL,
  `type` varchar(80) DEFAULT NULL,
  `secret` varchar(128) DEFAULT NULL,
  `website` varchar(128) DEFAULT NULL,
  `affiliation` varchar(128) DEFAULT NULL,
  `country` varchar(32) DEFAULT NULL,
  `hidden` tinyint(1) DEFAULT NULL,
  `banned` tinyint(1) DEFAULT NULL,
  `verified` tinyint(1) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `created` datetime(6) DEFAULT NULL,
  `language` varchar(32) DEFAULT NULL,
  `bracket_id` int(11) DEFAULT NULL,
  `change_password` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `id` (`id`,`oauth_id`),
  UNIQUE KEY `oauth_id` (`oauth_id`),
  KEY `team_id` (`team_id`),
  KEY `bracket_id` (`bracket_id`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`team_id`) REFERENCES `teams` (`id`),
  CONSTRAINT `users_ibfk_2` FOREIGN KEY (`bracket_id`) REFERENCES `brackets` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES
(1,NULL,'ITSecdevteam','$bcrypt-sha256$v=2,t=2b,r=12$fJ2vIn2Zj.G7czhZGoU6se$WChCMDxyRgZ6AcBczadbX8juryAgryq','kasu74444@my.sliit.lk','admin',NULL,NULL,NULL,NULL,1,0,0,NULL,'2026-10-10 15:09:36.071900',NULL,NULL,0),
(2,NULL,'Kas','$bcrypt-sha256$v=2,t=2b,r=12$IfHCRJlwaNlpbNBtRJFJIe$vwuWXG3BfviOHPEpqdwQw8GxUYgTCFW','kas@gmail.com','user',NULL,NULL,NULL,NULL,0,0,0,NULL,'2026-10-10 16:47:15.637020',NULL,NULL,0),
(3,NULL,'player1','$bcrypt-sha256$v=2,t=2b,r=12$5pLH9ToUAOYVbD7gmJLpG.$SauD5LShe4jLVAYhy2DOtm1Tr6kVN2e','player1@gmail.com','user',NULL,NULL,NULL,NULL,0,0,0,NULL,'2026-10-10 16:59:18.410332',NULL,NULL,0);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-28  2:28:15
