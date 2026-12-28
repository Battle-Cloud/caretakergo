-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: caretaker_go
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.6

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `acc_accounts`
--

DROP TABLE IF EXISTS `acc_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acc_accounts` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slogan` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `palette` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'battle',
  `color_primary` char(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#0D98FF',
  `color_nav` char(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#000000',
  `color_soft` char(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#F4F7FB',
  `phone` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `town` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `plan` enum('free','premium') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'free',
  `plan_status` enum('active','trial','past_due','lapsed','comped') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `trial_ends_at` datetime DEFAULT NULL,
  `comped_until` date DEFAULT NULL,
  `premium_since` datetime DEFAULT NULL,
  `status` enum('active','suspended','closed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `suspended_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `onboarding_step` tinyint unsigned NOT NULL DEFAULT '0',
  `invoice_day` tinyint unsigned NOT NULL DEFAULT '1',
  `due_day` tinyint unsigned NOT NULL DEFAULT '5',
  `late_fee_type` enum('none','fixed','percent') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'none',
  `late_fee_value` decimal(10,2) NOT NULL DEFAULT '0.00',
  `late_fee_grace_days` tinyint unsigned NOT NULL DEFAULT '5',
  `water_rate` decimal(10,2) NOT NULL DEFAULT '0.00',
  `mpesa_type` enum('none','paybill','till') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'none',
  `mpesa_number` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mpesa_live` tinyint(1) NOT NULL DEFAULT '0',
  `mpesa_creds` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `receipt_footer` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes_azania` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `last_active_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uuid` (`uuid`),
  UNIQUE KEY `code` (`code`),
  KEY `idx_acc_plan` (`plan`,`plan_status`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acc_accounts`
--

LOCK TABLES `acc_accounts` WRITE;
/*!40000 ALTER TABLE `acc_accounts` DISABLE KEYS */;
INSERT INTO `acc_accounts` VALUES (1,'8eeb4683-7398-4554-b163-f2a3147b242e','MAMA42','Mama Njeri Apartments','Homes you\'ll love coming back to',NULL,'lake','#0E7490','#0B2530','#F1F7F9','+254711000201','njeri@demo.co.ke','Kahawa West, Nairobi','free','lapsed',NULL,NULL,'2026-08-24 16:40:59','active',NULL,3,1,5,'fixed',500.00,5,150.00,'paybill','522533',0,NULL,'Asante kwa kulipa kwa wakati. Questions? Call +254711000201',NULL,'2026-11-24 17:05:52','2026-06-24 16:40:59'),(2,'89a135d9-f208-44b4-a3d4-254173bf6471','KAMA17','Kamau Flats','Simple, clean, secure',NULL,'sunset','#E0592A','#2A1712','#FDF5F0','+254722000301','kamau@demo.co.ke','Ruiru','free','active',NULL,NULL,NULL,'active',NULL,3,1,5,'none',500.00,5,150.00,'paybill',NULL,0,NULL,'Asante kwa kulipa kwa wakati. Questions? Call +254722000301',NULL,'2026-11-25 18:13:36','2026-07-24 16:41:02'),(3,'8a3c841c-cd88-457b-b4db-3552b22f347f','BARA31','Baraka Court','Your home in Kitengela',NULL,'jacaranda','#7C4DBA','#221636','#F7F4FB','+254733000401','grace@demo.co.ke','Kitengela','free','active','2026-11-29 16:41:03',NULL,NULL,'active',NULL,3,1,5,'fixed',500.00,5,150.00,'paybill',NULL,0,NULL,'Asante kwa kulipa kwa wakati. Questions? Call +254733000401',NULL,'2026-11-25 18:02:58','2026-09-24 16:41:03'),(4,'e2996bab-4578-4774-ab98-d9daa5221c71','GARD77','Gardenia Heights','Ground Zero','a4/brand/2026/12/f208c3fc1e31170ef24b.png','battle','#0D98FF','#000000','#F4F7FB','+254728801881','fantana.frank@gmail.com','Mirema','premium','comped',NULL,'2027-12-31',NULL,'active',NULL,3,1,5,'none',0.00,5,200.00,'none',NULL,0,NULL,NULL,NULL,'2026-12-28 14:37:06','2026-12-01 14:10:19'),(5,'a32db9ae-3838-4b4e-8c31-07f1b64c6bec','ESTO11','Eston Apartments','LIVE • RELAX • BELONG.','a5/brand/2026/12/31c65eb939d00b0f015b.png','battle','#0D98FF','#000000','#F4F7FB','+254711235022','alphaxardmwangi4@gmail.com','Kasarani','free','active','2026-12-15 14:27:14',NULL,NULL,'active',NULL,3,1,5,'none',0.00,5,0.00,'none',NULL,0,NULL,NULL,NULL,'2026-12-01 15:00:58','2026-12-01 14:27:14'),(6,'5163a3a8-7690-4498-a5f2-8dfcc6094d0c','DIKE18','Dikei',NULL,'a6/brand/2026/12/99367c0f43c486b9d945.png','savanna','#C2741A','#2B2118','#FBF6EE','+254184258753','dikeidaggy@gmail.com','Ruiru','premium','trial','2027-01-01 11:41:56',NULL,NULL,'active',NULL,3,1,5,'none',0.00,5,0.00,'none',NULL,0,NULL,NULL,NULL,'2026-12-18 11:47:02','2026-12-18 11:41:56');
/*!40000 ALTER TABLE `acc_accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `acc_notifications`
--

DROP TABLE IF EXISTS `acc_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acc_notifications` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int unsigned NOT NULL,
  `user_id` int unsigned DEFAULT NULL,
  `title` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `read_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_notif` (`account_id`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acc_notifications`
--

LOCK TABLES `acc_notifications` WRITE;
/*!40000 ALTER TABLE `acc_notifications` DISABLE KEYS */;
INSERT INTO `acc_notifications` VALUES (1,1,NULL,'Premium payment is overdue','Pay within 7 days to keep Premium switched on.','fa-triangle-exclamation','https://bisoftlive.duckdns.org/nyatta-ploti/app/?r=plan',NULL,'2026-11-30 08:10:01'),(2,3,NULL,'Your Premium trial has ended','You\'re on Free now — your data is safe. Go Premium any time to switch everything back on.','fa-crown','https://bisoftlive.duckdns.org/nyatta-ploti/app/?r=plan',NULL,'2026-11-30 08:10:01'),(3,1,NULL,'Premium invoice PLI-2026-0004','KSh 2,100.00 for 21 active houses · due 8 Dec 2026','fa-file-invoice-dollar','https://bisoftlive.duckdns.org/nyatta-ploti/app/?r=plan',NULL,'2026-12-01 08:10:01'),(4,4,NULL,'Karibu to Caretaker Go!','You have Premium free for 14 days. Set up your building and move tenants in.','fa-hand-sparkles','/nyatta-ploti/app/?r=setup','2026-12-01 15:19:20','2026-12-01 14:10:19'),(5,5,NULL,'Karibu to Caretaker Go!','You have Premium free for 14 days. Set up your building and move tenants in.','fa-hand-sparkles','/nyatta-ploti/app/?r=setup',NULL,'2026-12-01 14:27:14'),(6,4,NULL,'Andy joined the tenant portal','From your invite link.','fa-user-check','/nyatta-ploti/app/?r=tenant&id=34','2026-12-01 16:26:30','2026-12-01 15:56:49'),(7,4,NULL,'URGENT: Andy reported: Bathroom Shower Leaking','From the tenant portal','fa-screwdriver-wrench','/nyatta-ploti/app/?r=repairs','2026-12-01 16:26:30','2026-12-01 16:01:06'),(8,4,NULL,'Andy replied on REQ-001','I need help with this.','fa-comment','/nyatta-ploti/app/?r=repairs','2026-12-01 16:26:30','2026-12-01 16:01:50'),(9,1,NULL,'You\'re on Free for now','Your Premium invoice wasn\'t paid in time. Your data is safe — pay any time and Premium switches straight back on.','fa-lock','https://bisoftlive.duckdns.org/nyatta-ploti/app/?r=plan',NULL,'2026-12-07 08:10:02'),(10,4,NULL,'URGENT: Andy reported: Garbage Bags','From the tenant portal','fa-screwdriver-wrench','/app/?r=repairs','2026-12-08 16:24:16','2026-12-08 16:20:04'),(11,4,NULL,'Andy replied on REQ-002','Received','fa-comment','/app/?r=repairs','2026-12-16 10:39:51','2026-12-08 16:25:00'),(12,4,NULL,'Your Premium trial has ended','You\'re on Free now — your data is safe. Go Premium any time to switch everything back on.','fa-crown','https://caretakergo.co.ke/app/?r=plan','2026-12-16 10:39:51','2026-12-16 08:10:01'),(13,5,NULL,'Your Premium trial has ended','You\'re on Free now — your data is safe. Go Premium any time to switch everything back on.','fa-crown','https://caretakergo.co.ke/app/?r=plan',NULL,'2026-12-16 08:10:01'),(14,4,NULL,'Premium is on us 🎁','Caretaker Go gifted you Premium until 31 Dec 2027.','fa-gift','/app/?r=plan','2026-12-28 01:34:14','2026-12-16 11:32:23'),(15,6,NULL,'Karibu to Caretaker Go!','You have Premium free for 14 days. Set up your building and move tenants in.','fa-hand-sparkles','/app/?r=setup',NULL,'2026-12-18 11:41:57');
/*!40000 ALTER TABLE `acc_notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `acc_sequences`
--

DROP TABLE IF EXISTS `acc_sequences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acc_sequences` (
  `account_id` int unsigned NOT NULL,
  `skey` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `next_value` int unsigned NOT NULL DEFAULT '1',
  PRIMARY KEY (`account_id`,`skey`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acc_sequences`
--

LOCK TABLES `acc_sequences` WRITE;
/*!40000 ALTER TABLE `acc_sequences` DISABLE KEYS */;
INSERT INTO `acc_sequences` VALUES (0,'plan_invoice',5),(0,'ticket',2),(1,'invoice',106),(1,'payment',72),(1,'request',5),(1,'tenant',22),(2,'invoice',19),(2,'payment',17),(2,'tenant',7),(3,'invoice',7),(3,'payment',5),(3,'request',5),(3,'tenant',7),(4,'invoice',5),(4,'payment',4),(4,'request',4),(4,'tenant',3);
/*!40000 ALTER TABLE `acc_sequences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `acc_users`
--

DROP TABLE IF EXISTS `acc_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acc_users` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int unsigned NOT NULL,
  `name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('owner','manager','caretaker') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'caretaker',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `invite_token_hash` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `invite_expires_at` datetime DEFAULT NULL,
  `reset_token_hash` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reset_expires_at` datetime DEFAULT NULL,
  `theme` enum('system','light','dark') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'system',
  `last_login_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_user_acc` (`account_id`),
  CONSTRAINT `fk_user_acc` FOREIGN KEY (`account_id`) REFERENCES `acc_accounts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acc_users`
--

LOCK TABLES `acc_users` WRITE;
/*!40000 ALTER TABLE `acc_users` DISABLE KEYS */;
INSERT INTO `acc_users` VALUES (1,1,'Njeri Kamau','njeri@demo.co.ke','+254711000201','$2y$10$ZkgxNrfQhRhHfgeK1934keROm.PJS6K5ECG1TiodrQ1ezgbjwmxwi','owner',1,NULL,NULL,NULL,NULL,'system','2026-11-24 17:05:52','2026-11-24 16:40:59'),(2,1,'Peter Kioko','peter@demo.co.ke','+254711000202','$2y$10$vqpWWL9C.faSW5aRjQfCgeXnSCaMWZk6oO8kNkrUAhxilKAkyJBaG','caretaker',1,NULL,NULL,NULL,NULL,'system',NULL,'2026-11-24 16:40:59'),(3,2,'John Kamau','kamau@demo.co.ke','+254722000301','$2y$10$Ih.1HUoGegwBC8g7YzMP3u1zkyvNLqfUZ1.Ku1WeEMRyuiOeLBb7e','owner',1,NULL,NULL,NULL,NULL,'system','2026-11-25 18:05:49','2026-11-24 16:41:02'),(4,3,'Grace Baraka','grace@demo.co.ke','+254733000401','$2y$10$4Hc7n0Q7kDj2NnhSzdbPOe7A0zvjzZvzIbn6SAlWoZJLmrhECI0TC','owner',1,NULL,NULL,NULL,NULL,'system','2026-11-25 15:49:33','2026-11-24 16:41:03'),(5,4,'Fantana Frank','fantana.frank@gmail.com','+254728801881','$2y$10$jZOGvKUUScpgPLz1tSNWp.ESmdCUrxLoVIOPc81CZfbY/44TRNqTG','owner',1,NULL,NULL,NULL,NULL,'dark','2026-12-28 14:37:05','2026-12-01 14:10:19'),(6,5,'Alphaxard Mwangi','alphaxardmwangi4@gmail.com','+254711235022','$2y$10$xkvuCpC29TuG.b1sQHIIP.ZlvKvDJn1aIgBhyPoCmQrwnkfUBloBi','owner',1,NULL,NULL,NULL,NULL,'system','2026-12-01 14:27:15','2026-12-01 14:27:14'),(7,6,'DOUGLAS MUNGAI','dikeidaggy@gmail.com','+254184258753','$2y$10$jXXF7nV3LzM.lVcOgXtf5Oxyny8m7NKiIDh2qGRJgfqZaYnAoXfKq','owner',1,NULL,NULL,NULL,NULL,'system','2026-12-18 11:41:57','2026-12-18 11:41:57');
/*!40000 ALTER TABLE `acc_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `az_admins`
--

DROP TABLE IF EXISTS `az_admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `az_admins` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('owner','support','finance') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'support',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `last_login_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `az_admins`
--

LOCK TABLES `az_admins` WRITE;
/*!40000 ALTER TABLE `az_admins` DISABLE KEYS */;
INSERT INTO `az_admins` VALUES (1,'Azania Owner','timcatech@gmail.com','$2y$10$NtTfXSmhFCG8FbnaNmuVOO3u8kijDyiW2swMJ9TXstAZlf4KSE7a.','owner',1,'2026-12-28 01:33:16','2026-11-24 16:40:59'),(2,'Achieng Support','support@nyattaploti.co.ke','$2y$10$uyeebuwPFCcuJGLuGq1UG.RXNqOcelfSSU2BUvqosAfeRUCwI4dHy','support',1,NULL,'2026-11-24 16:40:59');
/*!40000 ALTER TABLE `az_admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `az_announcement_dismissals`
--

DROP TABLE IF EXISTS `az_announcement_dismissals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `az_announcement_dismissals` (
  `announcement_id` int unsigned NOT NULL,
  `user_id` int unsigned NOT NULL,
  PRIMARY KEY (`announcement_id`,`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `az_announcement_dismissals`
--

LOCK TABLES `az_announcement_dismissals` WRITE;
/*!40000 ALTER TABLE `az_announcement_dismissals` DISABLE KEYS */;
INSERT INTO `az_announcement_dismissals` VALUES (1,3),(1,5);
/*!40000 ALTER TABLE `az_announcement_dismissals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `az_announcements`
--

DROP TABLE IF EXISTS `az_announcements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `az_announcements` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `tone` enum('info','success','warning','promo') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'info',
  `audience` enum('all','free','premium','trial') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'all',
  `link_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `starts_at` datetime DEFAULT NULL,
  `ends_at` datetime DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` int unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `az_announcements`
--

LOCK TABLES `az_announcements` WRITE;
/*!40000 ALTER TABLE `az_announcements` DISABLE KEYS */;
INSERT INTO `az_announcements` VALUES (1,'New: tenants can now report repairs with a photo','Premium tenants can snap a photo of the problem straight from their portal.','success','all',NULL,NULL,NULL,1,NULL,'2026-11-24 16:41:03');
/*!40000 ALTER TABLE `az_announcements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `az_audit`
--

DROP TABLE IF EXISTS `az_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `az_audit` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `actor_type` enum('azania','user','tenant','system') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `actor_id` int unsigned DEFAULT NULL,
  `account_id` int unsigned DEFAULT NULL,
  `action` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `summary` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_audit_acc` (`account_id`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=227 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `az_audit`
--

LOCK TABLES `az_audit` WRITE;
/*!40000 ALTER TABLE `az_audit` DISABLE KEYS */;
INSERT INTO `az_audit` VALUES (1,'system',NULL,1,'tenant_add','Added tenant Wanjiku Mwangi','cli','2026-11-24 16:41:00'),(2,'system',NULL,1,'move_in','Wanjiku Mwangi moved into G01','cli','2026-11-24 16:41:00'),(3,'system',NULL,1,'tenant_add','Added tenant Jepkosgei Odhiambo','cli','2026-11-24 16:41:00'),(4,'system',NULL,1,'move_in','Jepkosgei Odhiambo moved into G02','cli','2026-11-24 16:41:00'),(5,'system',NULL,1,'tenant_add','Added tenant Ochieng Wekesa','cli','2026-11-24 16:41:00'),(6,'system',NULL,1,'move_in','Ochieng Wekesa moved into G03','cli','2026-11-24 16:41:00'),(7,'system',NULL,1,'tenant_add','Added tenant Gitau Onyango','cli','2026-11-24 16:41:00'),(8,'system',NULL,1,'move_in','Gitau Onyango moved into G04','cli','2026-11-24 16:41:00'),(9,'system',NULL,1,'tenant_add','Added tenant Omondi Nyaga','cli','2026-11-24 16:41:00'),(10,'system',NULL,1,'move_in','Omondi Nyaga moved into 101','cli','2026-11-24 16:41:00'),(11,'system',NULL,1,'tenant_add','Added tenant Atieno Odhiambo','cli','2026-11-24 16:41:00'),(12,'system',NULL,1,'move_in','Atieno Odhiambo moved into 102','cli','2026-11-24 16:41:00'),(13,'system',NULL,1,'tenant_add','Added tenant Mwangi Mutiso','cli','2026-11-24 16:41:00'),(14,'system',NULL,1,'move_in','Mwangi Mutiso moved into 103','cli','2026-11-24 16:41:00'),(15,'system',NULL,1,'tenant_add','Added tenant Wanjiku Chege','cli','2026-11-24 16:41:00'),(16,'system',NULL,1,'move_in','Wanjiku Chege moved into 105','cli','2026-11-24 16:41:00'),(17,'system',NULL,1,'tenant_add','Added tenant Akinyi Kariuki','cli','2026-11-24 16:41:00'),(18,'system',NULL,1,'move_in','Akinyi Kariuki moved into 106','cli','2026-11-24 16:41:00'),(19,'system',NULL,1,'tenant_add','Added tenant Wangari Onyango','cli','2026-11-24 16:41:00'),(20,'system',NULL,1,'move_in','Wangari Onyango moved into 201','cli','2026-11-24 16:41:00'),(21,'system',NULL,1,'tenant_add','Added tenant Rotich Kariuki','cli','2026-11-24 16:41:00'),(22,'system',NULL,1,'move_in','Rotich Kariuki moved into 202','cli','2026-11-24 16:41:00'),(23,'system',NULL,1,'tenant_add','Added tenant Njeri Mwangi','cli','2026-11-24 16:41:00'),(24,'system',NULL,1,'move_in','Njeri Mwangi moved into 203','cli','2026-11-24 16:41:00'),(25,'system',NULL,1,'tenant_add','Added tenant Wairimu Mutiso','cli','2026-11-24 16:41:00'),(26,'system',NULL,1,'move_in','Wairimu Mutiso moved into 204','cli','2026-11-24 16:41:00'),(27,'system',NULL,1,'tenant_add','Added tenant Moraa Kiplagat','cli','2026-11-24 16:41:00'),(28,'system',NULL,1,'move_in','Moraa Kiplagat moved into 205','cli','2026-11-24 16:41:00'),(29,'system',NULL,1,'tenant_add','Added tenant Nyambura Langat','cli','2026-11-24 16:41:00'),(30,'system',NULL,1,'move_in','Nyambura Langat moved into 206','cli','2026-11-24 16:41:00'),(31,'system',NULL,1,'tenant_add','Added tenant Muthoni Kariuki','cli','2026-11-24 16:41:00'),(32,'system',NULL,1,'move_in','Muthoni Kariuki moved into 301','cli','2026-11-24 16:41:00'),(33,'system',NULL,1,'tenant_add','Added tenant Kamau Kimani','cli','2026-11-24 16:41:00'),(34,'system',NULL,1,'move_in','Kamau Kimani moved into 302','cli','2026-11-24 16:41:00'),(35,'system',NULL,1,'tenant_add','Added tenant Akinyi Koech','cli','2026-11-24 16:41:00'),(36,'system',NULL,1,'move_in','Akinyi Koech moved into 303','cli','2026-11-24 16:41:00'),(37,'system',NULL,1,'tenant_add','Added tenant Achieng Nyaga','cli','2026-11-24 16:41:00'),(38,'system',NULL,1,'move_in','Achieng Nyaga moved into 304','cli','2026-11-24 16:41:00'),(39,'system',NULL,1,'tenant_add','Added tenant Wairimu Langat','cli','2026-11-24 16:41:00'),(40,'system',NULL,1,'move_in','Wairimu Langat moved into 305','cli','2026-11-24 16:41:00'),(41,'system',NULL,1,'tenant_add','Added tenant Mutua Odhiambo','cli','2026-11-24 16:41:00'),(42,'system',NULL,1,'move_in','Mutua Odhiambo moved into 306','cli','2026-11-24 16:41:00'),(43,'system',NULL,1,'payment','Payment RCT-0001 KSh 13,700.00','cli','2026-11-24 16:41:00'),(44,'system',NULL,1,'payment','Payment RCT-0002 KSh 6,900.00','cli','2026-11-24 16:41:00'),(45,'system',NULL,1,'payment','Payment RCT-0003 KSh 13,700.00','cli','2026-11-24 16:41:00'),(46,'system',NULL,1,'payment','Payment RCT-0004 KSh 13,550.00','cli','2026-11-24 16:41:00'),(47,'system',NULL,1,'payment','Payment RCT-0005 KSh 13,600.00','cli','2026-11-24 16:41:00'),(48,'system',NULL,1,'payment','Payment RCT-0006 KSh 7,000.00','cli','2026-11-24 16:41:00'),(49,'system',NULL,1,'payment','Payment RCT-0007 KSh 14,350.00','cli','2026-11-24 16:41:00'),(50,'system',NULL,1,'payment','Payment RCT-0008 KSh 6,900.00','cli','2026-11-24 16:41:00'),(51,'system',NULL,1,'payment','Payment RCT-0009 KSh 13,750.00','cli','2026-11-24 16:41:00'),(52,'system',NULL,1,'payment','Payment RCT-0010 KSh 14,550.00','cli','2026-11-24 16:41:00'),(53,'system',NULL,1,'payment','Payment RCT-0011 KSh 14,400.00','cli','2026-11-24 16:41:00'),(54,'system',NULL,1,'payment','Payment RCT-0012 KSh 14,550.00','cli','2026-11-24 16:41:00'),(55,'system',NULL,1,'payment','Payment RCT-0013 KSh 14,300.00','cli','2026-11-24 16:41:00'),(56,'system',NULL,1,'payment','Payment RCT-0014 KSh 14,850.00','cli','2026-11-24 16:41:00'),(57,'system',NULL,1,'payment','Payment RCT-0015 KSh 14,100.00','cli','2026-11-24 16:41:00'),(58,'system',NULL,1,'payment','Payment RCT-0016 KSh 13,400.00','cli','2026-11-24 16:41:00'),(59,'system',NULL,1,'payment','Payment RCT-0017 KSh 12,900.00','cli','2026-11-24 16:41:00'),(60,'system',NULL,1,'payment','Payment RCT-0018 KSh 13,200.00','cli','2026-11-24 16:41:00'),(61,'system',NULL,1,'payment','Payment RCT-0019 KSh 13,850.00','cli','2026-11-24 16:41:01'),(62,'system',NULL,1,'payment','Payment RCT-0020 KSh 12,950.00','cli','2026-11-24 16:41:01'),(63,'system',NULL,1,'payment','Payment RCT-0021 KSh 13,100.00','cli','2026-11-24 16:41:01'),(64,'system',NULL,1,'payment','Payment RCT-0022 KSh 13,250.00','cli','2026-11-24 16:41:01'),(65,'system',NULL,1,'payment','Payment RCT-0023 KSh 13,250.00','cli','2026-11-24 16:41:01'),(66,'system',NULL,1,'payment','Payment RCT-0024 KSh 13,900.00','cli','2026-11-24 16:41:01'),(67,'system',NULL,1,'payment','Payment RCT-0025 KSh 13,950.00','cli','2026-11-24 16:41:01'),(68,'system',NULL,1,'payment','Payment RCT-0026 KSh 13,750.00','cli','2026-11-24 16:41:01'),(69,'system',NULL,1,'payment','Payment RCT-0027 KSh 13,450.00','cli','2026-11-24 16:41:01'),(70,'system',NULL,1,'payment','Payment RCT-0028 KSh 13,900.00','cli','2026-11-24 16:41:01'),(71,'system',NULL,1,'payment','Payment RCT-0029 KSh 14,400.00','cli','2026-11-24 16:41:01'),(72,'system',NULL,1,'payment','Payment RCT-0030 KSh 14,400.00','cli','2026-11-24 16:41:01'),(73,'system',NULL,1,'payment','Payment RCT-0031 KSh 14,250.00','cli','2026-11-24 16:41:01'),(74,'system',NULL,1,'payment','Payment RCT-0032 KSh 14,550.00','cli','2026-11-24 16:41:01'),(75,'system',NULL,1,'payment','Payment RCT-0033 KSh 14,900.00','cli','2026-11-24 16:41:01'),(76,'system',NULL,1,'payment','Payment RCT-0034 KSh 14,850.00','cli','2026-11-24 16:41:01'),(77,'system',NULL,1,'payment','Payment RCT-0035 KSh 14,250.00','cli','2026-11-24 16:41:01'),(78,'system',NULL,1,'payment','Payment RCT-0036 KSh 13,100.00','cli','2026-11-24 16:41:01'),(79,'system',NULL,1,'payment','Payment RCT-0037 KSh 12,600.00','cli','2026-11-24 16:41:01'),(80,'system',NULL,1,'payment','Payment RCT-0038 KSh 12,750.00','cli','2026-11-24 16:41:01'),(81,'system',NULL,1,'payment','Payment RCT-0039 KSh 13,700.00','cli','2026-11-24 16:41:01'),(82,'system',NULL,1,'payment','Payment RCT-0040 KSh 12,950.00','cli','2026-11-24 16:41:01'),(83,'system',NULL,1,'payment','Payment RCT-0041 KSh 12,950.00','cli','2026-11-24 16:41:01'),(84,'system',NULL,1,'payment','Payment RCT-0042 KSh 14,050.00','cli','2026-11-24 16:41:01'),(85,'system',NULL,1,'payment','Payment RCT-0043 KSh 13,650.00','cli','2026-11-24 16:41:01'),(86,'system',NULL,1,'payment','Payment RCT-0044 KSh 13,600.00','cli','2026-11-24 16:41:01'),(87,'system',NULL,1,'payment','Payment RCT-0045 KSh 14,350.00','cli','2026-11-24 16:41:01'),(88,'system',NULL,1,'payment','Payment RCT-0046 KSh 14,400.00','cli','2026-11-24 16:41:01'),(89,'system',NULL,1,'payment','Payment RCT-0047 KSh 13,950.00','cli','2026-11-24 16:41:01'),(90,'system',NULL,1,'payment','Payment RCT-0048 KSh 14,400.00','cli','2026-11-24 16:41:01'),(91,'system',NULL,1,'payment','Payment RCT-0049 KSh 14,850.00','cli','2026-11-24 16:41:01'),(92,'system',NULL,1,'payment','Payment RCT-0050 KSh 14,750.00','cli','2026-11-24 16:41:01'),(93,'system',NULL,1,'payment','Payment RCT-0051 KSh 7,100.00','cli','2026-11-24 16:41:01'),(94,'system',NULL,1,'payment','Payment RCT-0052 KSh 14,700.00','cli','2026-11-24 16:41:01'),(95,'system',NULL,1,'payment','Payment RCT-0053 KSh 13,050.00','cli','2026-11-24 16:41:01'),(96,'system',NULL,1,'payment','Payment RCT-0054 KSh 12,600.00','cli','2026-11-24 16:41:01'),(97,'system',NULL,1,'payment','Payment RCT-0055 KSh 12,750.00','cli','2026-11-24 16:41:01'),(98,'system',NULL,1,'payment','Payment RCT-0056 KSh 13,700.00','cli','2026-11-24 16:41:02'),(99,'system',NULL,1,'payment','Payment RCT-0057 KSh 12,950.00','cli','2026-11-24 16:41:02'),(100,'system',NULL,1,'payment','Payment RCT-0058 KSh 13,700.00','cli','2026-11-24 16:41:02'),(101,'system',NULL,1,'payment','Payment RCT-0059 KSh 13,700.00','cli','2026-11-24 16:41:02'),(102,'system',NULL,1,'payment','Payment RCT-0060 KSh 13,900.00','cli','2026-11-24 16:41:02'),(103,'system',NULL,1,'payment','Payment RCT-0061 KSh 14,350.00','cli','2026-11-24 16:41:02'),(104,'system',NULL,1,'payment','Payment RCT-0062 KSh 13,750.00','cli','2026-11-24 16:41:02'),(105,'system',NULL,1,'payment','Payment RCT-0063 KSh 14,700.00','cli','2026-11-24 16:41:02'),(106,'system',NULL,1,'payment','Payment RCT-0064 KSh 14,700.00','cli','2026-11-24 16:41:02'),(107,'system',NULL,1,'payment','Payment RCT-0065 KSh 14,850.00','cli','2026-11-24 16:41:02'),(108,'system',NULL,1,'payment','Payment RCT-0066 KSh 13,950.00','cli','2026-11-24 16:41:02'),(109,'system',NULL,1,'payment','Payment RCT-0067 KSh 13,950.00','cli','2026-11-24 16:41:02'),(110,'system',NULL,1,'payment','Payment RCT-0068 KSh 13,200.00','cli','2026-11-24 16:41:02'),(111,'system',NULL,1,'payment','Payment RCT-0069 KSh 12,950.00','cli','2026-11-24 16:41:02'),(112,'system',NULL,1,'payment','Payment RCT-0070 KSh 12,600.00','cli','2026-11-24 16:41:02'),(113,'system',NULL,1,'payment','Payment RCT-0071 KSh 6,500.00 (not matched yet)','cli','2026-11-24 16:41:02'),(114,'system',NULL,2,'tenant_add','Added tenant Otieno Owino','cli','2026-11-24 16:41:02'),(115,'system',NULL,2,'move_in','Otieno Owino moved into G01','cli','2026-11-24 16:41:02'),(116,'system',NULL,2,'tenant_add','Added tenant Ochieng Odhiambo','cli','2026-11-24 16:41:02'),(117,'system',NULL,2,'move_in','Ochieng Odhiambo moved into G04','cli','2026-11-24 16:41:02'),(118,'system',NULL,2,'tenant_add','Added tenant Wanjiku Ouma','cli','2026-11-24 16:41:02'),(119,'system',NULL,2,'move_in','Wanjiku Ouma moved into G05','cli','2026-11-24 16:41:02'),(120,'system',NULL,2,'tenant_add','Added tenant Akinyi Otieno','cli','2026-11-24 16:41:02'),(121,'system',NULL,2,'move_in','Akinyi Otieno moved into 101','cli','2026-11-24 16:41:02'),(122,'system',NULL,2,'tenant_add','Added tenant Njeri Odhiambo','cli','2026-11-24 16:41:02'),(123,'system',NULL,2,'move_in','Njeri Odhiambo moved into 104','cli','2026-11-24 16:41:02'),(124,'system',NULL,2,'tenant_add','Added tenant Wanjiku Langat','cli','2026-11-24 16:41:02'),(125,'system',NULL,2,'move_in','Wanjiku Langat moved into 105','cli','2026-11-24 16:41:02'),(126,'system',NULL,2,'payment','Payment RCT-0001 KSh 7,500.00','cli','2026-11-24 16:41:02'),(127,'system',NULL,2,'payment','Payment RCT-0002 KSh 7,500.00','cli','2026-11-24 16:41:02'),(128,'system',NULL,2,'payment','Payment RCT-0003 KSh 7,500.00','cli','2026-11-24 16:41:02'),(129,'system',NULL,2,'payment','Payment RCT-0004 KSh 7,700.00','cli','2026-11-24 16:41:02'),(130,'system',NULL,2,'payment','Payment RCT-0005 KSh 7,500.00','cli','2026-11-24 16:41:02'),(131,'system',NULL,2,'payment','Payment RCT-0006 KSh 7,700.00','cli','2026-11-24 16:41:02'),(132,'system',NULL,2,'payment','Payment RCT-0007 KSh 3,800.00','cli','2026-11-24 16:41:03'),(133,'system',NULL,2,'payment','Payment RCT-0008 KSh 7,500.00','cli','2026-11-24 16:41:03'),(134,'system',NULL,2,'payment','Payment RCT-0009 KSh 7,700.00','cli','2026-11-24 16:41:03'),(135,'system',NULL,2,'payment','Payment RCT-0010 KSh 3,800.00','cli','2026-11-24 16:41:03'),(136,'system',NULL,2,'payment','Payment RCT-0011 KSh 7,700.00','cli','2026-11-24 16:41:03'),(137,'system',NULL,2,'payment','Payment RCT-0012 KSh 7,500.00','cli','2026-11-24 16:41:03'),(138,'system',NULL,2,'payment','Payment RCT-0013 KSh 7,500.00','cli','2026-11-24 16:41:03'),(139,'system',NULL,2,'payment','Payment RCT-0014 KSh 7,700.00','cli','2026-11-24 16:41:03'),(140,'system',NULL,2,'payment','Payment RCT-0015 KSh 7,500.00','cli','2026-11-24 16:41:03'),(141,'system',NULL,2,'payment','Payment RCT-0016 KSh 7,700.00','cli','2026-11-24 16:41:03'),(142,'system',NULL,3,'tenant_add','Added tenant Adhiambo Owino','cli','2026-11-24 16:41:03'),(143,'system',NULL,3,'move_in','Adhiambo Owino moved into 101','cli','2026-11-24 16:41:03'),(144,'system',NULL,3,'tenant_add','Added tenant Kibet Kimani','cli','2026-11-24 16:41:03'),(145,'system',NULL,3,'move_in','Kibet Kimani moved into 103','cli','2026-11-24 16:41:03'),(146,'system',NULL,3,'tenant_add','Added tenant Nyambura Owino','cli','2026-11-24 16:41:03'),(147,'system',NULL,3,'move_in','Nyambura Owino moved into 104','cli','2026-11-24 16:41:03'),(148,'system',NULL,3,'tenant_add','Added tenant Wairimu Nyaga','cli','2026-11-24 16:41:03'),(149,'system',NULL,3,'move_in','Wairimu Nyaga moved into 201','cli','2026-11-24 16:41:03'),(150,'system',NULL,3,'tenant_add','Added tenant Rotich Onyango','cli','2026-11-24 16:41:03'),(151,'system',NULL,3,'move_in','Rotich Onyango moved into 202','cli','2026-11-24 16:41:03'),(152,'system',NULL,3,'tenant_add','Added tenant Wairimu Nyaga','cli','2026-11-24 16:41:03'),(153,'system',NULL,3,'move_in','Wairimu Nyaga moved into 203','cli','2026-11-24 16:41:03'),(154,'system',NULL,3,'payment','Payment RCT-0001 KSh 11,200.00','cli','2026-11-24 16:41:03'),(155,'system',NULL,3,'payment','Payment RCT-0002 KSh 10,750.00','cli','2026-11-24 16:41:03'),(156,'system',NULL,3,'payment','Payment RCT-0003 KSh 11,850.00','cli','2026-11-24 16:41:03'),(157,'system',NULL,3,'payment','Payment RCT-0004 KSh 11,850.00','cli','2026-11-24 16:41:03'),(158,'system',NULL,1,'plan_payment','Premium payment KSh 2,100.00 on PLI-2026-0001','cli','2026-11-24 16:41:03'),(159,'system',NULL,1,'plan_payment','Premium payment KSh 2,100.00 on PLI-2026-0002','cli','2026-11-24 16:41:03'),(160,'azania',1,NULL,'azania_login','Azania sign-in: timcatech@gmail.com','102.206.112.113','2026-11-24 17:01:03'),(161,'azania',1,NULL,'azania_login','Azania sign-in: timcatech@gmail.com','102.208.82.179','2026-11-24 17:02:44'),(162,'user',1,1,'login','Signed in','102.206.112.113','2026-11-24 17:05:52'),(163,'user',4,3,'login','Signed in','217.199.148.229','2026-11-25 15:49:33'),(164,'user',3,2,'login','Signed in','217.199.148.229','2026-11-25 18:05:49'),(165,'azania',1,NULL,'azania_login','Azania sign-in: timcatech@gmail.com','217.199.148.229','2026-11-25 18:44:59'),(166,'system',NULL,3,'trial_end','Premium trial ended','cli','2026-11-30 08:10:01'),(167,'system',NULL,NULL,'plan_run','Premium billing run 2026-12: 1 invoices','cli','2026-12-01 08:10:01'),(168,'system',NULL,1,'bill_run','Billed December 2026: 21 bills, KSh 270,300.00','cli','2026-12-01 08:10:02'),(169,'system',NULL,4,'signup','New account: Gardenia Heights (Premium trial 14 days)','105.160.122.239','2026-12-01 14:10:19'),(170,'user',5,4,'login','Signed in','105.160.122.239','2026-12-01 14:10:19'),(171,'user',5,4,'brand','Updated branding','105.160.122.239','2026-12-01 14:17:38'),(172,'user',5,4,'property_add','Added building Gardenia Heights','105.160.122.239','2026-12-01 14:18:29'),(173,'system',NULL,5,'signup','New account: Eston Apartments (Premium trial 14 days)','105.160.104.153','2026-12-01 14:27:14'),(174,'user',6,5,'login','Signed in','105.160.104.153','2026-12-01 14:27:15'),(175,'user',6,5,'brand','Updated branding','105.160.104.153','2026-12-01 14:29:12'),(176,'user',6,5,'property_add','Added building Eston Block','105.160.104.153','2026-12-01 14:29:33'),(177,'user',6,5,'units_generate','Generated 8 houses','105.160.104.153','2026-12-01 14:30:17'),(178,'user',5,4,'units_generate','Generated 54 houses','105.160.122.239','2026-12-01 14:34:26'),(179,'user',5,4,'tenant_add','Added tenant Andy','105.160.122.239','2026-12-01 14:41:30'),(180,'user',5,4,'move_in','Andy moved into A1','105.160.122.239','2026-12-01 14:41:30'),(181,'user',5,4,'login','Signed in','105.160.122.239','2026-12-01 15:25:00'),(182,'user',5,4,'payment','Payment RCT-0001 KSh 20,199.00','105.160.122.239','2026-12-01 15:37:01'),(183,'user',5,4,'payment_reverse','Reversed RCT-0001: Error','105.160.122.239','2026-12-01 15:40:17'),(184,'user',5,4,'payment','Payment RCT-0002 KSh 20,200.00','105.160.122.239','2026-12-01 15:41:21'),(185,'user',5,4,'brand','Updated branding','105.160.122.239','2026-12-01 16:13:00'),(186,'user',5,4,'brand','Updated branding','105.160.122.239','2026-12-01 16:15:44'),(187,'user',5,4,'brand','Updated branding','105.160.122.239','2026-12-01 16:15:52'),(188,'user',5,4,'login','Signed in','105.160.122.239','2026-12-01 19:12:35'),(189,'user',5,4,'login','Signed in','217.199.148.229','2026-12-01 22:45:22'),(190,'user',5,4,'login','Signed in','102.0.5.74','2026-12-02 12:02:32'),(191,'user',5,4,'login','Signed in','102.208.82.84','2026-12-04 13:27:33'),(192,'system',NULL,1,'plan_lapse','Moved to Free (unpaid invoice)','cli','2026-12-07 08:10:02'),(193,'user',5,4,'login','Signed in','102.208.82.181','2026-12-07 09:41:37'),(194,'user',5,4,'login','Signed in','102.208.82.181','2026-12-08 11:41:21'),(195,'user',5,4,'export','Exported bills','102.208.82.181','2026-12-08 11:43:26'),(196,'user',5,4,'login','Signed in','102.208.82.181','2026-12-08 15:35:50'),(197,'user',5,4,'login','Signed in','102.208.82.181','2026-12-08 15:58:53'),(198,'user',5,4,'login','Signed in','102.208.82.181','2026-12-08 16:07:31'),(199,'user',5,4,'login','Signed in','102.208.82.181','2026-12-08 16:19:32'),(200,'user',5,4,'login','Signed in','105.164.32.19','2026-12-09 19:45:41'),(201,'user',5,4,'tenant_add','Added tenant Mbuemo','105.164.32.19','2026-12-09 19:56:01'),(202,'user',5,4,'move_in','Mbuemo moved into A2','105.164.32.19','2026-12-09 19:56:01'),(203,'user',5,4,'login','Signed in','41.90.133.87','2026-12-12 18:23:38'),(204,'user',5,4,'login','Signed in','217.199.148.229','2026-12-12 19:39:55'),(205,'system',NULL,4,'trial_end','Premium trial ended','cli','2026-12-16 08:10:01'),(206,'system',NULL,5,'trial_end','Premium trial ended','cli','2026-12-16 08:10:01'),(207,'user',5,4,'login','Signed in','102.0.5.74','2026-12-16 10:20:14'),(208,'user',5,4,'payment','Payment RCT-0003 KSh 2,250.00','102.0.5.74','2026-12-16 10:27:27'),(209,'azania',1,NULL,'azania_login','Azania sign-in: timcatech@gmail.com','102.206.112.114','2026-12-16 11:15:48'),(210,'azania',1,NULL,'azania_login','Azania sign-in: timcatech@gmail.com','102.0.5.74','2026-12-16 11:18:34'),(211,'user',5,4,'login','Signed in','102.0.5.74','2026-12-16 11:23:27'),(212,'user',5,4,'login','Signed in','102.0.5.74','2026-12-16 11:29:41'),(213,'azania',1,NULL,'azania_login','Azania sign-in: timcatech@gmail.com','102.206.112.114','2026-12-16 11:30:30'),(214,'azania',1,4,'az_plan','Premium gifted until 31 Dec 2027','102.0.5.74','2026-12-16 11:32:23'),(215,'system',NULL,6,'signup','New account: Dikei (Premium trial 14 days)','102.202.189.69','2026-12-18 11:41:57'),(216,'user',7,6,'login','Signed in','102.202.189.69','2026-12-18 11:41:57'),(217,'user',7,6,'brand','Updated branding','102.202.189.69','2026-12-18 11:43:36'),(218,'user',7,6,'property_add','Added building Dikei','102.202.189.69','2026-12-18 11:44:16'),(219,'user',7,6,'units_generate','Generated 24 houses','102.202.189.69','2026-12-18 11:44:43'),(220,'azania',1,NULL,'azania_login','Azania sign-in: timcatech@gmail.com','217.199.148.229','2026-12-22 23:36:08'),(221,'user',5,4,'login','Signed in','217.199.148.229','2026-12-22 23:36:19'),(222,'user',5,4,'login','Signed in','217.199.148.229','2026-12-28 00:45:47'),(223,'user',5,4,'login','Signed in','217.199.148.229','2026-12-28 01:32:59'),(224,'azania',1,NULL,'azania_login','Azania sign-in: timcatech@gmail.com','102.206.113.186','2026-12-28 01:33:16'),(225,'user',5,4,'login','Signed in','217.199.148.229','2026-12-28 10:53:07'),(226,'user',5,4,'login','Signed in','217.199.148.229','2026-12-28 14:37:05');
/*!40000 ALTER TABLE `az_audit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `az_plan_invoices`
--

DROP TABLE IF EXISTS `az_plan_invoices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `az_plan_invoices` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `number` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_id` int unsigned NOT NULL,
  `period` char(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `period_start` date NOT NULL,
  `period_end` date NOT NULL,
  `active_units` int unsigned NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `prorate_factor` decimal(6,4) NOT NULL DEFAULT '1.0000',
  `amount` decimal(12,2) NOT NULL,
  `paid` decimal(12,2) NOT NULL DEFAULT '0.00',
  `status` enum('unpaid','paid','void') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid',
  `due_date` date NOT NULL,
  `paid_at` datetime DEFAULT NULL,
  `note` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `number` (`number`),
  UNIQUE KEY `uq_plan_period` (`account_id`,`period`,`period_start`),
  KEY `idx_plan_status` (`status`,`due_date`),
  CONSTRAINT `fk_planinv_acc` FOREIGN KEY (`account_id`) REFERENCES `acc_accounts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `az_plan_invoices`
--

LOCK TABLES `az_plan_invoices` WRITE;
/*!40000 ALTER TABLE `az_plan_invoices` DISABLE KEYS */;
INSERT INTO `az_plan_invoices` VALUES (1,'PLI-2026-0001',1,'2026-09','2026-09-01','2026-09-30',21,100.00,1.0000,2100.00,2100.00,'paid','2026-09-08','2026-11-24 16:41:03',NULL,'2026-09-01 06:00:00'),(2,'PLI-2026-0002',1,'2026-10','2026-10-01','2026-10-31',21,100.00,1.0000,2100.00,2100.00,'paid','2026-10-08','2026-11-24 16:41:03',NULL,'2026-10-01 06:00:00'),(3,'PLI-2026-0003',1,'2026-11','2026-11-01','2026-11-30',21,100.00,1.0000,2100.00,0.00,'unpaid','2026-11-29',NULL,NULL,'2026-11-01 06:00:00'),(4,'PLI-2026-0004',1,'2026-12','2026-12-01','2026-12-31',21,100.00,1.0000,2100.00,0.00,'unpaid','2026-12-08',NULL,NULL,'2026-12-01 08:10:01');
/*!40000 ALTER TABLE `az_plan_invoices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `az_plan_payments`
--

DROP TABLE IF EXISTS `az_plan_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `az_plan_payments` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int unsigned NOT NULL,
  `invoice_id` int unsigned DEFAULT NULL,
  `amount` decimal(12,2) NOT NULL,
  `method` enum('mpesa','card','bank','manual') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_test` tinyint(1) NOT NULL DEFAULT '0',
  `recorded_by` int unsigned DEFAULT NULL,
  `paid_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_pp_acc` (`account_id`),
  CONSTRAINT `fk_pp_acc` FOREIGN KEY (`account_id`) REFERENCES `acc_accounts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `az_plan_payments`
--

LOCK TABLES `az_plan_payments` WRITE;
/*!40000 ALTER TABLE `az_plan_payments` DISABLE KEYS */;
INSERT INTO `az_plan_payments` VALUES (1,1,1,2100.00,'mpesa','SPLEETUYDC','+254711000201',0,NULL,'2026-09-04 10:12:00'),(2,1,2,2100.00,'mpesa','SPLHLCL8MB','+254711000201',0,NULL,'2026-10-04 10:12:00');
/*!40000 ALTER TABLE `az_plan_payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `az_settings`
--

DROP TABLE IF EXISTS `az_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `az_settings` (
  `skey` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `svalue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `label` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grp` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'plan',
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`skey`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `az_settings`
--

LOCK TABLES `az_settings` WRITE;
/*!40000 ALTER TABLE `az_settings` DISABLE KEYS */;
INSERT INTO `az_settings` VALUES ('azania_mpesa_live','0','Take real M-Pesa payments for subscriptions (0 = test mode)','payments','2026-11-24 16:40:59'),('azania_paybill','4123999','Paybill accounts pay their Premium invoices to','payments','2026-11-24 16:40:59'),('company_name','Caretaker Go','Name on Premium invoices','company','2026-11-24 16:40:59'),('free_max_properties','1','Free plan: properties allowed','limits','2026-11-24 16:40:59'),('free_max_users','2','Free plan: team members allowed (owner included)','limits','2026-11-24 16:40:59'),('grace_days','7','Days after the due date before an unpaid account drops to Free','plan','2026-11-24 16:40:59'),('invoice_due_days','7','Days to pay a Premium invoice','plan','2026-11-24 16:40:59'),('premium_max_users','8','Premium plan: team members allowed','limits','2026-11-24 16:40:59'),('price_per_unit','100','Premium price per active unit per month (KSh)','plan','2026-11-24 16:40:59'),('prorate_first_month','1','Charge only the remaining days in the month someone upgrades','plan','2026-11-24 16:40:59'),('signup_open','1','Allow new accounts to sign up','plan','2026-11-24 16:40:59'),('support_email','support@caretakergo.co.ke','Support email shown to accounts','company','2026-11-24 16:40:59'),('support_phone','+254 700 000 777','Support phone shown to accounts','company','2026-11-24 16:40:59'),('trial_days','14','Free Premium trial for new accounts (days, 0 = no trial)','plan','2026-11-24 16:40:59');
/*!40000 ALTER TABLE `az_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `az_ticket_messages`
--

DROP TABLE IF EXISTS `az_ticket_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `az_ticket_messages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `ticket_id` int unsigned NOT NULL,
  `author_type` enum('user','azania') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `author_id` int unsigned DEFAULT NULL,
  `body` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_internal` tinyint(1) NOT NULL DEFAULT '0',
  `attachment_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_tm` (`ticket_id`,`created_at`),
  CONSTRAINT `fk_tm_tk` FOREIGN KEY (`ticket_id`) REFERENCES `az_tickets` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `az_ticket_messages`
--

LOCK TABLES `az_ticket_messages` WRITE;
/*!40000 ALTER TABLE `az_ticket_messages` DISABLE KEYS */;
INSERT INTO `az_ticket_messages` VALUES (1,1,'user',3,'Habari. I have another block in Juja with 8 houses. Can I manage it from the same account?',0,NULL,'2026-11-24 15:11:03');
/*!40000 ALTER TABLE `az_ticket_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `az_tickets`
--

DROP TABLE IF EXISTS `az_tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `az_tickets` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `number` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_id` int unsigned NOT NULL,
  `opened_by` int unsigned DEFAULT NULL,
  `subject` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` enum('question','bug','billing','feature','account','other') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'question',
  `priority` enum('low','normal','high','urgent') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'normal',
  `status` enum('open','pending_azania','pending_customer','resolved','closed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `assigned_to` int unsigned DEFAULT NULL,
  `last_message_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `number` (`number`),
  KEY `idx_tk_status` (`status`,`last_message_at`),
  KEY `fk_tk_acc` (`account_id`),
  CONSTRAINT `fk_tk_acc` FOREIGN KEY (`account_id`) REFERENCES `acc_accounts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `az_tickets`
--

LOCK TABLES `az_tickets` WRITE;
/*!40000 ALTER TABLE `az_tickets` DISABLE KEYS */;
INSERT INTO `az_tickets` VALUES (1,'SUP-0001',2,3,'How do I add a second building?','question','normal','resolved',1,'2026-11-24 15:11:03','2026-11-24 16:41:03');
/*!40000 ALTER TABLE `az_tickets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bil_allocations`
--

DROP TABLE IF EXISTS `bil_allocations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bil_allocations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `payment_id` int unsigned NOT NULL,
  `invoice_id` int unsigned NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_al_pay` (`payment_id`),
  KEY `fk_al_inv` (`invoice_id`),
  CONSTRAINT `fk_al_inv` FOREIGN KEY (`invoice_id`) REFERENCES `bil_invoices` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_al_pay` FOREIGN KEY (`payment_id`) REFERENCES `bil_payments` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=94 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bil_allocations`
--

LOCK TABLES `bil_allocations` WRITE;
/*!40000 ALTER TABLE `bil_allocations` DISABLE KEYS */;
INSERT INTO `bil_allocations` VALUES (1,1,1,13700.00),(2,2,3,6900.00),(3,3,4,13700.00),(4,4,5,13550.00),(5,5,6,13600.00),(6,6,7,7000.00),(7,7,8,14350.00),(8,8,9,6900.00),(9,9,10,13750.00),(10,10,11,14550.00),(11,11,12,14400.00),(12,12,14,14550.00),(13,13,15,14300.00),(14,14,16,14850.00),(15,15,17,14100.00),(16,16,19,13400.00),(17,17,20,12900.00),(18,18,21,13200.00),(19,19,22,13850.00),(20,20,23,12950.00),(21,21,24,13100.00),(22,22,25,13250.00),(23,23,26,13250.00),(24,24,27,13900.00),(25,25,28,13950.00),(26,26,29,13750.00),(27,27,30,13450.00),(28,28,31,13900.00),(29,29,32,14400.00),(30,30,33,14400.00),(31,31,34,14250.00),(32,32,35,14550.00),(33,33,36,14900.00),(34,34,37,14850.00),(35,35,38,14250.00),(36,36,40,13100.00),(37,37,41,12600.00),(38,38,42,12750.00),(39,39,45,13700.00),(40,40,46,12950.00),(41,41,47,12950.00),(42,42,48,14050.00),(43,43,49,13650.00),(44,44,50,13600.00),(45,45,52,14350.00),(46,46,53,14400.00),(47,47,54,13950.00),(48,48,55,14400.00),(49,49,56,14850.00),(50,50,57,14750.00),(51,51,58,7100.00),(52,52,59,14700.00),(53,53,60,13050.00),(54,54,62,12600.00),(55,55,63,12750.00),(56,56,64,13700.00),(57,57,65,12950.00),(58,58,66,13700.00),(59,59,68,13700.00),(60,60,71,13900.00),(61,61,72,14350.00),(62,62,73,13750.00),(63,63,75,14700.00),(64,64,76,14700.00),(65,65,77,14850.00),(66,66,79,13950.00),(67,67,80,13950.00),(68,68,81,13200.00),(69,69,82,12950.00),(70,70,83,12600.00),(71,72,85,7500.00),(72,73,86,7500.00),(73,74,87,7500.00),(74,75,88,7700.00),(75,76,89,7500.00),(76,77,90,7700.00),(77,78,91,3800.00),(78,79,93,7500.00),(79,80,94,7700.00),(80,81,95,3800.00),(81,82,96,7700.00),(82,83,97,7500.00),(83,84,98,7500.00),(84,85,100,7700.00),(85,86,101,7500.00),(86,87,102,7700.00),(87,88,103,11200.00),(88,89,105,10750.00),(89,90,106,11850.00),(90,91,107,11850.00),(91,92,131,20199.00),(92,93,131,20200.00),(93,94,130,2250.00);
/*!40000 ALTER TABLE `bil_allocations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bil_invoice_lines`
--

DROP TABLE IF EXISTS `bil_invoice_lines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bil_invoice_lines` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `invoice_id` int unsigned NOT NULL,
  `description` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_line_inv` (`invoice_id`),
  CONSTRAINT `fk_line_inv` FOREIGN KEY (`invoice_id`) REFERENCES `bil_invoices` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=272 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bil_invoice_lines`
--

LOCK TABLES `bil_invoice_lines` WRITE;
/*!40000 ALTER TABLE `bil_invoice_lines` DISABLE KEYS */;
INSERT INTO `bil_invoice_lines` VALUES (1,1,'Rent August 2026',12500.00),(2,1,'Water August 2026 — 8 m³ × 150',1200.00),(3,2,'Rent August 2026',12500.00),(4,2,'Water August 2026 — 6 m³ × 150',900.00),(5,3,'Rent August 2026',12500.00),(6,3,'Water August 2026 — 9 m³ × 150',1350.00),(7,4,'Rent August 2026',12500.00),(8,4,'Water August 2026 — 8 m³ × 150',1200.00),(9,5,'Rent August 2026',12500.00),(10,5,'Water August 2026 — 7 m³ × 150',1050.00),(11,6,'Rent August 2026',13000.00),(12,6,'Water August 2026 — 4 m³ × 150',600.00),(13,7,'Rent August 2026',13000.00),(14,7,'Garbage collection',200.00),(15,7,'Water August 2026 — 5 m³ × 150',750.00),(16,8,'Rent August 2026',13000.00),(17,8,'Water August 2026 — 9 m³ × 150',1350.00),(18,9,'Rent August 2026',13000.00),(19,9,'Water August 2026 — 5 m³ × 150',750.00),(20,10,'Rent August 2026',13000.00),(21,10,'Water August 2026 — 5 m³ × 150',750.00),(22,11,'Rent August 2026',13000.00),(23,11,'Garbage collection',200.00),(24,11,'Water August 2026 — 9 m³ × 150',1350.00),(25,12,'Rent August 2026',13500.00),(26,12,'Water August 2026 — 6 m³ × 150',900.00),(27,13,'Rent August 2026',13500.00),(28,13,'Water August 2026 — 7 m³ × 150',1050.00),(29,14,'Rent August 2026',13500.00),(30,14,'Water August 2026 — 7 m³ × 150',1050.00),(31,15,'Rent August 2026',13500.00),(32,15,'Garbage collection',200.00),(33,15,'Water August 2026 — 4 m³ × 150',600.00),(34,16,'Rent August 2026',13500.00),(35,16,'Water August 2026 — 9 m³ × 150',1350.00),(36,17,'Rent August 2026',13500.00),(37,17,'Water August 2026 — 4 m³ × 150',600.00),(38,18,'Rent August 2026',12000.00),(39,18,'Water August 2026 — 5 m³ × 150',750.00),(40,19,'Rent August 2026',12000.00),(41,19,'Garbage collection',200.00),(42,19,'Water August 2026 — 8 m³ × 150',1200.00),(43,20,'Rent August 2026',12000.00),(44,20,'Water August 2026 — 6 m³ × 150',900.00),(45,21,'Rent August 2026',12000.00),(46,21,'Water August 2026 — 8 m³ × 150',1200.00),(47,22,'Rent September 2026',12500.00),(48,22,'Water September 2026 — 9 m³ × 150',1350.00),(49,23,'Rent September 2026',12500.00),(50,23,'Water September 2026 — 3 m³ × 150',450.00),(51,24,'Rent September 2026',12500.00),(52,24,'Water September 2026 — 4 m³ × 150',600.00),(53,25,'Rent September 2026',12500.00),(54,25,'Water September 2026 — 5 m³ × 150',750.00),(55,26,'Rent September 2026',12500.00),(56,26,'Water September 2026 — 5 m³ × 150',750.00),(57,27,'Rent September 2026',13000.00),(58,27,'Water September 2026 — 6 m³ × 150',900.00),(59,28,'Rent September 2026',13000.00),(60,28,'Garbage collection',200.00),(61,28,'Water September 2026 — 5 m³ × 150',750.00),(62,29,'Rent September 2026',13000.00),(63,29,'Water September 2026 — 5 m³ × 150',750.00),(64,30,'Rent September 2026',13000.00),(65,30,'Water September 2026 — 3 m³ × 150',450.00),(66,31,'Rent September 2026',13000.00),(67,31,'Water September 2026 — 6 m³ × 150',900.00),(68,32,'Rent September 2026',13000.00),(69,32,'Garbage collection',200.00),(70,32,'Water September 2026 — 8 m³ × 150',1200.00),(71,33,'Rent September 2026',13500.00),(72,33,'Water September 2026 — 6 m³ × 150',900.00),(73,34,'Rent September 2026',13500.00),(74,34,'Water September 2026 — 5 m³ × 150',750.00),(75,35,'Rent September 2026',13500.00),(76,35,'Water September 2026 — 7 m³ × 150',1050.00),(77,36,'Rent September 2026',13500.00),(78,36,'Garbage collection',200.00),(79,36,'Water September 2026 — 8 m³ × 150',1200.00),(80,37,'Rent September 2026',13500.00),(81,37,'Water September 2026 — 9 m³ × 150',1350.00),(82,38,'Rent September 2026',13500.00),(83,38,'Water September 2026 — 5 m³ × 150',750.00),(84,39,'Rent September 2026',12000.00),(85,39,'Water September 2026 — 4 m³ × 150',600.00),(86,40,'Rent September 2026',12000.00),(87,40,'Garbage collection',200.00),(88,40,'Water September 2026 — 6 m³ × 150',900.00),(89,41,'Rent September 2026',12000.00),(90,41,'Water September 2026 — 4 m³ × 150',600.00),(91,42,'Rent September 2026',12000.00),(92,42,'Water September 2026 — 5 m³ × 150',750.00),(93,43,'Rent October 2026',12500.00),(94,43,'Water October 2026 — 9 m³ × 150',1350.00),(95,44,'Rent October 2026',12500.00),(96,44,'Water October 2026 — 3 m³ × 150',450.00),(97,45,'Rent October 2026',12500.00),(98,45,'Water October 2026 — 8 m³ × 150',1200.00),(99,46,'Rent October 2026',12500.00),(100,46,'Water October 2026 — 3 m³ × 150',450.00),(101,47,'Rent October 2026',12500.00),(102,47,'Water October 2026 — 3 m³ × 150',450.00),(103,48,'Rent October 2026',13000.00),(104,48,'Water October 2026 — 7 m³ × 150',1050.00),(105,49,'Rent October 2026',13000.00),(106,49,'Garbage collection',200.00),(107,49,'Water October 2026 — 3 m³ × 150',450.00),(108,50,'Rent October 2026',13000.00),(109,50,'Water October 2026 — 4 m³ × 150',600.00),(110,51,'Rent October 2026',13000.00),(111,51,'Water October 2026 — 8 m³ × 150',1200.00),(112,52,'Rent October 2026',13000.00),(113,52,'Water October 2026 — 9 m³ × 150',1350.00),(114,53,'Rent October 2026',13000.00),(115,53,'Garbage collection',200.00),(116,53,'Water October 2026 — 8 m³ × 150',1200.00),(117,54,'Rent October 2026',13500.00),(118,54,'Water October 2026 — 3 m³ × 150',450.00),(119,55,'Rent October 2026',13500.00),(120,55,'Water October 2026 — 6 m³ × 150',900.00),(121,56,'Rent October 2026',13500.00),(122,56,'Water October 2026 — 9 m³ × 150',1350.00),(123,57,'Rent October 2026',13500.00),(124,57,'Garbage collection',200.00),(125,57,'Water October 2026 — 7 m³ × 150',1050.00),(126,58,'Rent October 2026',13500.00),(127,58,'Water October 2026 — 4 m³ × 150',600.00),(128,59,'Rent October 2026',13500.00),(129,59,'Water October 2026 — 8 m³ × 150',1200.00),(130,60,'Rent October 2026',12000.00),(131,60,'Water October 2026 — 7 m³ × 150',1050.00),(132,61,'Rent October 2026',12000.00),(133,61,'Garbage collection',200.00),(134,61,'Water October 2026 — 8 m³ × 150',1200.00),(135,62,'Rent October 2026',12000.00),(136,62,'Water October 2026 — 4 m³ × 150',600.00),(137,63,'Rent October 2026',12000.00),(138,63,'Water October 2026 — 5 m³ × 150',750.00),(139,64,'Rent November 2026',12500.00),(140,64,'Water November 2026 — 8 m³ × 150',1200.00),(141,65,'Rent November 2026',12500.00),(142,65,'Water November 2026 — 3 m³ × 150',450.00),(143,66,'Rent November 2026',12500.00),(144,66,'Water November 2026 — 8 m³ × 150',1200.00),(145,67,'Rent November 2026',12500.00),(146,67,'Water November 2026 — 8 m³ × 150',1200.00),(147,68,'Rent November 2026',12500.00),(148,68,'Water November 2026 — 8 m³ × 150',1200.00),(149,69,'Rent November 2026',13000.00),(150,69,'Water November 2026 — 9 m³ × 150',1350.00),(151,70,'Rent November 2026',13000.00),(152,70,'Garbage collection',200.00),(153,70,'Water November 2026 — 6 m³ × 150',900.00),(154,71,'Rent November 2026',13000.00),(155,71,'Water November 2026 — 6 m³ × 150',900.00),(156,72,'Rent November 2026',13000.00),(157,72,'Water November 2026 — 9 m³ × 150',1350.00),(158,73,'Rent November 2026',13000.00),(159,73,'Water November 2026 — 5 m³ × 150',750.00),(160,74,'Rent November 2026',13000.00),(161,74,'Garbage collection',200.00),(162,74,'Water November 2026 — 3 m³ × 150',450.00),(163,75,'Rent November 2026',13500.00),(164,75,'Water November 2026 — 8 m³ × 150',1200.00),(165,76,'Rent November 2026',13500.00),(166,76,'Water November 2026 — 8 m³ × 150',1200.00),(167,77,'Rent November 2026',13500.00),(168,77,'Water November 2026 — 9 m³ × 150',1350.00),(169,78,'Rent November 2026',13500.00),(170,78,'Garbage collection',200.00),(171,78,'Water November 2026 — 6 m³ × 150',900.00),(172,79,'Rent November 2026',13500.00),(173,79,'Water November 2026 — 3 m³ × 150',450.00),(174,80,'Rent November 2026',13500.00),(175,80,'Water November 2026 — 3 m³ × 150',450.00),(176,81,'Rent November 2026',12000.00),(177,81,'Water November 2026 — 8 m³ × 150',1200.00),(178,82,'Rent November 2026',12000.00),(179,82,'Garbage collection',200.00),(180,82,'Water November 2026 — 5 m³ × 150',750.00),(181,83,'Rent November 2026',12000.00),(182,83,'Water November 2026 — 4 m³ × 150',600.00),(183,84,'Rent November 2026',12000.00),(184,84,'Water November 2026 — 9 m³ × 150',1350.00),(185,85,'Rent September 2026',7500.00),(186,86,'Rent September 2026',7500.00),(187,87,'Rent September 2026',7500.00),(188,88,'Rent September 2026',7500.00),(189,88,'Garbage collection',200.00),(190,89,'Rent September 2026',7500.00),(191,90,'Rent September 2026',7500.00),(192,90,'Garbage collection',200.00),(193,91,'Rent October 2026',7500.00),(194,92,'Rent October 2026',7500.00),(195,93,'Rent October 2026',7500.00),(196,94,'Rent October 2026',7500.00),(197,94,'Garbage collection',200.00),(198,95,'Rent October 2026',7500.00),(199,96,'Rent October 2026',7500.00),(200,96,'Garbage collection',200.00),(201,97,'Rent November 2026',7500.00),(202,98,'Rent November 2026',7500.00),(203,99,'Rent November 2026',7500.00),(204,100,'Rent November 2026',7500.00),(205,100,'Garbage collection',200.00),(206,101,'Rent November 2026',7500.00),(207,102,'Rent November 2026',7500.00),(208,102,'Garbage collection',200.00),(209,103,'Rent November 2026',10000.00),(210,103,'Water November 2026 — 8 m³ × 150',1200.00),(211,104,'Rent November 2026',10000.00),(212,104,'Water November 2026 — 8 m³ × 150',1200.00),(213,105,'Rent November 2026',10000.00),(214,105,'Water November 2026 — 5 m³ × 150',750.00),(215,106,'Rent November 2026',10500.00),(216,106,'Water November 2026 — 9 m³ × 150',1350.00),(217,107,'Rent November 2026',10500.00),(218,107,'Water November 2026 — 9 m³ × 150',1350.00),(219,108,'Rent November 2026',10500.00),(220,108,'Water November 2026 — 6 m³ × 150',900.00),(221,2,'Late fee',500.00),(222,13,'Late fee',500.00),(223,18,'Late fee',500.00),(224,39,'Late fee',500.00),(225,43,'Late fee',500.00),(226,44,'Late fee',500.00),(227,51,'Late fee',500.00),(228,61,'Late fee',500.00),(229,67,'Late fee',500.00),(230,69,'Late fee',500.00),(231,70,'Late fee',500.00),(232,74,'Late fee',500.00),(233,78,'Late fee',500.00),(234,84,'Late fee',500.00),(235,3,'Late fee',500.00),(236,7,'Late fee',500.00),(237,9,'Late fee',500.00),(238,58,'Late fee',500.00),(239,104,'Late fee',500.00),(240,108,'Late fee',500.00),(241,109,'Rent December 2026',12000.00),(242,110,'Rent December 2026',12000.00),(243,110,'Garbage collection',200.00),(244,111,'Rent December 2026',12000.00),(245,112,'Rent December 2026',12000.00),(246,113,'Rent December 2026',12500.00),(247,114,'Rent December 2026',12500.00),(248,115,'Rent December 2026',12500.00),(249,116,'Rent December 2026',12500.00),(250,117,'Rent December 2026',12500.00),(251,118,'Rent December 2026',13000.00),(252,119,'Rent December 2026',13000.00),(253,119,'Garbage collection',200.00),(254,120,'Rent December 2026',13000.00),(255,121,'Rent December 2026',13000.00),(256,122,'Rent December 2026',13000.00),(257,123,'Rent December 2026',13000.00),(258,123,'Garbage collection',200.00),(259,124,'Rent December 2026',13500.00),(260,125,'Rent December 2026',13500.00),(261,126,'Rent December 2026',13500.00),(262,127,'Rent December 2026',13500.00),(263,127,'Garbage collection',200.00),(264,128,'Rent December 2026',13500.00),(265,129,'Rent December 2026',13500.00),(266,130,'Deposit — house A1',2250.00),(267,131,'Rent December 2026',20000.00),(268,131,'Garbage',200.00),(269,132,'Deposit — house A2',2250.00),(270,133,'Rent December 2026 (23 of 31 days)',7419.35),(271,133,'Garbage',200.00);
/*!40000 ALTER TABLE `bil_invoice_lines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bil_invoices`
--

DROP TABLE IF EXISTS `bil_invoices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bil_invoices` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int unsigned NOT NULL,
  `number` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `share_token` char(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tenancy_id` int unsigned DEFAULT NULL,
  `tenant_id` int unsigned NOT NULL,
  `unit_id` int unsigned DEFAULT NULL,
  `kind` enum('rent','deposit','other') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'rent',
  `period` char(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `issue_date` date NOT NULL,
  `due_date` date NOT NULL,
  `total` decimal(12,2) NOT NULL DEFAULT '0.00',
  `paid` decimal(12,2) NOT NULL DEFAULT '0.00',
  `balance` decimal(12,2) NOT NULL DEFAULT '0.00',
  `status` enum('unpaid','partial','paid','void') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid',
  `sent_at` datetime DEFAULT NULL,
  `reminded_at` datetime DEFAULT NULL,
  `void_reason` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` int unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `share_token` (`share_token`),
  UNIQUE KEY `uq_inv_no` (`account_id`,`number`),
  KEY `idx_inv_acc` (`account_id`,`status`,`due_date`),
  KEY `idx_inv_ten` (`tenant_id`),
  KEY `idx_inv_period` (`account_id`,`period`)
) ENGINE=InnoDB AUTO_INCREMENT=134 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bil_invoices`
--

LOCK TABLES `bil_invoices` WRITE;
/*!40000 ALTER TABLE `bil_invoices` DISABLE KEYS */;
INSERT INTO `bil_invoices` VALUES (1,1,'INV-0001','48064b1609a7461e146f2d2118576a9b',5,5,7,'rent','2026-08','2026-08-01','2026-08-05',13700.00,13700.00,0.00,'paid','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(2,1,'INV-0002','5d51a1cf5638543610a5fdb07a6e9da2',6,6,8,'rent','2026-08','2026-08-01','2026-08-05',13900.00,0.00,13900.00,'unpaid','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(3,1,'INV-0003','5fe603423037e28240cbd4a1b54e179a',7,7,9,'rent','2026-08','2026-08-01','2026-08-05',14350.00,6900.00,7450.00,'partial','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(4,1,'INV-0004','36b994ac6cbff8e8f205c31221820b93',8,8,11,'rent','2026-08','2026-08-01','2026-08-05',13700.00,13700.00,0.00,'paid','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(5,1,'INV-0005','e252d67c79c3355b0d87964304809d78',9,9,12,'rent','2026-08','2026-08-01','2026-08-05',13550.00,13550.00,0.00,'paid','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(6,1,'INV-0006','613825108070043a6649bbd30a80e54b',10,10,13,'rent','2026-08','2026-08-01','2026-08-05',13600.00,13600.00,0.00,'paid','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(7,1,'INV-0007','63167496f09cdde6813ce7c600c98a26',11,11,14,'rent','2026-08','2026-08-01','2026-08-05',14450.00,7000.00,7450.00,'partial','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(8,1,'INV-0008','020d7275e7cf5458457e0fd1fedd583a',12,12,15,'rent','2026-08','2026-08-01','2026-08-05',14350.00,14350.00,0.00,'paid','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(9,1,'INV-0009','90c5300924116fc76a5ff5b6e0704a01',13,13,16,'rent','2026-08','2026-08-01','2026-08-05',14250.00,6900.00,7350.00,'partial','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(10,1,'INV-0010','7ef85a96ebf055372dacb93c0678d0bd',14,14,17,'rent','2026-08','2026-08-01','2026-08-05',13750.00,13750.00,0.00,'paid','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(11,1,'INV-0011','dd29f1af095eaa6d5e3887196ce85a59',15,15,18,'rent','2026-08','2026-08-01','2026-08-05',14550.00,14550.00,0.00,'paid','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(12,1,'INV-0012','8adfbd14ca3f4afc859e53959549aeae',16,16,19,'rent','2026-08','2026-08-01','2026-08-05',14400.00,14400.00,0.00,'paid','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(13,1,'INV-0013','eb15b26a75ccd0b1b502926b0ca3d341',17,17,20,'rent','2026-08','2026-08-01','2026-08-05',15050.00,0.00,15050.00,'unpaid','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(14,1,'INV-0014','8fd7149150f674dfaf849c66ed6aa06c',18,18,21,'rent','2026-08','2026-08-01','2026-08-05',14550.00,14550.00,0.00,'paid','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(15,1,'INV-0015','4d83de2772853bffcdf7647dc742fb50',19,19,22,'rent','2026-08','2026-08-01','2026-08-05',14300.00,14300.00,0.00,'paid','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(16,1,'INV-0016','ba73275cd569592aee670fca2aec5eda',20,20,23,'rent','2026-08','2026-08-01','2026-08-05',14850.00,14850.00,0.00,'paid','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(17,1,'INV-0017','ca485ed16498bbb3e08152a5f12d49eb',21,21,24,'rent','2026-08','2026-08-01','2026-08-05',14100.00,14100.00,0.00,'paid','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(18,1,'INV-0018','7833fcfcf507e82de4d356c9b25452e3',1,1,1,'rent','2026-08','2026-08-01','2026-08-05',13250.00,0.00,13250.00,'unpaid','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(19,1,'INV-0019','8d30ca6ce58b22285f81fc494b9da666',2,2,2,'rent','2026-08','2026-08-01','2026-08-05',13400.00,13400.00,0.00,'paid','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(20,1,'INV-0020','b8ac89f38cd88b3ea7e1935ae92eb8b8',3,3,3,'rent','2026-08','2026-08-01','2026-08-05',12900.00,12900.00,0.00,'paid','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(21,1,'INV-0021','cc8a93f889a32ca1583db8ce8df01a67',4,4,4,'rent','2026-08','2026-08-01','2026-08-05',13200.00,13200.00,0.00,'paid','2026-08-01 08:05:00',NULL,NULL,NULL,'2026-08-01 08:00:00'),(22,1,'INV-0022','c970c9909f893cbefc23a4b708e83d47',5,5,7,'rent','2026-09','2026-09-01','2026-09-05',13850.00,13850.00,0.00,'paid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(23,1,'INV-0023','a2555cb2c9aa8db948ec567ce1ae1ad0',6,6,8,'rent','2026-09','2026-09-01','2026-09-05',12950.00,12950.00,0.00,'paid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(24,1,'INV-0024','a250971bc73d24e43e979949ed6c0c88',7,7,9,'rent','2026-09','2026-09-01','2026-09-05',13100.00,13100.00,0.00,'paid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(25,1,'INV-0025','69424201f035b9fbfce8d9b78bd9afb1',8,8,11,'rent','2026-09','2026-09-01','2026-09-05',13250.00,13250.00,0.00,'paid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(26,1,'INV-0026','0095f935b6e1b5fe8f5b8b5a80e01da1',9,9,12,'rent','2026-09','2026-09-01','2026-09-05',13250.00,13250.00,0.00,'paid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(27,1,'INV-0027','014b0c365ed3029670045479e7e0c494',10,10,13,'rent','2026-09','2026-09-01','2026-09-05',13900.00,13900.00,0.00,'paid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(28,1,'INV-0028','02f3868ed2ad24023fd0db2d441b3c40',11,11,14,'rent','2026-09','2026-09-01','2026-09-05',13950.00,13950.00,0.00,'paid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(29,1,'INV-0029','f0f951722839598ba9b38a2ca77a5d56',12,12,15,'rent','2026-09','2026-09-01','2026-09-05',13750.00,13750.00,0.00,'paid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(30,1,'INV-0030','8eadfa0db141c2c4ecf346fa11201967',13,13,16,'rent','2026-09','2026-09-01','2026-09-05',13450.00,13450.00,0.00,'paid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(31,1,'INV-0031','2388b756a764bcbf6641e68493d4aa6d',14,14,17,'rent','2026-09','2026-09-01','2026-09-05',13900.00,13900.00,0.00,'paid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(32,1,'INV-0032','5312125aa63ff73510420d154ec5d2fc',15,15,18,'rent','2026-09','2026-09-01','2026-09-05',14400.00,14400.00,0.00,'paid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(33,1,'INV-0033','a48a7dcaa512ad714ab2b1a81a1f08e0',16,16,19,'rent','2026-09','2026-09-01','2026-09-05',14400.00,14400.00,0.00,'paid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(34,1,'INV-0034','7c850713d60531f082e1b550ef8a488d',17,17,20,'rent','2026-09','2026-09-01','2026-09-05',14250.00,14250.00,0.00,'paid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(35,1,'INV-0035','8c0e10802ebb8cb3681602bc8d74f598',18,18,21,'rent','2026-09','2026-09-01','2026-09-05',14550.00,14550.00,0.00,'paid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(36,1,'INV-0036','2257e5694dd8b58f6efdc5edca7cc54b',19,19,22,'rent','2026-09','2026-09-01','2026-09-05',14900.00,14900.00,0.00,'paid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(37,1,'INV-0037','36260861eda83e9d732639146548f054',20,20,23,'rent','2026-09','2026-09-01','2026-09-05',14850.00,14850.00,0.00,'paid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(38,1,'INV-0038','709afcff35b92f33f0d8e4fd9d802484',21,21,24,'rent','2026-09','2026-09-01','2026-09-05',14250.00,14250.00,0.00,'paid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(39,1,'INV-0039','216db7184ae3474d53f05b0233dcea70',1,1,1,'rent','2026-09','2026-09-01','2026-09-05',13100.00,0.00,13100.00,'unpaid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(40,1,'INV-0040','ecbc2285c4b6f3df1b8c0215b940e14f',2,2,2,'rent','2026-09','2026-09-01','2026-09-05',13100.00,13100.00,0.00,'paid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(41,1,'INV-0041','d1cb2cb3d1c31ad10bdfc94d11f8cf1c',3,3,3,'rent','2026-09','2026-09-01','2026-09-05',12600.00,12600.00,0.00,'paid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(42,1,'INV-0042','12bd16b205ce69f0e64a93e157765066',4,4,4,'rent','2026-09','2026-09-01','2026-09-05',12750.00,12750.00,0.00,'paid','2026-09-01 08:05:00',NULL,NULL,NULL,'2026-09-01 08:00:00'),(43,1,'INV-0043','bce858d17ba1c40c67074fdbc3964218',5,5,7,'rent','2026-10','2026-10-01','2026-10-05',14350.00,0.00,14350.00,'unpaid','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(44,1,'INV-0044','74687985514b9fbe04a118aec86d5c17',6,6,8,'rent','2026-10','2026-10-01','2026-10-05',13450.00,0.00,13450.00,'unpaid','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(45,1,'INV-0045','192cd91e6280136235e50f755c076f79',7,7,9,'rent','2026-10','2026-10-01','2026-10-05',13700.00,13700.00,0.00,'paid','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(46,1,'INV-0046','af1539512f701bf54b4213ef6a832b48',8,8,11,'rent','2026-10','2026-10-01','2026-10-05',12950.00,12950.00,0.00,'paid','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(47,1,'INV-0047','4a3f395621820b288469d9184211a3cc',9,9,12,'rent','2026-10','2026-10-01','2026-10-05',12950.00,12950.00,0.00,'paid','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(48,1,'INV-0048','9e610d01e843cbda896d6243db5c0945',10,10,13,'rent','2026-10','2026-10-01','2026-10-05',14050.00,14050.00,0.00,'paid','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(49,1,'INV-0049','48d54bfa8fc4053c18ef14a92685887f',11,11,14,'rent','2026-10','2026-10-01','2026-10-05',13650.00,13650.00,0.00,'paid','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(50,1,'INV-0050','23201887681a13940c710984370bf929',12,12,15,'rent','2026-10','2026-10-01','2026-10-05',13600.00,13600.00,0.00,'paid','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(51,1,'INV-0051','a5b2dd487443a1e3c347f09d3710b494',13,13,16,'rent','2026-10','2026-10-01','2026-10-05',14700.00,0.00,14700.00,'unpaid','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(52,1,'INV-0052','93ebc277eb415671c8dcdbfe6955bfaa',14,14,17,'rent','2026-10','2026-10-01','2026-10-05',14350.00,14350.00,0.00,'paid','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(53,1,'INV-0053','11f135bf4be2dd6b04868fafa8614524',15,15,18,'rent','2026-10','2026-10-01','2026-10-05',14400.00,14400.00,0.00,'paid','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(54,1,'INV-0054','06b36ecc2780dc4f7e43186a07ab1aff',16,16,19,'rent','2026-10','2026-10-01','2026-10-05',13950.00,13950.00,0.00,'paid','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(55,1,'INV-0055','cc4e52f8092cb5ead770c6030b1d0c02',17,17,20,'rent','2026-10','2026-10-01','2026-10-05',14400.00,14400.00,0.00,'paid','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(56,1,'INV-0056','7441af4a9cd025e368736b120e023bf9',18,18,21,'rent','2026-10','2026-10-01','2026-10-05',14850.00,14850.00,0.00,'paid','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(57,1,'INV-0057','7a9b03ea8d2cc85149bd20d241d3c340',19,19,22,'rent','2026-10','2026-10-01','2026-10-05',14750.00,14750.00,0.00,'paid','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(58,1,'INV-0058','9bff69d6beb15159aa697f0ad9399559',20,20,23,'rent','2026-10','2026-10-01','2026-10-05',14600.00,7100.00,7500.00,'partial','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(59,1,'INV-0059','d7252413b4be8fd04dcfcb3d77a09c47',21,21,24,'rent','2026-10','2026-10-01','2026-10-05',14700.00,14700.00,0.00,'paid','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(60,1,'INV-0060','532a00484167c0624ed8b31a504be910',1,1,1,'rent','2026-10','2026-10-01','2026-10-05',13050.00,13050.00,0.00,'paid','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(61,1,'INV-0061','dd6b983c56ccc473d7a0c6f3b3ea0eee',2,2,2,'rent','2026-10','2026-10-01','2026-10-05',13900.00,0.00,13900.00,'unpaid','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(62,1,'INV-0062','28609d52400d04f62fd727582cae2339',3,3,3,'rent','2026-10','2026-10-01','2026-10-05',12600.00,12600.00,0.00,'paid','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(63,1,'INV-0063','17b82c8fa67120e0efc8fc8faeeb4534',4,4,4,'rent','2026-10','2026-10-01','2026-10-05',12750.00,12750.00,0.00,'paid','2026-10-01 08:05:00',NULL,NULL,NULL,'2026-10-01 08:00:00'),(64,1,'INV-0064','799f54bf4ed07a35339dc5bb7f0164ff',5,5,7,'rent','2026-11','2026-11-01','2026-11-05',13700.00,13700.00,0.00,'paid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(65,1,'INV-0065','83e8441efa145bbf40e9cfb31971d7d9',6,6,8,'rent','2026-11','2026-11-01','2026-11-05',12950.00,12950.00,0.00,'paid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(66,1,'INV-0066','747068747d53aef89b4fdbf31995ea78',7,7,9,'rent','2026-11','2026-11-01','2026-11-05',13700.00,13700.00,0.00,'paid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(67,1,'INV-0067','d48f4892551f28946fa78d87913a7006',8,8,11,'rent','2026-11','2026-11-01','2026-11-05',14200.00,0.00,14200.00,'unpaid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(68,1,'INV-0068','881c3ecce9bea28f0e79aeb1381c1991',9,9,12,'rent','2026-11','2026-11-01','2026-11-05',13700.00,13700.00,0.00,'paid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(69,1,'INV-0069','734cef74fdc922b33d5618c0d5e56459',10,10,13,'rent','2026-11','2026-11-01','2026-11-05',14850.00,0.00,14850.00,'unpaid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(70,1,'INV-0070','664c13fed32ab28d9583f0b29711ed0c',11,11,14,'rent','2026-11','2026-11-01','2026-11-05',14600.00,0.00,14600.00,'unpaid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(71,1,'INV-0071','038ef57ec73445959310622d6abc021e',12,12,15,'rent','2026-11','2026-11-01','2026-11-05',13900.00,13900.00,0.00,'paid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(72,1,'INV-0072','7a9c70c3e3ac843492701baefe7bb57b',13,13,16,'rent','2026-11','2026-11-01','2026-11-05',14350.00,14350.00,0.00,'paid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(73,1,'INV-0073','883048bfe9cf57c42464bb32f6fec9c6',14,14,17,'rent','2026-11','2026-11-01','2026-11-05',13750.00,13750.00,0.00,'paid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(74,1,'INV-0074','aa5c36ee5a41aa68dc46cd253335fb03',15,15,18,'rent','2026-11','2026-11-01','2026-11-05',14150.00,0.00,14150.00,'unpaid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(75,1,'INV-0075','21082c4789005b2878c101569bc0f6b3',16,16,19,'rent','2026-11','2026-11-01','2026-11-05',14700.00,14700.00,0.00,'paid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(76,1,'INV-0076','f279a1e6c08449fd871011c9c8cd2f29',17,17,20,'rent','2026-11','2026-11-01','2026-11-05',14700.00,14700.00,0.00,'paid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(77,1,'INV-0077','88c1d54bc384f8a63a9d14624672d03e',18,18,21,'rent','2026-11','2026-11-01','2026-11-05',14850.00,14850.00,0.00,'paid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(78,1,'INV-0078','3daa36f524f0d09b004d23a5e223d5a7',19,19,22,'rent','2026-11','2026-11-01','2026-11-05',15100.00,0.00,15100.00,'unpaid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(79,1,'INV-0079','52189078fcb35c8ddffba774c2206a35',20,20,23,'rent','2026-11','2026-11-01','2026-11-05',13950.00,13950.00,0.00,'paid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(80,1,'INV-0080','e426f61e90865417e65da7e79bd5bc0e',21,21,24,'rent','2026-11','2026-11-01','2026-11-05',13950.00,13950.00,0.00,'paid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(81,1,'INV-0081','84ded7db417a28ce529144ce0045813b',1,1,1,'rent','2026-11','2026-11-01','2026-11-05',13200.00,13200.00,0.00,'paid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(82,1,'INV-0082','ce8079b92b0743779225bfa9f66d985a',2,2,2,'rent','2026-11','2026-11-01','2026-11-05',12950.00,12950.00,0.00,'paid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(83,1,'INV-0083','bf2dcce8949b2f7cfba16534ad491d4f',3,3,3,'rent','2026-11','2026-11-01','2026-11-05',12600.00,12600.00,0.00,'paid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(84,1,'INV-0084','250c7cbf93aa914cda718699d3ab25bb',4,4,4,'rent','2026-11','2026-11-01','2026-11-05',13850.00,0.00,13850.00,'unpaid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(85,2,'INV-0001','a804bebbb8f9b75902d692fb59b4a1cb',22,22,25,'rent','2026-09','2026-09-01','2026-09-05',7500.00,7500.00,0.00,'paid',NULL,NULL,NULL,NULL,'2026-09-01 08:00:00'),(86,2,'INV-0002','7439b230b5d588ef3b2bfd3f34876287',23,23,28,'rent','2026-09','2026-09-01','2026-09-05',7500.00,7500.00,0.00,'paid',NULL,NULL,NULL,NULL,'2026-09-01 08:00:00'),(87,2,'INV-0003','3790421f05ab90bb4e656862a44d6558',24,24,29,'rent','2026-09','2026-09-01','2026-09-05',7500.00,7500.00,0.00,'paid',NULL,NULL,NULL,NULL,'2026-09-01 08:00:00'),(88,2,'INV-0004','5f37ab24a8f4af83f774e9443d097612',25,25,30,'rent','2026-09','2026-09-01','2026-09-05',7700.00,7700.00,0.00,'paid',NULL,NULL,NULL,NULL,'2026-09-01 08:00:00'),(89,2,'INV-0005','117e4f4d315aa2d85a52667e6fe4288c',26,26,33,'rent','2026-09','2026-09-01','2026-09-05',7500.00,7500.00,0.00,'paid',NULL,NULL,NULL,NULL,'2026-09-01 08:00:00'),(90,2,'INV-0006','50c8d69729cd29fb917bfc10de4db9c0',27,27,34,'rent','2026-09','2026-09-01','2026-09-05',7700.00,7700.00,0.00,'paid',NULL,NULL,NULL,NULL,'2026-09-01 08:00:00'),(91,2,'INV-0007','4a60a013c2bb6b042dd66a870dd580ef',22,22,25,'rent','2026-10','2026-10-01','2026-10-05',7500.00,3800.00,3700.00,'partial',NULL,NULL,NULL,NULL,'2026-10-01 08:00:00'),(92,2,'INV-0008','0d720d6522da6770dcc44c087eb89a1d',23,23,28,'rent','2026-10','2026-10-01','2026-10-05',7500.00,0.00,7500.00,'unpaid',NULL,NULL,NULL,NULL,'2026-10-01 08:00:00'),(93,2,'INV-0009','d80c29476d881797ed91d940de035ccb',24,24,29,'rent','2026-10','2026-10-01','2026-10-05',7500.00,7500.00,0.00,'paid',NULL,NULL,NULL,NULL,'2026-10-01 08:00:00'),(94,2,'INV-0010','3b10ce1c446396b509d23a28992e6162',25,25,30,'rent','2026-10','2026-10-01','2026-10-05',7700.00,7700.00,0.00,'paid',NULL,NULL,NULL,NULL,'2026-10-01 08:00:00'),(95,2,'INV-0011','8b181f26a195271cc00f370e4d5e7e44',26,26,33,'rent','2026-10','2026-10-01','2026-10-05',7500.00,3800.00,3700.00,'partial',NULL,NULL,NULL,NULL,'2026-10-01 08:00:00'),(96,2,'INV-0012','04ea248507e25ba3415553f4a08f164d',27,27,34,'rent','2026-10','2026-10-01','2026-10-05',7700.00,7700.00,0.00,'paid',NULL,NULL,NULL,NULL,'2026-10-01 08:00:00'),(97,2,'INV-0013','4705f68e6eeb4e0d0d9684134341f102',22,22,25,'rent','2026-11','2026-11-01','2026-11-05',7500.00,7500.00,0.00,'paid',NULL,NULL,NULL,NULL,'2026-11-01 08:00:00'),(98,2,'INV-0014','faefce4306cc7870bfd4d3f76181b324',23,23,28,'rent','2026-11','2026-11-01','2026-11-05',7500.00,7500.00,0.00,'paid',NULL,NULL,NULL,NULL,'2026-11-01 08:00:00'),(99,2,'INV-0015','b870936a38d3d82aa8e886215d578443',24,24,29,'rent','2026-11','2026-11-01','2026-11-05',7500.00,0.00,7500.00,'unpaid',NULL,NULL,NULL,NULL,'2026-11-01 08:00:00'),(100,2,'INV-0016','9a0be668a42370e241674919618eead4',25,25,30,'rent','2026-11','2026-11-01','2026-11-05',7700.00,7700.00,0.00,'paid',NULL,NULL,NULL,NULL,'2026-11-01 08:00:00'),(101,2,'INV-0017','36f0365492b66484321df3c1aec27bb1',26,26,33,'rent','2026-11','2026-11-01','2026-11-05',7500.00,7500.00,0.00,'paid',NULL,NULL,NULL,NULL,'2026-11-01 08:00:00'),(102,2,'INV-0018','e60979b9d0439645a07f55e0d1bf3cad',27,27,34,'rent','2026-11','2026-11-01','2026-11-05',7700.00,7700.00,0.00,'paid',NULL,NULL,NULL,NULL,'2026-11-01 08:00:00'),(103,3,'INV-0001','59b0731ce33ddb2d1d6d497b83ffd748',28,28,39,'rent','2026-11','2026-11-01','2026-11-05',11200.00,11200.00,0.00,'paid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(104,3,'INV-0002','ceb776deefcef7445cf24e5de4677ba9',29,29,41,'rent','2026-11','2026-11-01','2026-11-05',11700.00,0.00,11700.00,'unpaid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(105,3,'INV-0003','93c5dab856800f21349d6a5431434d11',30,30,42,'rent','2026-11','2026-11-01','2026-11-05',10750.00,10750.00,0.00,'paid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(106,3,'INV-0004','62f4cedf6059a2183b64546652f77685',31,31,43,'rent','2026-11','2026-11-01','2026-11-05',11850.00,11850.00,0.00,'paid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(107,3,'INV-0005','2aeb7e9d9fa245ba9c263a95f1df9aa0',32,32,44,'rent','2026-11','2026-11-01','2026-11-05',11850.00,11850.00,0.00,'paid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(108,3,'INV-0006','941ec153e623b8f87cc7b4febb86d06b',33,33,45,'rent','2026-11','2026-11-01','2026-11-05',11900.00,0.00,11900.00,'unpaid','2026-11-01 08:05:00',NULL,NULL,NULL,'2026-11-01 08:00:00'),(109,1,'INV-0085','a5c1bfa94438b916ee9ce4597e2fb9eb',1,1,1,'rent','2026-12','2026-12-01','2026-12-05',12000.00,0.00,12000.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:01'),(110,1,'INV-0086','a3ac19e74abf7c5f82da717956b9d0cd',2,2,2,'rent','2026-12','2026-12-01','2026-12-05',12200.00,0.00,12200.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:02'),(111,1,'INV-0087','b1ebda958d0a77316e56b5054fc84f92',3,3,3,'rent','2026-12','2026-12-01','2026-12-05',12000.00,0.00,12000.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:02'),(112,1,'INV-0088','d179a13c5d0013a3d18fc37a609880e8',4,4,4,'rent','2026-12','2026-12-01','2026-12-05',12000.00,0.00,12000.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:02'),(113,1,'INV-0089','d93b0217b0aab44e2c3e25c152415a6e',5,5,7,'rent','2026-12','2026-12-01','2026-12-05',12500.00,0.00,12500.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:02'),(114,1,'INV-0090','3bc237d05151eeda3b8eba6d83cf9fe1',6,6,8,'rent','2026-12','2026-12-01','2026-12-05',12500.00,0.00,12500.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:02'),(115,1,'INV-0091','04d93b6788d24bc99d018f681d0cc20b',7,7,9,'rent','2026-12','2026-12-01','2026-12-05',12500.00,0.00,12500.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:02'),(116,1,'INV-0092','5a82be4973f368d67ad23f0c4c6f3f1c',8,8,11,'rent','2026-12','2026-12-01','2026-12-05',12500.00,0.00,12500.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:02'),(117,1,'INV-0093','65d4c1b59ea01a8e42609bbfe09333f9',9,9,12,'rent','2026-12','2026-12-01','2026-12-05',12500.00,0.00,12500.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:02'),(118,1,'INV-0094','1dd4bee6592a5b392d36c164a77e797e',10,10,13,'rent','2026-12','2026-12-01','2026-12-05',13000.00,0.00,13000.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:02'),(119,1,'INV-0095','48088c63adcad5045b0cae7f72716595',11,11,14,'rent','2026-12','2026-12-01','2026-12-05',13200.00,0.00,13200.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:02'),(120,1,'INV-0096','f6eb99f404a8923dea548dacae94728e',12,12,15,'rent','2026-12','2026-12-01','2026-12-05',13000.00,0.00,13000.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:02'),(121,1,'INV-0097','ecde8da8c40fae1f4583914573e35d91',13,13,16,'rent','2026-12','2026-12-01','2026-12-05',13000.00,0.00,13000.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:02'),(122,1,'INV-0098','28c11d9122938f8cc337506796f04929',14,14,17,'rent','2026-12','2026-12-01','2026-12-05',13000.00,0.00,13000.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:02'),(123,1,'INV-0099','a8f1392fb19fd82b8952d05acd9b234a',15,15,18,'rent','2026-12','2026-12-01','2026-12-05',13200.00,0.00,13200.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:02'),(124,1,'INV-0100','83dc5f69816a646c2417f983999d4451',16,16,19,'rent','2026-12','2026-12-01','2026-12-05',13500.00,0.00,13500.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:02'),(125,1,'INV-0101','41df1fb291af08ed41c391e34a5d585a',17,17,20,'rent','2026-12','2026-12-01','2026-12-05',13500.00,0.00,13500.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:02'),(126,1,'INV-0102','fc8e066305da2736e502689b320c4f60',18,18,21,'rent','2026-12','2026-12-01','2026-12-05',13500.00,0.00,13500.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:02'),(127,1,'INV-0103','3ae85d51d912a4c4248928acd43c9e05',19,19,22,'rent','2026-12','2026-12-01','2026-12-05',13700.00,0.00,13700.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:02'),(128,1,'INV-0104','fe7f7b184b0ea2e7f856ddafa655a313',20,20,23,'rent','2026-12','2026-12-01','2026-12-05',13500.00,0.00,13500.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:02'),(129,1,'INV-0105','8900241fc51851b0eab1ffc23c538b8e',21,21,24,'rent','2026-12','2026-12-01','2026-12-05',13500.00,0.00,13500.00,'unpaid','2026-12-01 08:10:02',NULL,NULL,NULL,'2026-12-01 08:10:02'),(130,4,'INV-0001','a5af2cddcc12adb302b082094461c6ff',34,34,55,'deposit',NULL,'2026-12-01','2026-12-01',2250.00,2250.00,0.00,'paid','2026-12-01 14:41:30',NULL,NULL,5,'2026-12-01 14:41:30'),(131,4,'INV-0002','6df062c5091d5dbd8c9c4e5eb9f3b0f6',34,34,55,'rent','2026-12','2026-12-01','2026-12-01',20200.00,20200.00,0.00,'paid','2026-12-01 14:41:30',NULL,NULL,5,'2026-12-01 14:41:30'),(132,4,'INV-0003','04d2b4f799902da29d3c1560181f2211',35,35,56,'deposit',NULL,'2026-12-09','2026-12-09',2250.00,0.00,2250.00,'unpaid','2026-12-09 19:56:01',NULL,NULL,5,'2026-12-09 19:56:01'),(133,4,'INV-0004','8832e9e4868bb399ed250a6c3b023556',35,35,56,'rent','2026-12','2026-12-09','2026-12-09',7619.35,0.00,7619.35,'unpaid','2026-12-09 19:56:01',NULL,NULL,5,'2026-12-09 19:56:01');
/*!40000 ALTER TABLE `bil_invoices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bil_payments`
--

DROP TABLE IF EXISTS `bil_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bil_payments` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int unsigned NOT NULL,
  `number` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tenant_id` int unsigned DEFAULT NULL,
  `amount` decimal(12,2) NOT NULL,
  `method` enum('cash','mpesa','bank','card','other') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'mpesa',
  `reference` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payer_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payer_phone` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_ref` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source` enum('manual','mpesa_auto','tenant_app') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'manual',
  `is_test` tinyint(1) NOT NULL DEFAULT '0',
  `allocated` decimal(12,2) NOT NULL DEFAULT '0.00',
  `to_credit` decimal(12,2) NOT NULL DEFAULT '0.00',
  `status` enum('matched','unmatched','reversed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'matched',
  `paid_at` datetime NOT NULL,
  `notes` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `recorded_by` int unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_pay_no` (`account_id`,`number`),
  KEY `idx_pay_acc` (`account_id`,`paid_at`),
  KEY `idx_pay_ref` (`account_id`,`reference`)
) ENGINE=InnoDB AUTO_INCREMENT=95 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bil_payments`
--

LOCK TABLES `bil_payments` WRITE;
/*!40000 ALTER TABLE `bil_payments` DISABLE KEYS */;
INSERT INTO `bil_payments` VALUES (1,1,'RCT-0001',5,13700.00,'mpesa','S267XAM4TWC',NULL,'+254700129801',NULL,'mpesa_auto',0,13700.00,0.00,'matched','2026-08-07 15:24:00',NULL,NULL,'2026-11-24 16:41:00'),(2,1,'RCT-0002',7,6900.00,'mpesa','S26A73H6YN4',NULL,'+254700139264',NULL,'mpesa_auto',0,6900.00,0.00,'matched','2026-08-01 21:27:00',NULL,NULL,'2026-11-24 16:41:00'),(3,1,'RCT-0003',8,13700.00,'mpesa','S266Q9G1G5X',NULL,'+254700146261',NULL,'mpesa_auto',0,13700.00,0.00,'matched','2026-08-10 08:29:00',NULL,NULL,'2026-11-24 16:41:00'),(4,1,'RCT-0004',9,13550.00,'mpesa','S2610ZW17ZH',NULL,'+254700148480',NULL,'mpesa_auto',0,13550.00,0.00,'matched','2026-08-12 13:17:00',NULL,NULL,'2026-11-24 16:41:00'),(5,1,'RCT-0005',10,13600.00,'mpesa','S263YMMN0KG',NULL,'+254700154261',NULL,'mpesa_auto',0,13600.00,0.00,'matched','2026-08-04 08:22:00',NULL,NULL,'2026-11-24 16:41:00'),(6,1,'RCT-0006',11,7000.00,'mpesa','S267N8T839D',NULL,'+254700156529',NULL,'mpesa_auto',0,7000.00,0.00,'matched','2026-08-12 12:47:00',NULL,NULL,'2026-11-24 16:41:00'),(7,1,'RCT-0007',12,14350.00,'mpesa','S26YJSK44ND',NULL,'+254700160225',NULL,'mpesa_auto',0,14350.00,0.00,'matched','2026-08-01 14:10:00',NULL,NULL,'2026-11-24 16:41:00'),(8,1,'RCT-0008',13,6900.00,'cash',NULL,NULL,'+254700165171',NULL,'manual',0,6900.00,0.00,'matched','2026-08-06 14:29:00',NULL,NULL,'2026-11-24 16:41:00'),(9,1,'RCT-0009',14,13750.00,'mpesa','S26YDH632X7',NULL,'+254700169977',NULL,'mpesa_auto',0,13750.00,0.00,'matched','2026-08-12 08:33:00',NULL,NULL,'2026-11-24 16:41:00'),(10,1,'RCT-0010',15,14550.00,'mpesa','S26H3E59W9S',NULL,'+254700179311',NULL,'mpesa_auto',0,14550.00,0.00,'matched','2026-08-05 14:21:00',NULL,NULL,'2026-11-24 16:41:00'),(11,1,'RCT-0011',16,14400.00,'mpesa','S266ZPYY6NQ',NULL,'+254700187939',NULL,'mpesa_auto',0,14400.00,0.00,'matched','2026-08-06 21:04:00',NULL,NULL,'2026-11-24 16:41:00'),(12,1,'RCT-0012',18,14550.00,'cash',NULL,NULL,'+254700201727',NULL,'manual',0,14550.00,0.00,'matched','2026-08-02 20:00:00',NULL,NULL,'2026-11-24 16:41:00'),(13,1,'RCT-0013',19,14300.00,'cash',NULL,NULL,'+254700207751',NULL,'manual',0,14300.00,0.00,'matched','2026-08-02 20:48:00',NULL,NULL,'2026-11-24 16:41:00'),(14,1,'RCT-0014',20,14850.00,'mpesa','S268P9PDQ7L',NULL,'+254700210576',NULL,'mpesa_auto',0,14850.00,0.00,'matched','2026-08-12 21:00:00',NULL,NULL,'2026-11-24 16:41:00'),(15,1,'RCT-0015',21,14100.00,'mpesa','S26MKU9ZL51',NULL,'+254700220211',NULL,'mpesa_auto',0,14100.00,0.00,'matched','2026-08-03 11:23:00',NULL,NULL,'2026-11-24 16:41:00'),(16,1,'RCT-0016',2,13400.00,'mpesa','S26D49GF801',NULL,'+254700112649',NULL,'mpesa_auto',0,13400.00,0.00,'matched','2026-08-10 14:22:00',NULL,NULL,'2026-11-24 16:41:00'),(17,1,'RCT-0017',3,12900.00,'mpesa','S26JEFGQLVH',NULL,'+254700113803',NULL,'mpesa_auto',0,12900.00,0.00,'matched','2026-08-11 08:56:00',NULL,NULL,'2026-11-24 16:41:00'),(18,1,'RCT-0018',4,13200.00,'mpesa','S26ZYDGAU4X',NULL,'+254700120888',NULL,'mpesa_auto',0,13200.00,0.00,'matched','2026-08-09 12:35:00',NULL,NULL,'2026-11-24 16:41:00'),(19,1,'RCT-0019',5,13850.00,'mpesa','S26TSNS2EDH',NULL,'+254700129801',NULL,'mpesa_auto',0,13850.00,0.00,'matched','2026-09-03 11:25:00',NULL,NULL,'2026-11-24 16:41:01'),(20,1,'RCT-0020',6,12950.00,'mpesa','S26FWJVUJ6N',NULL,'+254700134859',NULL,'mpesa_auto',0,12950.00,0.00,'matched','2026-09-09 17:14:00',NULL,NULL,'2026-11-24 16:41:01'),(21,1,'RCT-0021',7,13100.00,'mpesa','S26LHBUWNNE',NULL,'+254700139264',NULL,'mpesa_auto',0,13100.00,0.00,'matched','2026-09-10 20:23:00',NULL,NULL,'2026-11-24 16:41:01'),(22,1,'RCT-0022',8,13250.00,'mpesa','S26KFHFP59F',NULL,'+254700146261',NULL,'mpesa_auto',0,13250.00,0.00,'matched','2026-09-11 15:43:00',NULL,NULL,'2026-11-24 16:41:01'),(23,1,'RCT-0023',9,13250.00,'mpesa','S26BKWTB347',NULL,'+254700148480',NULL,'mpesa_auto',0,13250.00,0.00,'matched','2026-09-12 15:19:00',NULL,NULL,'2026-11-24 16:41:01'),(24,1,'RCT-0024',10,13900.00,'mpesa','S26MZHK5DFY',NULL,'+254700154261',NULL,'mpesa_auto',0,13900.00,0.00,'matched','2026-09-04 20:30:00',NULL,NULL,'2026-11-24 16:41:01'),(25,1,'RCT-0025',11,13950.00,'mpesa','S26YQQCTUEN',NULL,'+254700156529',NULL,'mpesa_auto',0,13950.00,0.00,'matched','2026-09-02 18:39:00',NULL,NULL,'2026-11-24 16:41:01'),(26,1,'RCT-0026',12,13750.00,'mpesa','S26W6S1YJQH',NULL,'+254700160225',NULL,'mpesa_auto',0,13750.00,0.00,'matched','2026-09-07 09:45:00',NULL,NULL,'2026-11-24 16:41:01'),(27,1,'RCT-0027',13,13450.00,'mpesa','S26AY9HU2ZJ',NULL,'+254700165171',NULL,'mpesa_auto',0,13450.00,0.00,'matched','2026-09-10 20:48:00',NULL,NULL,'2026-11-24 16:41:01'),(28,1,'RCT-0028',14,13900.00,'cash',NULL,NULL,'+254700169977',NULL,'manual',0,13900.00,0.00,'matched','2026-09-09 09:20:00',NULL,NULL,'2026-11-24 16:41:01'),(29,1,'RCT-0029',15,14400.00,'mpesa','S2612X8YACV',NULL,'+254700179311',NULL,'mpesa_auto',0,14400.00,0.00,'matched','2026-09-12 14:02:00',NULL,NULL,'2026-11-24 16:41:01'),(30,1,'RCT-0030',16,14400.00,'mpesa','S2639794TNV',NULL,'+254700187939',NULL,'mpesa_auto',0,14400.00,0.00,'matched','2026-09-12 14:14:00',NULL,NULL,'2026-11-24 16:41:01'),(31,1,'RCT-0031',17,14250.00,'cash',NULL,NULL,'+254700193357',NULL,'manual',0,14250.00,0.00,'matched','2026-09-12 21:13:00',NULL,NULL,'2026-11-24 16:41:01'),(32,1,'RCT-0032',18,14550.00,'mpesa','S26JWHAZM72',NULL,'+254700201727',NULL,'mpesa_auto',0,14550.00,0.00,'matched','2026-09-06 14:50:00',NULL,NULL,'2026-11-24 16:41:01'),(33,1,'RCT-0033',19,14900.00,'mpesa','S26KHFWRKP5',NULL,'+254700207751',NULL,'mpesa_auto',0,14900.00,0.00,'matched','2026-09-11 13:48:00',NULL,NULL,'2026-11-24 16:41:01'),(34,1,'RCT-0034',20,14850.00,'mpesa','S26AZNJPGHW',NULL,'+254700210576',NULL,'mpesa_auto',0,14850.00,0.00,'matched','2026-09-02 07:12:00',NULL,NULL,'2026-11-24 16:41:01'),(35,1,'RCT-0035',21,14250.00,'mpesa','S264NVYHR2Y',NULL,'+254700220211',NULL,'mpesa_auto',0,14250.00,0.00,'matched','2026-09-10 14:21:00',NULL,NULL,'2026-11-24 16:41:01'),(36,1,'RCT-0036',2,13100.00,'mpesa','S26ZN6ZGF07',NULL,'+254700112649',NULL,'mpesa_auto',0,13100.00,0.00,'matched','2026-09-06 10:56:00',NULL,NULL,'2026-11-24 16:41:01'),(37,1,'RCT-0037',3,12600.00,'mpesa','S26AMNV06JH',NULL,'+254700113803',NULL,'mpesa_auto',0,12600.00,0.00,'matched','2026-09-04 07:00:00',NULL,NULL,'2026-11-24 16:41:01'),(38,1,'RCT-0038',4,12750.00,'mpesa','S26VZPNCXYY',NULL,'+254700120888',NULL,'mpesa_auto',0,12750.00,0.00,'matched','2026-09-04 11:12:00',NULL,NULL,'2026-11-24 16:41:01'),(39,1,'RCT-0039',7,13700.00,'mpesa','S265BQ40K0Y',NULL,'+254700139264',NULL,'mpesa_auto',0,13700.00,0.00,'matched','2026-10-05 09:14:00',NULL,NULL,'2026-11-24 16:41:01'),(40,1,'RCT-0040',8,12950.00,'cash',NULL,NULL,'+254700146261',NULL,'manual',0,12950.00,0.00,'matched','2026-10-05 15:33:00',NULL,NULL,'2026-11-24 16:41:01'),(41,1,'RCT-0041',9,12950.00,'cash',NULL,NULL,'+254700148480',NULL,'manual',0,12950.00,0.00,'matched','2026-10-03 14:53:00',NULL,NULL,'2026-11-24 16:41:01'),(42,1,'RCT-0042',10,14050.00,'mpesa','S262BFT575H',NULL,'+254700154261',NULL,'mpesa_auto',0,14050.00,0.00,'matched','2026-10-10 08:46:00',NULL,NULL,'2026-11-24 16:41:01'),(43,1,'RCT-0043',11,13650.00,'mpesa','S26J61H5D6R',NULL,'+254700156529',NULL,'mpesa_auto',0,13650.00,0.00,'matched','2026-10-05 19:02:00',NULL,NULL,'2026-11-24 16:41:01'),(44,1,'RCT-0044',12,13600.00,'mpesa','S269VCWPH11',NULL,'+254700160225',NULL,'mpesa_auto',0,13600.00,0.00,'matched','2026-10-11 17:15:00',NULL,NULL,'2026-11-24 16:41:01'),(45,1,'RCT-0045',14,14350.00,'mpesa','S26BL6HZX08',NULL,'+254700169977',NULL,'mpesa_auto',0,14350.00,0.00,'matched','2026-10-02 08:38:00',NULL,NULL,'2026-11-24 16:41:01'),(46,1,'RCT-0046',15,14400.00,'mpesa','S266EVMKCJZ',NULL,'+254700179311',NULL,'mpesa_auto',0,14400.00,0.00,'matched','2026-10-06 21:06:00',NULL,NULL,'2026-11-24 16:41:01'),(47,1,'RCT-0047',16,13950.00,'mpesa','S26GGMY6QER',NULL,'+254700187939',NULL,'mpesa_auto',0,13950.00,0.00,'matched','2026-10-08 18:37:00',NULL,NULL,'2026-11-24 16:41:01'),(48,1,'RCT-0048',17,14400.00,'cash',NULL,NULL,'+254700193357',NULL,'manual',0,14400.00,0.00,'matched','2026-10-09 21:13:00',NULL,NULL,'2026-11-24 16:41:01'),(49,1,'RCT-0049',18,14850.00,'mpesa','S26C1QQAVXQ',NULL,'+254700201727',NULL,'mpesa_auto',0,14850.00,0.00,'matched','2026-10-11 18:02:00',NULL,NULL,'2026-11-24 16:41:01'),(50,1,'RCT-0050',19,14750.00,'mpesa','S26Y2BB8N9U',NULL,'+254700207751',NULL,'mpesa_auto',0,14750.00,0.00,'matched','2026-10-10 16:05:00',NULL,NULL,'2026-11-24 16:41:01'),(51,1,'RCT-0051',20,7100.00,'mpesa','S269XNSYXPC',NULL,'+254700210576',NULL,'mpesa_auto',0,7100.00,0.00,'matched','2026-10-08 11:23:00',NULL,NULL,'2026-11-24 16:41:01'),(52,1,'RCT-0052',21,14700.00,'mpesa','S26WCKXRFRB',NULL,'+254700220211',NULL,'mpesa_auto',0,14700.00,0.00,'matched','2026-10-09 11:36:00',NULL,NULL,'2026-11-24 16:41:01'),(53,1,'RCT-0053',1,13050.00,'mpesa','S26LPAVEJEC',NULL,'+254712345678',NULL,'mpesa_auto',0,13050.00,0.00,'matched','2026-10-02 12:41:00',NULL,NULL,'2026-11-24 16:41:01'),(54,1,'RCT-0054',3,12600.00,'mpesa','S26PQWGE54Z',NULL,'+254700113803',NULL,'mpesa_auto',0,12600.00,0.00,'matched','2026-10-05 09:55:00',NULL,NULL,'2026-11-24 16:41:01'),(55,1,'RCT-0055',4,12750.00,'mpesa','S26QHPGWRHS',NULL,'+254700120888',NULL,'mpesa_auto',0,12750.00,0.00,'matched','2026-10-08 16:02:00',NULL,NULL,'2026-11-24 16:41:01'),(56,1,'RCT-0056',5,13700.00,'mpesa','S265RGR90E7',NULL,'+254700129801',NULL,'mpesa_auto',0,13700.00,0.00,'matched','2026-11-08 12:00:00',NULL,NULL,'2026-11-24 16:41:02'),(57,1,'RCT-0057',6,12950.00,'mpesa','S26ALLWQA3W',NULL,'+254700134859',NULL,'mpesa_auto',0,12950.00,0.00,'matched','2026-11-09 08:07:00',NULL,NULL,'2026-11-24 16:41:02'),(58,1,'RCT-0058',7,13700.00,'mpesa','S2657QRQM3A',NULL,'+254700139264',NULL,'mpesa_auto',0,13700.00,0.00,'matched','2026-11-02 10:54:00',NULL,NULL,'2026-11-24 16:41:02'),(59,1,'RCT-0059',9,13700.00,'cash',NULL,NULL,'+254700148480',NULL,'manual',0,13700.00,0.00,'matched','2026-11-24 17:12:00',NULL,NULL,'2026-11-24 16:41:02'),(60,1,'RCT-0060',12,13900.00,'mpesa','S26CP3FFHNQ',NULL,'+254700160225',NULL,'mpesa_auto',0,13900.00,0.00,'matched','2026-11-13 07:46:00',NULL,NULL,'2026-11-24 16:41:02'),(61,1,'RCT-0061',13,14350.00,'mpesa','S26J6WV6ZGH',NULL,'+254700165171',NULL,'mpesa_auto',0,14350.00,0.00,'matched','2026-11-09 15:54:00',NULL,NULL,'2026-11-24 16:41:02'),(62,1,'RCT-0062',14,13750.00,'mpesa','S26KUP8MJ85',NULL,'+254700169977',NULL,'mpesa_auto',0,13750.00,0.00,'matched','2026-11-22 13:34:00',NULL,NULL,'2026-11-24 16:41:02'),(63,1,'RCT-0063',16,14700.00,'mpesa','S269VR1R33Y',NULL,'+254700187939',NULL,'mpesa_auto',0,14700.00,0.00,'matched','2026-11-05 16:34:00',NULL,NULL,'2026-11-24 16:41:02'),(64,1,'RCT-0064',17,14700.00,'mpesa','S26G8RLD80B',NULL,'+254700193357',NULL,'mpesa_auto',0,14700.00,0.00,'matched','2026-11-09 15:38:00',NULL,NULL,'2026-11-24 16:41:02'),(65,1,'RCT-0065',18,14850.00,'mpesa','S262VQ4WQ5K',NULL,'+254700201727',NULL,'mpesa_auto',0,14850.00,0.00,'matched','2026-11-15 15:02:00',NULL,NULL,'2026-11-24 16:41:02'),(66,1,'RCT-0066',20,13950.00,'mpesa','S26FMWE01UC',NULL,'+254700210576',NULL,'mpesa_auto',0,13950.00,0.00,'matched','2026-11-09 09:56:00',NULL,NULL,'2026-11-24 16:41:02'),(67,1,'RCT-0067',21,13950.00,'mpesa','S264T1UXW03',NULL,'+254700220211',NULL,'mpesa_auto',0,13950.00,0.00,'matched','2026-11-05 19:28:00',NULL,NULL,'2026-11-24 16:41:02'),(68,1,'RCT-0068',1,13200.00,'cash',NULL,NULL,'+254712345678',NULL,'manual',0,13200.00,0.00,'matched','2026-11-04 16:01:00',NULL,NULL,'2026-11-24 16:41:02'),(69,1,'RCT-0069',2,12950.00,'cash',NULL,NULL,'+254700112649',NULL,'manual',0,12950.00,0.00,'matched','2026-11-18 07:02:00',NULL,NULL,'2026-11-24 16:41:02'),(70,1,'RCT-0070',3,12600.00,'mpesa','S2611AHELH9',NULL,'+254700113803',NULL,'mpesa_auto',0,12600.00,0.00,'matched','2026-11-10 20:26:00',NULL,NULL,'2026-11-24 16:41:02'),(71,1,'RCT-0071',NULL,6500.00,'mpesa','SDEMOC74AV','JOHN OUMA','+254722000111','G7','mpesa_auto',0,0.00,0.00,'unmatched','2026-11-24 14:41:02',NULL,NULL,'2026-11-24 16:41:02'),(72,2,'RCT-0001',22,7500.00,'mpesa','S26N57A6F6E',NULL,'+254723456789',NULL,'manual',0,7500.00,0.00,'matched','2026-09-09 16:22:00',NULL,NULL,'2026-11-24 16:41:02'),(73,2,'RCT-0002',23,7500.00,'mpesa','S26MEFSSN81',NULL,'+254700227050',NULL,'manual',0,7500.00,0.00,'matched','2026-09-12 12:36:00',NULL,NULL,'2026-11-24 16:41:02'),(74,2,'RCT-0003',24,7500.00,'mpesa','S269CS8Y2RP',NULL,'+254700234474',NULL,'manual',0,7500.00,0.00,'matched','2026-09-11 14:55:00',NULL,NULL,'2026-11-24 16:41:02'),(75,2,'RCT-0004',25,7700.00,'mpesa','S26T5P440T3',NULL,'+254700239528',NULL,'manual',0,7700.00,0.00,'matched','2026-09-12 21:23:00',NULL,NULL,'2026-11-24 16:41:02'),(76,2,'RCT-0005',26,7500.00,'mpesa','S26ASZ3EM1U',NULL,'+254700244661',NULL,'manual',0,7500.00,0.00,'matched','2026-09-01 12:33:00',NULL,NULL,'2026-11-24 16:41:02'),(77,2,'RCT-0006',27,7700.00,'mpesa','S2649Y7ZLQ6',NULL,'+254700246004',NULL,'manual',0,7700.00,0.00,'matched','2026-09-01 21:13:00',NULL,NULL,'2026-11-24 16:41:02'),(78,2,'RCT-0007',22,3800.00,'mpesa','S26ZA2KA5C9',NULL,'+254723456789',NULL,'manual',0,3800.00,0.00,'matched','2026-10-11 21:58:00',NULL,NULL,'2026-11-24 16:41:03'),(79,2,'RCT-0008',24,7500.00,'mpesa','S26502RBFKW',NULL,'+254700234474',NULL,'manual',0,7500.00,0.00,'matched','2026-10-03 11:13:00',NULL,NULL,'2026-11-24 16:41:03'),(80,2,'RCT-0009',25,7700.00,'cash',NULL,NULL,'+254700239528',NULL,'manual',0,7700.00,0.00,'matched','2026-10-09 08:07:00',NULL,NULL,'2026-11-24 16:41:03'),(81,2,'RCT-0010',26,3800.00,'mpesa','S26VS2DSZD9',NULL,'+254700244661',NULL,'manual',0,3800.00,0.00,'matched','2026-10-10 09:15:00',NULL,NULL,'2026-11-24 16:41:03'),(82,2,'RCT-0011',27,7700.00,'mpesa','S26YMH3VT71',NULL,'+254700246004',NULL,'manual',0,7700.00,0.00,'matched','2026-10-07 07:24:00',NULL,NULL,'2026-11-24 16:41:03'),(83,2,'RCT-0012',22,7500.00,'mpesa','S26DA6QQ1RC',NULL,'+254723456789',NULL,'manual',0,7500.00,0.00,'matched','2026-11-17 09:15:00',NULL,NULL,'2026-11-24 16:41:03'),(84,2,'RCT-0013',23,7500.00,'mpesa','S26KTM3UST3',NULL,'+254700227050',NULL,'manual',0,7500.00,0.00,'matched','2026-11-07 16:59:00',NULL,NULL,'2026-11-24 16:41:03'),(85,2,'RCT-0014',25,7700.00,'mpesa','S26AHL8118H',NULL,'+254700239528',NULL,'manual',0,7700.00,0.00,'matched','2026-11-06 11:26:00',NULL,NULL,'2026-11-24 16:41:03'),(86,2,'RCT-0015',26,7500.00,'mpesa','S26VARB0C08',NULL,'+254700244661',NULL,'manual',0,7500.00,0.00,'matched','2026-11-15 12:27:00',NULL,NULL,'2026-11-24 16:41:03'),(87,2,'RCT-0016',27,7700.00,'mpesa','S26ULTLGTUN',NULL,'+254700246004',NULL,'manual',0,7700.00,0.00,'matched','2026-11-18 20:46:00',NULL,NULL,'2026-11-24 16:41:03'),(88,3,'RCT-0001',28,11200.00,'cash',NULL,NULL,'+254700254863',NULL,'manual',0,11200.00,0.00,'matched','2026-11-11 19:40:00',NULL,NULL,'2026-11-24 16:41:03'),(89,3,'RCT-0002',30,10750.00,'mpesa','S26EGVW3ZG6',NULL,'+254700271344',NULL,'mpesa_auto',0,10750.00,0.00,'matched','2026-11-06 20:49:00',NULL,NULL,'2026-11-24 16:41:03'),(90,3,'RCT-0003',31,11850.00,'mpesa','S26188L1RXK',NULL,'+254700279805',NULL,'mpesa_auto',0,11850.00,0.00,'matched','2026-11-09 11:50:00',NULL,NULL,'2026-11-24 16:41:03'),(91,3,'RCT-0004',32,11850.00,'cash',NULL,NULL,'+254700287271',NULL,'manual',0,11850.00,0.00,'matched','2026-11-17 13:29:00',NULL,NULL,'2026-11-24 16:41:03'),(92,4,'RCT-0001',34,20199.00,'mpesa','UKUG33TMQX',NULL,NULL,NULL,'manual',0,20199.00,0.00,'reversed','2026-12-01 15:37:01','Rent & Garbage · Reversed: Error',5,'2026-12-01 15:37:01'),(93,4,'RCT-0002',34,20200.00,'mpesa','UKUG33TMQX',NULL,NULL,NULL,'manual',0,20200.00,0.00,'matched','2026-12-01 15:41:21','Rent & Garbage',5,'2026-12-01 15:41:21'),(94,4,'RCT-0003',34,2250.00,'mpesa','UKUG33TMQ6',NULL,NULL,NULL,'manual',0,2250.00,0.00,'matched','2026-12-16 10:27:27','Clear Deposit',5,'2026-12-16 10:27:27');
/*!40000 ALTER TABLE `bil_payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ops_expenses`
--

DROP TABLE IF EXISTS `ops_expenses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ops_expenses` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int unsigned NOT NULL,
  `property_id` int unsigned DEFAULT NULL,
  `unit_id` int unsigned DEFAULT NULL,
  `request_id` int unsigned DEFAULT NULL,
  `category` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` decimal(12,2) NOT NULL,
  `spent_on` date NOT NULL,
  `paid_to` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `receipt_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `recorded_by` int unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_exp_acc` (`account_id`,`spent_on`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ops_expenses`
--

LOCK TABLES `ops_expenses` WRITE;
/*!40000 ALTER TABLE `ops_expenses` DISABLE KEYS */;
INSERT INTO `ops_expenses` VALUES (1,1,1,NULL,NULL,'Caretaker salary',NULL,15000.00,'2026-08-18','Peter Kioko',NULL,NULL,'2026-11-24 16:41:02'),(2,1,1,NULL,NULL,'Electricity (common areas)',NULL,3834.00,'2026-08-13','KPLC',NULL,NULL,'2026-11-24 16:41:02'),(3,1,1,NULL,NULL,'Water bill (Nairobi Water)',NULL,20526.00,'2026-08-15','Nairobi Water',NULL,NULL,'2026-11-24 16:41:02'),(4,1,1,NULL,NULL,'Garbage collection',NULL,4000.00,'2026-08-14','Clean City Ltd',NULL,NULL,'2026-11-24 16:41:02'),(5,1,1,NULL,NULL,'Caretaker salary',NULL,15000.00,'2026-09-05','Peter Kioko',NULL,NULL,'2026-11-24 16:41:02'),(6,1,1,NULL,NULL,'Electricity (common areas)',NULL,4413.00,'2026-09-09','KPLC',NULL,NULL,'2026-11-24 16:41:02'),(7,1,1,NULL,NULL,'Water bill (Nairobi Water)',NULL,24509.00,'2026-09-03','Nairobi Water',NULL,NULL,'2026-11-24 16:41:02'),(8,1,1,NULL,NULL,'Garbage collection',NULL,4000.00,'2026-09-10','Clean City Ltd',NULL,NULL,'2026-11-24 16:41:02'),(9,1,1,NULL,NULL,'Caretaker salary',NULL,15000.00,'2026-10-15','Peter Kioko',NULL,NULL,'2026-11-24 16:41:02'),(10,1,1,NULL,NULL,'Electricity (common areas)',NULL,4087.00,'2026-10-03','KPLC',NULL,NULL,'2026-11-24 16:41:02'),(11,1,1,NULL,NULL,'Water bill (Nairobi Water)',NULL,24158.00,'2026-10-25','Nairobi Water',NULL,NULL,'2026-11-24 16:41:02'),(12,1,1,NULL,NULL,'Garbage collection',NULL,4000.00,'2026-10-02','Clean City Ltd',NULL,NULL,'2026-11-24 16:41:02'),(13,1,1,NULL,NULL,'Caretaker salary',NULL,15000.00,'2026-11-16','Peter Kioko',NULL,NULL,'2026-11-24 16:41:02'),(14,1,1,NULL,NULL,'Electricity (common areas)',NULL,3895.00,'2026-11-11','KPLC',NULL,NULL,'2026-11-24 16:41:02'),(15,1,1,NULL,NULL,'Water bill (Nairobi Water)',NULL,23951.00,'2026-11-25','Nairobi Water',NULL,NULL,'2026-11-24 16:41:02'),(16,1,1,NULL,NULL,'Garbage collection',NULL,4000.00,'2026-11-10','Clean City Ltd',NULL,NULL,'2026-11-24 16:41:02'),(17,3,3,NULL,NULL,'Caretaker salary',NULL,15000.00,'2026-11-02','Peter Kioko',NULL,NULL,'2026-11-24 16:41:03'),(18,3,3,NULL,NULL,'Electricity (common areas)',NULL,4423.00,'2026-11-22','KPLC',NULL,NULL,'2026-11-24 16:41:03'),(19,3,3,NULL,NULL,'Water bill (Nairobi Water)',NULL,24005.00,'2026-11-21','Nairobi Water',NULL,NULL,'2026-11-24 16:41:03'),(20,3,3,NULL,NULL,'Garbage collection',NULL,4000.00,'2026-11-15','Clean City Ltd',NULL,NULL,'2026-11-24 16:41:03'),(21,4,NULL,55,9,'Repairs','REQ-001 Bathroom Shower Leaking',1500.00,'2026-12-01','John',NULL,5,'2026-12-01 16:04:44');
/*!40000 ALTER TABLE `ops_expenses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ops_messages`
--

DROP TABLE IF EXISTS `ops_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ops_messages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int unsigned DEFAULT NULL,
  `channel` enum('sms','email') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `to_address` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `body` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kind` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'general',
  `tenant_id` int unsigned DEFAULT NULL,
  `status` enum('queued','sent','failed','simulated') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'simulated',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_msg_acc` (`account_id`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ops_messages`
--

LOCK TABLES `ops_messages` WRITE;
/*!40000 ALTER TABLE `ops_messages` DISABLE KEYS */;
INSERT INTO `ops_messages` VALUES (1,1,'email','njeri@demo.co.ke','Your Nyatta Ploti invoice PLI-2026-0004','<!doctype html><html><body style=\"margin:0;background:#F3F0EB;font-family:Segoe UI,Arial,sans-serif;color:#141414\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"padding:24px 0\"><tr><td align=\"center\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border-radius:10px;overflow:hidden;border:1px solid #E5DFD7\"><tr><td style=\"height:6px;background:#0E7490\"></td></tr><tr><td style=\"padding:18px 26px;font-size:20px;font-weight:800\">Mama Njeri Apartments</td></tr><tr><td style=\"padding:0 26px 26px;font-size:15px;line-height:1.6\"><p>Hi Njeri Kamau,</p><p>Your Premium invoice for December 2026 is <b>KSh 2,100.00</b> (21 active houses × KSh 100.00).</p><p>Pay by M-Pesa paybill <b>4123999</b>, account <b>MAMA42</b>, or from Plan & billing in your dashboard.</p></td></tr><tr><td style=\"padding:14px 26px;background:#FAF8F5;color:#706963;font-size:12px\">Sent with Nyatta Ploti</td></tr></table></td></tr></table></body></html>','plan_invoice',NULL,'failed','2026-12-01 08:10:01'),(2,1,'sms','+254712345678',NULL,'Mama Njeri Apartments: bill INV-0085 KSh 12,000.00 due 5 Dec 2026. Paybill 522533 acc G01. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=a5c1bfa94438b916ee9ce4597e2fb9eb','bill',1,'simulated','2026-12-01 08:10:02'),(3,1,'email','wanjiku@mail.test','Your bill INV-0085 from Mama Njeri Apartments','<!doctype html><html><body style=\"margin:0;background:#F3F0EB;font-family:Segoe UI,Arial,sans-serif;color:#141414\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"padding:24px 0\"><tr><td align=\"center\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border-radius:10px;overflow:hidden;border:1px solid #E5DFD7\"><tr><td style=\"height:6px;background:#0E7490\"></td></tr><tr><td style=\"padding:18px 26px;font-size:20px;font-weight:800\">Mama Njeri Apartments</td></tr><tr><td style=\"padding:0 26px 26px;font-size:15px;line-height:1.6\"><p>Hi Wanjiku Mwangi,</p><p>Your bill <b>INV-0085</b> for <b>KSh 12,000.00</b> is due on 5 Dec 2026.</p><p><a href=\"https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=a5c1bfa94438b916ee9ce4597e2fb9eb\">View your bill</a></p></td></tr><tr><td style=\"padding:14px 26px;background:#FAF8F5;color:#706963;font-size:12px\">Sent with Nyatta Ploti</td></tr></table></td></tr></table></body></html>','bill',1,'failed','2026-12-01 08:10:02'),(4,1,'sms','+254700112649',NULL,'Mama Njeri Apartments: bill INV-0086 KSh 12,200.00 due 5 Dec 2026. Paybill 522533 acc G02. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=a3ac19e74abf7c5f82da717956b9d0cd','bill',2,'simulated','2026-12-01 08:10:02'),(5,1,'sms','+254700113803',NULL,'Mama Njeri Apartments: bill INV-0087 KSh 12,000.00 due 5 Dec 2026. Paybill 522533 acc G03. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=b1ebda958d0a77316e56b5054fc84f92','bill',3,'simulated','2026-12-01 08:10:02'),(6,1,'sms','+254700120888',NULL,'Mama Njeri Apartments: bill INV-0088 KSh 12,000.00 due 5 Dec 2026. Paybill 522533 acc G04. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=d179a13c5d0013a3d18fc37a609880e8','bill',4,'simulated','2026-12-01 08:10:02'),(7,1,'sms','+254700129801',NULL,'Mama Njeri Apartments: bill INV-0089 KSh 12,500.00 due 5 Dec 2026. Paybill 522533 acc 101. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=d93b0217b0aab44e2c3e25c152415a6e','bill',5,'simulated','2026-12-01 08:10:02'),(8,1,'sms','+254700134859',NULL,'Mama Njeri Apartments: bill INV-0090 KSh 12,500.00 due 5 Dec 2026. Paybill 522533 acc 102. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=3bc237d05151eeda3b8eba6d83cf9fe1','bill',6,'simulated','2026-12-01 08:10:02'),(9,1,'sms','+254700139264',NULL,'Mama Njeri Apartments: bill INV-0091 KSh 12,500.00 due 5 Dec 2026. Paybill 522533 acc 103. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=04d93b6788d24bc99d018f681d0cc20b','bill',7,'simulated','2026-12-01 08:10:02'),(10,1,'sms','+254700146261',NULL,'Mama Njeri Apartments: bill INV-0092 KSh 12,500.00 due 5 Dec 2026. Paybill 522533 acc 105. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=5a82be4973f368d67ad23f0c4c6f3f1c','bill',8,'simulated','2026-12-01 08:10:02'),(11,1,'sms','+254700148480',NULL,'Mama Njeri Apartments: bill INV-0093 KSh 12,500.00 due 5 Dec 2026. Paybill 522533 acc 106. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=65d4c1b59ea01a8e42609bbfe09333f9','bill',9,'simulated','2026-12-01 08:10:02'),(12,1,'sms','+254700154261',NULL,'Mama Njeri Apartments: bill INV-0094 KSh 13,000.00 due 5 Dec 2026. Paybill 522533 acc 201. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=1dd4bee6592a5b392d36c164a77e797e','bill',10,'simulated','2026-12-01 08:10:02'),(13,1,'sms','+254700156529',NULL,'Mama Njeri Apartments: bill INV-0095 KSh 13,200.00 due 5 Dec 2026. Paybill 522533 acc 202. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=48088c63adcad5045b0cae7f72716595','bill',11,'simulated','2026-12-01 08:10:02'),(14,1,'sms','+254700160225',NULL,'Mama Njeri Apartments: bill INV-0096 KSh 13,000.00 due 5 Dec 2026. Paybill 522533 acc 203. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=f6eb99f404a8923dea548dacae94728e','bill',12,'simulated','2026-12-01 08:10:02'),(15,1,'sms','+254700165171',NULL,'Mama Njeri Apartments: bill INV-0097 KSh 13,000.00 due 5 Dec 2026. Paybill 522533 acc 204. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=ecde8da8c40fae1f4583914573e35d91','bill',13,'simulated','2026-12-01 08:10:02'),(16,1,'sms','+254700169977',NULL,'Mama Njeri Apartments: bill INV-0098 KSh 13,000.00 due 5 Dec 2026. Paybill 522533 acc 205. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=28c11d9122938f8cc337506796f04929','bill',14,'simulated','2026-12-01 08:10:02'),(17,1,'sms','+254700179311',NULL,'Mama Njeri Apartments: bill INV-0099 KSh 13,200.00 due 5 Dec 2026. Paybill 522533 acc 206. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=a8f1392fb19fd82b8952d05acd9b234a','bill',15,'simulated','2026-12-01 08:10:02'),(18,1,'sms','+254700187939',NULL,'Mama Njeri Apartments: bill INV-0100 KSh 13,500.00 due 5 Dec 2026. Paybill 522533 acc 301. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=83dc5f69816a646c2417f983999d4451','bill',16,'simulated','2026-12-01 08:10:02'),(19,1,'sms','+254700193357',NULL,'Mama Njeri Apartments: bill INV-0101 KSh 13,500.00 due 5 Dec 2026. Paybill 522533 acc 302. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=41df1fb291af08ed41c391e34a5d585a','bill',17,'simulated','2026-12-01 08:10:02'),(20,1,'sms','+254700201727',NULL,'Mama Njeri Apartments: bill INV-0102 KSh 13,500.00 due 5 Dec 2026. Paybill 522533 acc 303. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=fc8e066305da2736e502689b320c4f60','bill',18,'simulated','2026-12-01 08:10:02'),(21,1,'sms','+254700207751',NULL,'Mama Njeri Apartments: bill INV-0103 KSh 13,700.00 due 5 Dec 2026. Paybill 522533 acc 304. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=3ae85d51d912a4c4248928acd43c9e05','bill',19,'simulated','2026-12-01 08:10:02'),(22,1,'sms','+254700210576',NULL,'Mama Njeri Apartments: bill INV-0104 KSh 13,500.00 due 5 Dec 2026. Paybill 522533 acc 305. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=fe7f7b184b0ea2e7f856ddafa655a313','bill',20,'simulated','2026-12-01 08:10:02'),(23,1,'sms','+254700220211',NULL,'Mama Njeri Apartments: bill INV-0105 KSh 13,500.00 due 5 Dec 2026. Paybill 522533 acc 306. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=8900241fc51851b0eab1ffc23c538b8e','bill',21,'simulated','2026-12-01 08:10:02'),(24,4,'email','fantana.frank@gmail.com','Karibu to Caretaker Go','<!doctype html><html><body style=\"margin:0;background:#ECF1F7;font-family:Segoe UI,Arial,sans-serif;color:#0A0E14\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"padding:24px 0\"><tr><td align=\"center\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border-radius:10px;overflow:hidden;border:1px solid #E2E8F0\"><tr><td style=\"height:6px;background:#0D98FF\"></td></tr><tr><td style=\"padding:18px 26px;font-size:20px;font-weight:800\">Gardenia Heights</td></tr><tr><td style=\"padding:0 26px 26px;font-size:15px;line-height:1.6\"><p>Hi Fantana,</p><p>Your account <b>Gardenia Heights</b> is ready. Your account code is <b>GARD77</b> — tenants use it to find your portal.</p><p><a href=\"https://bisoftlive.duckdns.org/nyatta-ploti/app/\">Open your dashboard</a></p></td></tr><tr><td style=\"padding:14px 26px;background:#F4F7FB;color:#647080;font-size:12px\">Sent with Caretaker Go</td></tr></table></td></tr></table></body></html>','welcome',NULL,'failed','2026-12-01 14:10:19'),(25,5,'email','alphaxardmwangi4@gmail.com','Karibu to Caretaker Go','<!doctype html><html><body style=\"margin:0;background:#ECF1F7;font-family:Segoe UI,Arial,sans-serif;color:#0A0E14\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"padding:24px 0\"><tr><td align=\"center\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border-radius:10px;overflow:hidden;border:1px solid #E2E8F0\"><tr><td style=\"height:6px;background:#0D98FF\"></td></tr><tr><td style=\"padding:18px 26px;font-size:20px;font-weight:800\">Eston Apartments</td></tr><tr><td style=\"padding:0 26px 26px;font-size:15px;line-height:1.6\"><p>Hi Alphaxard,</p><p>Your account <b>Eston Apartments</b> is ready. Your account code is <b>ESTO11</b> — tenants use it to find your portal.</p><p><a href=\"https://bisoftlive.duckdns.org/nyatta-ploti/app/\">Open your dashboard</a></p></td></tr><tr><td style=\"padding:14px 26px;background:#F4F7FB;color:#647080;font-size:12px\">Sent with Caretaker Go</td></tr></table></td></tr></table></body></html>','welcome',NULL,'failed','2026-12-01 14:27:14'),(26,4,'sms','+254728801881',NULL,'Gardenia Heights: bill INV-0001 KSh 2,250.00 due 1 Dec 2026. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=a5af2cddcc12adb302b082094461c6ff','bill',34,'simulated','2026-12-01 14:41:30'),(27,4,'sms','+254728801881',NULL,'Gardenia Heights: bill INV-0002 KSh 20,200.00 due 1 Dec 2026. https://bisoftlive.duckdns.org/nyatta-ploti/i.php?t=6df062c5091d5dbd8c9c4e5eb9f3b0f6','bill',34,'simulated','2026-12-01 14:41:30'),(28,4,'sms','+254728801881',NULL,'Gardenia Heights: received KSh 20,199.00 (RCT-0001). Balance KSh 2,251.00. Asante!','receipt',34,'simulated','2026-12-01 15:37:01'),(29,4,'sms','+254728801881',NULL,'Gardenia Heights: received KSh 20,199.00 (RCT-0001). Balance KSh 2,251.00. Asante!','receipt',34,'simulated','2026-12-01 15:37:29'),(30,4,'sms','+254728801881',NULL,'Gardenia Heights: received KSh 20,200.00 (RCT-0002). Balance KSh 2,250.00. Asante!','receipt',34,'simulated','2026-12-01 15:41:21'),(31,4,'sms','+254728801881',NULL,'Gardenia Heights: received KSh 20,200.00 (RCT-0002). Balance KSh 2,250.00. Asante!','receipt',34,'simulated','2026-12-01 15:42:10'),(32,4,'sms','+254728801881',NULL,'Gardenia Heights: create your tenant account to see bills and pay rent: https://bisoftlive.duckdns.org/nyatta-ploti/t/join.php?a=GARD77&k=196d0f4831215daf4e24707fd3e28f95','portal_invite',34,'simulated','2026-12-01 15:47:20'),(33,4,'sms','+254728801881',NULL,'Gardenia Heights · REQ-001: Fundi working on it.','repair',34,'simulated','2026-12-01 16:04:44'),(34,4,'sms','+254728801881',NULL,'Gardenia Heights · REQ-001: Job completed.','repair',34,'simulated','2026-12-01 16:05:14'),(35,4,'sms','+254728801881',NULL,'Gardenia Heights: Water Shortage — We\'re experiencing water shortage across Nairobi.','notice',34,'simulated','2026-12-01 16:07:21'),(36,4,'sms','+254728801881',NULL,'Gardenia Heights · REQ-002: Garbage bags provided.','repair',34,'simulated','2026-12-08 16:23:10'),(37,4,'sms','+254712345678',NULL,'Gardenia Heights: bill INV-0003 KSh 2,250.00 due 9 Dec 2026. https://caretakergo.co.ke/i.php?t=04d2b4f799902da29d3c1560181f2211','bill',35,'simulated','2026-12-09 19:56:01'),(38,4,'email','mbuemo@trial.co.ke','Your bill INV-0003 from Gardenia Heights','<!doctype html><html><body style=\"margin:0;background:#ECF1F7;font-family:Segoe UI,Arial,sans-serif;color:#0A0E14\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"padding:24px 0\"><tr><td align=\"center\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border-radius:10px;overflow:hidden;border:1px solid #E2E8F0\"><tr><td style=\"height:6px;background:#0D98FF\"></td></tr><tr><td style=\"padding:18px 26px;font-size:20px;font-weight:800\">Gardenia Heights</td></tr><tr><td style=\"padding:0 26px 26px;font-size:15px;line-height:1.6\"><p>Hi Mbuemo,</p><p>Your bill <b>INV-0003</b> for <b>KSh 2,250.00</b> is due on 9 Dec 2026.</p><p><a href=\"https://caretakergo.co.ke/i.php?t=04d2b4f799902da29d3c1560181f2211\">View your bill</a></p></td></tr><tr><td style=\"padding:14px 26px;background:#F4F7FB;color:#647080;font-size:12px\">Sent with Caretaker Go</td></tr></table></td></tr></table></body></html>','bill',35,'failed','2026-12-09 19:56:01'),(39,4,'sms','+254712345678',NULL,'Gardenia Heights: bill INV-0004 KSh 7,619.35 due 9 Dec 2026. https://caretakergo.co.ke/i.php?t=8832e9e4868bb399ed250a6c3b023556','bill',35,'simulated','2026-12-09 19:56:01'),(40,4,'email','mbuemo@trial.co.ke','Your bill INV-0004 from Gardenia Heights','<!doctype html><html><body style=\"margin:0;background:#ECF1F7;font-family:Segoe UI,Arial,sans-serif;color:#0A0E14\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"padding:24px 0\"><tr><td align=\"center\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border-radius:10px;overflow:hidden;border:1px solid #E2E8F0\"><tr><td style=\"height:6px;background:#0D98FF\"></td></tr><tr><td style=\"padding:18px 26px;font-size:20px;font-weight:800\">Gardenia Heights</td></tr><tr><td style=\"padding:0 26px 26px;font-size:15px;line-height:1.6\"><p>Hi Mbuemo,</p><p>Your bill <b>INV-0004</b> for <b>KSh 7,619.35</b> is due on 9 Dec 2026.</p><p><a href=\"https://caretakergo.co.ke/i.php?t=8832e9e4868bb399ed250a6c3b023556\">View your bill</a></p></td></tr><tr><td style=\"padding:14px 26px;background:#F4F7FB;color:#647080;font-size:12px\">Sent with Caretaker Go</td></tr></table></td></tr></table></body></html>','bill',35,'failed','2026-12-09 19:56:01'),(41,6,'email','dikeidaggy@gmail.com','Karibu to Caretaker Go','<!doctype html><html><body style=\"margin:0;background:#ECF1F7;font-family:Segoe UI,Arial,sans-serif;color:#0A0E14\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"padding:24px 0\"><tr><td align=\"center\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border-radius:10px;overflow:hidden;border:1px solid #E2E8F0\"><tr><td style=\"height:6px;background:#0D98FF\"></td></tr><tr><td style=\"padding:18px 26px;font-size:20px;font-weight:800\">Dikei</td></tr><tr><td style=\"padding:0 26px 26px;font-size:15px;line-height:1.6\"><p>Hi DOUGLAS,</p><p>Your account <b>Dikei</b> is ready. Your account code is <b>DIKE18</b> — tenants use it to find your portal.</p><p><a href=\"https://caretakergo.co.ke/app/\">Open your dashboard</a></p></td></tr><tr><td style=\"padding:14px 26px;background:#F4F7FB;color:#647080;font-size:12px\">Sent with Caretaker Go</td></tr></table></td></tr></table></body></html>','welcome',NULL,'failed','2026-12-18 11:41:57');
/*!40000 ALTER TABLE `ops_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ops_notices`
--

DROP TABLE IF EXISTS `ops_notices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ops_notices` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int unsigned NOT NULL,
  `property_id` int unsigned DEFAULT NULL,
  `title` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_urgent` tinyint(1) NOT NULL DEFAULT '0',
  `sms_sent` tinyint(1) NOT NULL DEFAULT '0',
  `created_by` int unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_notice_acc` (`account_id`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ops_notices`
--

LOCK TABLES `ops_notices` WRITE;
/*!40000 ALTER TABLE `ops_notices` DISABLE KEYS */;
INSERT INTO `ops_notices` VALUES (1,1,NULL,'Water tank cleaning on Saturday','We\'ll clean the tanks this Saturday from 8am to 1pm. Please store enough water on Friday evening.\nAsante for understanding.',0,0,NULL,'2026-11-22 16:41:02'),(2,1,NULL,'Rent is due on the 5th','A friendly reminder that rent is due by the 5th of every month. Pay through the portal or our paybill using your house number as the account.',0,0,NULL,'2026-11-04 16:41:02'),(3,3,NULL,'Water tank cleaning on Saturday','We\'ll clean the tanks this Saturday from 8am to 1pm. Please store enough water on Friday evening.\nAsante for understanding.',0,0,NULL,'2026-11-22 16:41:03'),(4,3,NULL,'Rent is due on the 5th','A friendly reminder that rent is due by the 5th of every month. Pay through the portal or our paybill using your house number as the account.',0,0,NULL,'2026-11-04 16:41:03'),(5,4,NULL,'Water Shortage','We\'re experiencing water shortage across Nairobi.',1,1,5,'2026-12-01 16:07:21');
/*!40000 ALTER TABLE `ops_notices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ops_request_updates`
--

DROP TABLE IF EXISTS `ops_request_updates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ops_request_updates` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `request_id` int unsigned NOT NULL,
  `author_type` enum('user','tenant') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `author_id` int unsigned DEFAULT NULL,
  `body` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_ru_req` (`request_id`),
  CONSTRAINT `fk_ru_req` FOREIGN KEY (`request_id`) REFERENCES `ops_requests` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ops_request_updates`
--

LOCK TABLES `ops_request_updates` WRITE;
/*!40000 ALTER TABLE `ops_request_updates` DISABLE KEYS */;
INSERT INTO `ops_request_updates` VALUES (1,1,'user',NULL,'Fundi is booked and will pass by tomorrow morning.','2026-11-24 16:41:02'),(2,2,'user',NULL,'Fundi is booked and will pass by tomorrow morning.','2026-11-24 16:41:02'),(3,3,'user',NULL,'Fixed — thanks for your patience.','2026-11-24 16:41:02'),(4,4,'user',NULL,'Fixed — thanks for your patience.','2026-11-24 16:41:02'),(5,5,'user',NULL,'Fundi is booked and will pass by tomorrow morning.','2026-11-24 16:41:03'),(6,6,'user',NULL,'Fundi is booked and will pass by tomorrow morning.','2026-11-24 16:41:03'),(7,7,'user',NULL,'Fixed — thanks for your patience.','2026-11-24 16:41:03'),(8,8,'user',NULL,'Fixed — thanks for your patience.','2026-11-24 16:41:03'),(9,9,'tenant',34,'I need help with this.','2026-12-01 16:01:50'),(10,9,'user',5,'Fundi working on it.','2026-12-01 16:04:44'),(11,9,'user',5,'Job completed.','2026-12-01 16:05:14'),(12,10,'user',5,'Garbage bags provided.','2026-12-08 16:23:10'),(13,10,'tenant',34,'Received','2026-12-08 16:25:00');
/*!40000 ALTER TABLE `ops_request_updates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ops_requests`
--

DROP TABLE IF EXISTS `ops_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ops_requests` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int unsigned NOT NULL,
  `number` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit_id` int unsigned DEFAULT NULL,
  `tenant_id` int unsigned DEFAULT NULL,
  `title` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `details` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `category` enum('plumbing','electrical','water','security','cleaning','structure','other') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'other',
  `priority` enum('low','normal','urgent') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'normal',
  `status` enum('new','in_progress','done','closed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'new',
  `photo_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fundi` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cost` decimal(12,2) DEFAULT NULL,
  `source` enum('staff','tenant_app') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'staff',
  `resolved_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_req_acc` (`account_id`,`status`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ops_requests`
--

LOCK TABLES `ops_requests` WRITE;
/*!40000 ALTER TABLE `ops_requests` DISABLE KEYS */;
INSERT INTO `ops_requests` VALUES (1,1,'REQ-001',1,1,'Kitchen sink leaking',NULL,'plumbing','urgent','in_progress',NULL,'Juma Fundi',NULL,'tenant_app',NULL,'2026-11-18 16:41:02'),(2,1,'REQ-002',2,2,'Corridor bulb on 2nd floor out',NULL,'electrical','normal','new',NULL,NULL,NULL,'staff',NULL,'2026-11-19 16:41:02'),(3,1,'REQ-003',3,3,'Door lock stiff',NULL,'security','normal','done',NULL,'Juma Fundi',1500.00,'tenant_app','2026-11-21 16:41:02','2026-11-20 16:41:02'),(4,1,'REQ-004',4,4,'No water since morning',NULL,'water','urgent','done',NULL,'Juma Fundi',1500.00,'staff','2026-11-21 16:41:02','2026-11-21 16:41:02'),(5,3,'REQ-001',39,28,'Kitchen sink leaking',NULL,'plumbing','urgent','in_progress',NULL,'Juma Fundi',NULL,'tenant_app',NULL,'2026-11-18 16:41:03'),(6,3,'REQ-002',41,29,'Corridor bulb on 2nd floor out',NULL,'electrical','normal','new',NULL,NULL,NULL,'staff',NULL,'2026-11-19 16:41:03'),(7,3,'REQ-003',42,30,'Door lock stiff',NULL,'security','normal','done',NULL,'Juma Fundi',1500.00,'tenant_app','2026-11-21 16:41:03','2026-11-20 16:41:03'),(8,3,'REQ-004',43,31,'No water since morning',NULL,'water','urgent','done',NULL,'Juma Fundi',1500.00,'staff','2026-11-21 16:41:03','2026-11-21 16:41:03'),(9,4,'REQ-001',55,34,'Bathroom Shower Leaking','Showerhead leaking brown water.','plumbing','urgent','done','a4/repairs/2026/12/99e3a7df9d4ab4a5d5c6.jpg','John',1500.00,'tenant_app','2026-12-01 16:05:14','2026-12-01 16:01:06'),(10,4,'REQ-002',55,34,'Garbage Bags','No garbage bags','cleaning','urgent','done',NULL,'Caretaker',NULL,'tenant_app','2026-12-08 16:23:10','2026-12-08 16:20:04'),(11,4,'REQ-003',NULL,NULL,'Water leakage.','A1 water leakage issue','plumbing','urgent','new',NULL,'John',NULL,'staff',NULL,'2026-12-28 10:56:01');
/*!40000 ALTER TABLE `ops_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ppt_charges`
--

DROP TABLE IF EXISTS `ppt_charges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ppt_charges` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int unsigned NOT NULL,
  `tenancy_id` int unsigned NOT NULL,
  `name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_chg_tcy` (`tenancy_id`),
  CONSTRAINT `fk_chg_tcy` FOREIGN KEY (`tenancy_id`) REFERENCES `ppt_tenancies` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ppt_charges`
--

LOCK TABLES `ppt_charges` WRITE;
/*!40000 ALTER TABLE `ppt_charges` DISABLE KEYS */;
INSERT INTO `ppt_charges` VALUES (1,1,2,'Garbage collection',200.00),(2,1,11,'Garbage collection',200.00),(3,1,15,'Garbage collection',200.00),(4,1,19,'Garbage collection',200.00),(5,2,25,'Garbage collection',200.00),(6,2,27,'Garbage collection',200.00),(7,4,34,'Garbage',200.00),(8,4,35,'Garbage',200.00);
/*!40000 ALTER TABLE `ppt_charges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ppt_properties`
--

DROP TABLE IF EXISTS `ppt_properties`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ppt_properties` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int unsigned NOT NULL,
  `name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `location` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `floors` tinyint unsigned NOT NULL DEFAULT '1',
  `caretaker_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `caretaker_phone` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_prop_acc` (`account_id`),
  CONSTRAINT `fk_prop_acc` FOREIGN KEY (`account_id`) REFERENCES `acc_accounts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ppt_properties`
--

LOCK TABLES `ppt_properties` WRITE;
/*!40000 ALTER TABLE `ppt_properties` DISABLE KEYS */;
INSERT INTO `ppt_properties` VALUES (1,1,'Mama Njeri Apartments','Kahawa West, Nairobi',4,'Peter Kioko','+254711000202',NULL,'2026-11-24 16:40:59'),(2,2,'Kamau Flats','Ruiru',2,NULL,NULL,NULL,'2026-11-24 16:41:02'),(3,3,'Baraka Court','Kitengela',3,NULL,NULL,NULL,'2026-11-24 16:41:03'),(4,4,'Gardenia Heights','Mirema',9,'Fizzle','0728801881',NULL,'2026-12-01 14:18:29'),(5,5,'Eston Block','Kasarani',2,'Alphaxard Mwangi','0711235022',NULL,'2026-12-01 14:29:33'),(6,6,'Dikei','Ruiru',4,'Peter','123654',NULL,'2026-12-18 11:44:16');
/*!40000 ALTER TABLE `ppt_properties` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ppt_readings`
--

DROP TABLE IF EXISTS `ppt_readings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ppt_readings` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int unsigned NOT NULL,
  `unit_id` int unsigned NOT NULL,
  `period` char(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `previous_reading` decimal(12,2) NOT NULL,
  `current_reading` decimal(12,2) NOT NULL,
  `units_used` decimal(12,2) NOT NULL,
  `rate` decimal(10,2) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `billed_invoice_id` int unsigned DEFAULT NULL,
  `read_by` int unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_reading` (`unit_id`,`period`),
  CONSTRAINT `fk_rd_unit` FOREIGN KEY (`unit_id`) REFERENCES `ppt_units` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ppt_readings`
--

LOCK TABLES `ppt_readings` WRITE;
/*!40000 ALTER TABLE `ppt_readings` DISABLE KEYS */;
INSERT INTO `ppt_readings` VALUES (1,4,55,'2026-12',0.00,3.00,3.00,200.00,600.00,NULL,5,'2026-12-01 16:09:43');
/*!40000 ALTER TABLE `ppt_readings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ppt_tenancies`
--

DROP TABLE IF EXISTS `ppt_tenancies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ppt_tenancies` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int unsigned NOT NULL,
  `unit_id` int unsigned NOT NULL,
  `tenant_id` int unsigned NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `rent` decimal(12,2) NOT NULL,
  `deposit` decimal(12,2) NOT NULL DEFAULT '0.00',
  `status` enum('active','ended') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `moved_out_at` date DEFAULT NULL,
  `move_out_note` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_tcy_acc` (`account_id`,`status`),
  KEY `idx_tcy_unit` (`unit_id`,`status`),
  KEY `fk_tcy_ten` (`tenant_id`),
  CONSTRAINT `fk_tcy_ten` FOREIGN KEY (`tenant_id`) REFERENCES `ppt_tenants` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_tcy_unit` FOREIGN KEY (`unit_id`) REFERENCES `ppt_units` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ppt_tenancies`
--

LOCK TABLES `ppt_tenancies` WRITE;
/*!40000 ALTER TABLE `ppt_tenancies` DISABLE KEYS */;
INSERT INTO `ppt_tenancies` VALUES (1,1,1,1,'2026-07-01',NULL,12000.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(2,1,2,2,'2026-07-01',NULL,12000.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(3,1,3,3,'2026-07-01',NULL,12000.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(4,1,4,4,'2025-04-01',NULL,12000.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(5,1,7,5,'2026-07-01',NULL,12500.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(6,1,8,6,'2026-07-01',NULL,12500.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(7,1,9,7,'2026-07-01',NULL,12500.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(8,1,11,8,'2026-07-01',NULL,12500.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(9,1,12,9,'2026-07-01',NULL,12500.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(10,1,13,10,'2026-07-01',NULL,13000.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(11,1,14,11,'2026-07-01',NULL,13000.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(12,1,15,12,'2026-07-01',NULL,13000.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(13,1,16,13,'2025-09-01',NULL,13000.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(14,1,17,14,'2026-07-01',NULL,13000.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(15,1,18,15,'2026-07-01',NULL,13000.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(16,1,19,16,'2026-07-01',NULL,13500.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(17,1,20,17,'2026-07-01',NULL,13500.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(18,1,21,18,'2026-07-01',NULL,13500.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(19,1,22,19,'2026-03-01',NULL,13500.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(20,1,23,20,'2026-07-01',NULL,13500.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(21,1,24,21,'2026-07-01',NULL,13500.00,12000.00,'active',NULL,NULL,'2026-11-24 16:41:00'),(22,2,25,22,'2026-04-01',NULL,7500.00,7500.00,'active',NULL,NULL,'2026-11-24 16:41:02'),(23,2,28,23,'2025-02-01',NULL,7500.00,7500.00,'active',NULL,NULL,'2026-11-24 16:41:02'),(24,2,29,24,'2025-04-01',NULL,7500.00,7500.00,'active',NULL,NULL,'2026-11-24 16:41:02'),(25,2,30,25,'2026-08-01',NULL,7500.00,7500.00,'active',NULL,NULL,'2026-11-24 16:41:02'),(26,2,33,26,'2026-08-01',NULL,7500.00,7500.00,'active',NULL,NULL,'2026-11-24 16:41:02'),(27,2,34,27,'2026-08-01',NULL,7500.00,7500.00,'active',NULL,NULL,'2026-11-24 16:41:02'),(28,3,39,28,'2026-10-01',NULL,10000.00,9500.00,'active',NULL,NULL,'2026-11-24 16:41:03'),(29,3,41,29,'2026-10-01',NULL,10000.00,9500.00,'active',NULL,NULL,'2026-11-24 16:41:03'),(30,3,42,30,'2026-10-01',NULL,10000.00,9500.00,'active',NULL,NULL,'2026-11-24 16:41:03'),(31,3,43,31,'2026-10-01',NULL,10500.00,9500.00,'active',NULL,NULL,'2026-11-24 16:41:03'),(32,3,44,32,'2026-10-01',NULL,10500.00,9500.00,'active',NULL,NULL,'2026-11-24 16:41:03'),(33,3,45,33,'2026-10-01',NULL,10500.00,9500.00,'active',NULL,NULL,'2026-11-24 16:41:03'),(34,4,55,34,'2026-12-01',NULL,20000.00,2250.00,'active',NULL,NULL,'2026-12-01 14:41:30'),(35,4,56,35,'2026-12-09',NULL,10000.00,2250.00,'active',NULL,NULL,'2026-12-09 19:56:01');
/*!40000 ALTER TABLE `ppt_tenancies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ppt_tenants`
--

DROP TABLE IF EXISTS `ppt_tenants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ppt_tenants` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int unsigned NOT NULL,
  `number` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_number` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `next_of_kin` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `occupation` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `portal_username` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `portal_password_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `portal_status` enum('none','invited','active','disabled') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'none',
  `portal_invite_hash` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `portal_invite_expires` datetime DEFAULT NULL,
  `portal_otp_hash` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `portal_otp_expires` datetime DEFAULT NULL,
  `portal_last_login` datetime DEFAULT NULL,
  `credit` decimal(12,2) NOT NULL DEFAULT '0.00',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_tenant_no` (`account_id`,`number`),
  UNIQUE KEY `uq_tenant_user` (`account_id`,`portal_username`),
  KEY `idx_tenant_phone` (`account_id`,`phone`),
  CONSTRAINT `fk_ten_acc` FOREIGN KEY (`account_id`) REFERENCES `acc_accounts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ppt_tenants`
--

LOCK TABLES `ppt_tenants` WRITE;
/*!40000 ALTER TABLE `ppt_tenants` DISABLE KEYS */;
INSERT INTO `ppt_tenants` VALUES (1,1,'TNT-001','Wanjiku Mwangi','+254712345678','wanjiku@mail.test',NULL,NULL,'Mechanic',NULL,'wanjiku','$2y$10$dKymu0y.qmqW/8XsuOL3YOW9UXX6omvUMu5b/t6S6fX9s35ugt6a.','active',NULL,NULL,NULL,NULL,'2026-11-25 18:23:41',0.00,'2026-11-24 16:41:00'),(2,1,'TNT-002','Jepkosgei Odhiambo','+254700112649',NULL,NULL,NULL,'Mechanic',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:00'),(3,1,'TNT-003','Ochieng Wekesa','+254700113803',NULL,NULL,NULL,'Shop owner',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:00'),(4,1,'TNT-004','Gitau Onyango','+254700120888',NULL,NULL,NULL,'Civil servant',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:00'),(5,1,'TNT-005','Omondi Nyaga','+254700129801',NULL,NULL,NULL,'Boda rider',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:00'),(6,1,'TNT-006','Atieno Odhiambo','+254700134859',NULL,NULL,NULL,'Accountant',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:00'),(7,1,'TNT-007','Mwangi Mutiso','+254700139264',NULL,NULL,NULL,'Nurse',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:00'),(8,1,'TNT-008','Wanjiku Chege','+254700146261',NULL,NULL,NULL,'Mechanic',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:00'),(9,1,'TNT-009','Akinyi Kariuki','+254700148480',NULL,NULL,NULL,'Shop owner',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:00'),(10,1,'TNT-010','Wangari Onyango','+254700154261',NULL,NULL,NULL,'Student',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:00'),(11,1,'TNT-011','Rotich Kariuki','+254700156529',NULL,NULL,NULL,'Teacher',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:00'),(12,1,'TNT-012','Njeri Mwangi','+254700160225',NULL,NULL,NULL,'Shop owner',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:00'),(13,1,'TNT-013','Wairimu Mutiso','+254700165171',NULL,NULL,NULL,'Accountant',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:00'),(14,1,'TNT-014','Moraa Kiplagat','+254700169977',NULL,NULL,NULL,'Civil servant',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:00'),(15,1,'TNT-015','Nyambura Langat','+254700179311',NULL,NULL,NULL,'Accountant',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:00'),(16,1,'TNT-016','Muthoni Kariuki','+254700187939',NULL,NULL,NULL,'Accountant',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:00'),(17,1,'TNT-017','Kamau Kimani','+254700193357',NULL,NULL,NULL,'Mechanic',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:00'),(18,1,'TNT-018','Akinyi Koech','+254700201727',NULL,NULL,NULL,'Nurse',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:00'),(19,1,'TNT-019','Achieng Nyaga','+254700207751',NULL,NULL,NULL,'Mechanic',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:00'),(20,1,'TNT-020','Wairimu Langat','+254700210576',NULL,NULL,NULL,'Nurse',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:00'),(21,1,'TNT-021','Mutua Odhiambo','+254700220211',NULL,NULL,NULL,'Nurse',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:00'),(22,2,'TNT-001','Otieno Owino','+254723456789','otieno@mail.test',NULL,NULL,'Student',NULL,'otieno','$2y$10$HFAQ6MVmizo3Ko2HyIEqreSquX1oj1CRqMX.blx.8oEzXZ8CIpNC.','active',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:02'),(23,2,'TNT-002','Ochieng Odhiambo','+254700227050',NULL,NULL,NULL,'Nurse',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:02'),(24,2,'TNT-003','Wanjiku Ouma','+254700234474',NULL,NULL,NULL,'Teacher',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:02'),(25,2,'TNT-004','Akinyi Otieno','+254700239528',NULL,NULL,NULL,'Student',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:02'),(26,2,'TNT-005','Njeri Odhiambo','+254700244661',NULL,NULL,NULL,'Teacher',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:02'),(27,2,'TNT-006','Wanjiku Langat','+254700246004',NULL,NULL,NULL,'Teacher',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:02'),(28,3,'TNT-001','Adhiambo Owino','+254700254863',NULL,NULL,NULL,'Mechanic',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:03'),(29,3,'TNT-002','Kibet Kimani','+254700263058',NULL,NULL,NULL,'Accountant',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:03'),(30,3,'TNT-003','Nyambura Owino','+254700271344',NULL,NULL,NULL,'Civil servant',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:03'),(31,3,'TNT-004','Wairimu Nyaga','+254700279805',NULL,NULL,NULL,'Accountant',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:03'),(32,3,'TNT-005','Rotich Onyango','+254700287271',NULL,NULL,NULL,'Civil servant',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:03'),(33,3,'TNT-006','Wairimu Nyaga','+254700290301',NULL,NULL,NULL,'Boda rider',NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-11-24 16:41:03'),(34,4,'TNT-001','Andy','+254728801881',NULL,NULL,NULL,NULL,NULL,'andy','$2y$10$.LpxHGCkorTdGZhZpHORgerhUi71bp3wpaFgJkFujU2tDDezsSfkW','active',NULL,NULL,NULL,NULL,'2026-12-16 10:22:45',0.00,'2026-12-01 14:41:30'),(35,4,'TNT-002','Mbuemo','+254712345678','mbuemo@trial.co.ke','12345678',NULL,NULL,NULL,NULL,NULL,'none',NULL,NULL,NULL,NULL,NULL,0.00,'2026-12-09 19:56:01');
/*!40000 ALTER TABLE `ppt_tenants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ppt_units`
--

DROP TABLE IF EXISTS `ppt_units`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ppt_units` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int unsigned NOT NULL,
  `property_id` int unsigned NOT NULL,
  `unit_no` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `floor_label` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `floor_no` tinyint NOT NULL DEFAULT '0',
  `unit_type` enum('single','bedsitter','one_bed','two_bed','three_bed','shop','other') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'one_bed',
  `rent` decimal(12,2) NOT NULL DEFAULT '0.00',
  `deposit` decimal(12,2) NOT NULL DEFAULT '0.00',
  `water_meter_no` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('vacant','occupied','maintenance') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'vacant',
  `notes` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_unit` (`property_id`,`unit_no`),
  KEY `idx_unit_acc` (`account_id`,`status`),
  CONSTRAINT `fk_unit_prop` FOREIGN KEY (`property_id`) REFERENCES `ppt_properties` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=133 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ppt_units`
--

LOCK TABLES `ppt_units` WRITE;
/*!40000 ALTER TABLE `ppt_units` DISABLE KEYS */;
INSERT INTO `ppt_units` VALUES (1,1,1,'G01','Ground floor',0,'one_bed',12000.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:40:59'),(2,1,1,'G02','Ground floor',0,'one_bed',12000.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:41:00'),(3,1,1,'G03','Ground floor',0,'one_bed',12000.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:41:00'),(4,1,1,'G04','Ground floor',0,'one_bed',12000.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:41:00'),(5,1,1,'G05','Ground floor',0,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-11-24 16:41:00'),(6,1,1,'G06','Ground floor',0,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-11-24 16:41:00'),(7,1,1,'101','Floor 1',1,'one_bed',12500.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:41:00'),(8,1,1,'102','Floor 1',1,'one_bed',12500.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:41:00'),(9,1,1,'103','Floor 1',1,'one_bed',12500.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:41:00'),(10,1,1,'104','Floor 1',1,'one_bed',12500.00,12000.00,NULL,'vacant',NULL,'2026-11-24 16:41:00'),(11,1,1,'105','Floor 1',1,'one_bed',12500.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:41:00'),(12,1,1,'106','Floor 1',1,'one_bed',12500.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:41:00'),(13,1,1,'201','Floor 2',2,'one_bed',13000.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:41:00'),(14,1,1,'202','Floor 2',2,'one_bed',13000.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:41:00'),(15,1,1,'203','Floor 2',2,'one_bed',13000.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:41:00'),(16,1,1,'204','Floor 2',2,'one_bed',13000.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:41:00'),(17,1,1,'205','Floor 2',2,'one_bed',13000.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:41:00'),(18,1,1,'206','Floor 2',2,'one_bed',13000.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:41:00'),(19,1,1,'301','Floor 3',3,'one_bed',13500.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:41:00'),(20,1,1,'302','Floor 3',3,'one_bed',13500.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:41:00'),(21,1,1,'303','Floor 3',3,'one_bed',13500.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:41:00'),(22,1,1,'304','Floor 3',3,'one_bed',13500.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:41:00'),(23,1,1,'305','Floor 3',3,'one_bed',13500.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:41:00'),(24,1,1,'306','Floor 3',3,'one_bed',13500.00,12000.00,NULL,'occupied',NULL,'2026-11-24 16:41:00'),(25,2,2,'G01','Ground floor',0,'bedsitter',7500.00,7500.00,NULL,'occupied',NULL,'2026-11-24 16:41:02'),(26,2,2,'G02','Ground floor',0,'bedsitter',7500.00,7500.00,NULL,'vacant',NULL,'2026-11-24 16:41:02'),(27,2,2,'G03','Ground floor',0,'bedsitter',7500.00,7500.00,NULL,'vacant',NULL,'2026-11-24 16:41:02'),(28,2,2,'G04','Ground floor',0,'bedsitter',7500.00,7500.00,NULL,'occupied',NULL,'2026-11-24 16:41:02'),(29,2,2,'G05','Ground floor',0,'bedsitter',7500.00,7500.00,NULL,'occupied',NULL,'2026-11-24 16:41:02'),(30,2,2,'101','Floor 1',1,'bedsitter',7500.00,7500.00,NULL,'occupied',NULL,'2026-11-24 16:41:02'),(31,2,2,'102','Floor 1',1,'bedsitter',7500.00,7500.00,NULL,'vacant',NULL,'2026-11-24 16:41:02'),(32,2,2,'103','Floor 1',1,'bedsitter',7500.00,7500.00,NULL,'vacant',NULL,'2026-11-24 16:41:02'),(33,2,2,'104','Floor 1',1,'bedsitter',7500.00,7500.00,NULL,'occupied',NULL,'2026-11-24 16:41:02'),(34,2,2,'105','Floor 1',1,'bedsitter',7500.00,7500.00,NULL,'occupied',NULL,'2026-11-24 16:41:02'),(35,3,3,'G01','Ground floor',0,'one_bed',9500.00,9500.00,NULL,'vacant',NULL,'2026-11-24 16:41:03'),(36,3,3,'G02','Ground floor',0,'one_bed',9500.00,9500.00,NULL,'vacant',NULL,'2026-11-24 16:41:03'),(37,3,3,'G03','Ground floor',0,'one_bed',9500.00,9500.00,NULL,'vacant',NULL,'2026-11-24 16:41:03'),(38,3,3,'G04','Ground floor',0,'one_bed',9500.00,9500.00,NULL,'vacant',NULL,'2026-11-24 16:41:03'),(39,3,3,'101','Floor 1',1,'one_bed',10000.00,9500.00,NULL,'occupied',NULL,'2026-11-24 16:41:03'),(40,3,3,'102','Floor 1',1,'one_bed',10000.00,9500.00,NULL,'vacant',NULL,'2026-11-24 16:41:03'),(41,3,3,'103','Floor 1',1,'one_bed',10000.00,9500.00,NULL,'occupied',NULL,'2026-11-24 16:41:03'),(42,3,3,'104','Floor 1',1,'one_bed',10000.00,9500.00,NULL,'occupied',NULL,'2026-11-24 16:41:03'),(43,3,3,'201','Floor 2',2,'one_bed',10500.00,9500.00,NULL,'occupied',NULL,'2026-11-24 16:41:03'),(44,3,3,'202','Floor 2',2,'one_bed',10500.00,9500.00,NULL,'occupied',NULL,'2026-11-24 16:41:03'),(45,3,3,'203','Floor 2',2,'one_bed',10500.00,9500.00,NULL,'occupied',NULL,'2026-11-24 16:41:03'),(46,3,3,'204','Floor 2',2,'one_bed',10500.00,9500.00,NULL,'vacant',NULL,'2026-11-24 16:41:03'),(47,5,5,'G01','Ground floor',0,'one_bed',10000.00,10000.00,NULL,'vacant',NULL,'2026-12-01 14:30:17'),(48,5,5,'G02','Ground floor',0,'one_bed',10000.00,10000.00,NULL,'vacant',NULL,'2026-12-01 14:30:17'),(49,5,5,'G03','Ground floor',0,'one_bed',10000.00,10000.00,NULL,'vacant',NULL,'2026-12-01 14:30:17'),(50,5,5,'G04','Ground floor',0,'one_bed',10000.00,10000.00,NULL,'vacant',NULL,'2026-12-01 14:30:17'),(51,5,5,'101','Floor 1',1,'one_bed',10000.00,10000.00,NULL,'vacant',NULL,'2026-12-01 14:30:17'),(52,5,5,'102','Floor 1',1,'one_bed',10000.00,10000.00,NULL,'vacant',NULL,'2026-12-01 14:30:17'),(53,5,5,'103','Floor 1',1,'one_bed',11000.00,10000.00,NULL,'vacant',NULL,'2026-12-01 14:30:17'),(54,5,5,'104','Floor 1',1,'one_bed',10000.00,10000.00,NULL,'vacant',NULL,'2026-12-01 14:30:17'),(55,4,4,'A1','1st Floor',0,'one_bed',20000.00,2250.00,NULL,'occupied',NULL,'2026-12-01 14:34:26'),(56,4,4,'A2','Ground floor',0,'one_bed',20000.00,2250.00,NULL,'occupied',NULL,'2026-12-01 14:34:26'),(57,4,4,'A3','Ground floor',0,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(58,4,4,'A4','Ground floor',0,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(59,4,4,'A5','Ground floor',0,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(60,4,4,'A6','Ground floor',0,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(61,4,4,'B1','Floor 1',1,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(62,4,4,'B2','Floor 1',1,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(63,4,4,'B3','Floor 1',1,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(64,4,4,'B4','Floor 1',1,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(65,4,4,'B5','Floor 1',1,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(66,4,4,'B6','Floor 1',1,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(67,4,4,'C1','Floor 2',2,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(68,4,4,'C2','Floor 2',2,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(69,4,4,'C3','Floor 2',2,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(70,4,4,'C4','Floor 2',2,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(71,4,4,'C5','Floor 2',2,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(72,4,4,'C6','Floor 2',2,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(73,4,4,'D1','Floor 3',3,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(74,4,4,'D2','Floor 3',3,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(75,4,4,'D3','Floor 3',3,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(76,4,4,'D4','Floor 3',3,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(77,4,4,'D5','Floor 3',3,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(78,4,4,'D6','Floor 3',3,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(79,4,4,'E1','Floor 4',4,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(80,4,4,'E2','Floor 4',4,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(81,4,4,'E3','Floor 4',4,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(82,4,4,'E4','Floor 4',4,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(83,4,4,'E5','Floor 4',4,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(84,4,4,'E6','Floor 4',4,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(85,4,4,'F1','Floor 5',5,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(86,4,4,'F2','Floor 5',5,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(87,4,4,'F3','Floor 5',5,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(88,4,4,'F4','Floor 5',5,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(89,4,4,'F5','Floor 5',5,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(90,4,4,'F6','Floor 5',5,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(91,4,4,'G1','Floor 6',6,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(92,4,4,'G2','Floor 6',6,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(93,4,4,'G3','Floor 6',6,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(94,4,4,'G4','Floor 6',6,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(95,4,4,'G5','Floor 6',6,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(96,4,4,'G6','Floor 6',6,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(97,4,4,'H1','Floor 7',7,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(98,4,4,'H2','Floor 7',7,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(99,4,4,'H3','Floor 7',7,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(100,4,4,'H4','Floor 7',7,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(101,4,4,'H5','Floor 7',7,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(102,4,4,'H6','Floor 7',7,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(103,4,4,'I1','Floor 8',8,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(104,4,4,'I2','Floor 8',8,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(105,4,4,'I3','Floor 8',8,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(106,4,4,'I4','Floor 8',8,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(107,4,4,'I5','Floor 8',8,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(108,4,4,'I6','Floor 8',8,'one_bed',20000.00,2250.00,NULL,'vacant',NULL,'2026-12-01 14:34:26'),(109,6,6,'G01','Ground floor',0,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(110,6,6,'G02','Ground floor',0,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(111,6,6,'G03','Ground floor',0,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(112,6,6,'G04','Ground floor',0,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(113,6,6,'G05','Ground floor',0,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(114,6,6,'G06','Ground floor',0,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(115,6,6,'101','Floor 1',1,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(116,6,6,'102','Floor 1',1,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(117,6,6,'103','Floor 1',1,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(118,6,6,'104','Floor 1',1,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(119,6,6,'105','Floor 1',1,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(120,6,6,'106','Floor 1',1,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(121,6,6,'201','Floor 2',2,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(122,6,6,'202','Floor 2',2,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(123,6,6,'203','Floor 2',2,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(124,6,6,'204','Floor 2',2,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(125,6,6,'205','Floor 2',2,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(126,6,6,'206','Floor 2',2,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(127,6,6,'301','Floor 3',3,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(128,6,6,'302','Floor 3',3,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(129,6,6,'303','Floor 3',3,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(130,6,6,'304','Floor 3',3,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(131,6,6,'305','Floor 3',3,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43'),(132,6,6,'306','Floor 3',3,'one_bed',12000.00,12000.00,NULL,'vacant',NULL,'2026-12-18 11:44:43');
/*!40000 ALTER TABLE `ppt_units` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_mpesa_log`
--

DROP TABLE IF EXISTS `sys_mpesa_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_mpesa_log` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int unsigned DEFAULT NULL,
  `kind` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_mpesa_log`
--

LOCK TABLES `sys_mpesa_log` WRITE;
/*!40000 ALTER TABLE `sys_mpesa_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_mpesa_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_rate_limits`
--

DROP TABLE IF EXISTS `sys_rate_limits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_rate_limits` (
  `bucket` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `hits` int unsigned NOT NULL DEFAULT '0',
  `window_ends` datetime NOT NULL,
  PRIMARY KEY (`bucket`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_rate_limits`
--

LOCK TABLES `sys_rate_limits` WRITE;
/*!40000 ALTER TABLE `sys_rate_limits` DISABLE KEYS */;
INSERT INTO `sys_rate_limits` VALUES ('azlogin:102.206.113.186',1,'2026-12-28 01:48:15'),('forgot:102.206.113.186',1,'2026-12-28 01:47:21'),('login:102.206.113.186',2,'2026-12-28 01:45:29'),('login:217.199.148.229',1,'2026-12-28 14:52:05');
/*!40000 ALTER TABLE `sys_rate_limits` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-28 12:41:30
