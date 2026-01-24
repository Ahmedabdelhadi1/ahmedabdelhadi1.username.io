-- MySQL dump 10.13  Distrib 8.0.40, for macos14 (arm64)
--
-- Host: localhost    Database: smartserve_db
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `admin_metrics`
--

DROP TABLE IF EXISTS `admin_metrics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_metrics` (
  `id` int NOT NULL AUTO_INCREMENT,
  `metric_name` varchar(100) NOT NULL,
  `metric_value` decimal(15,2) DEFAULT '0.00',
  `recorded_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_metric_name` (`metric_name`),
  KEY `idx_recorded_at` (`recorded_at`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_metrics`
--

LOCK TABLES `admin_metrics` WRITE;
/*!40000 ALTER TABLE `admin_metrics` DISABLE KEYS */;
INSERT INTO `admin_metrics` VALUES (1,'total_users',15.00,'2026-01-09 17:35:43'),(2,'active_sessions',4.00,'2026-01-09 17:35:43'),(3,'system_health',98.50,'2026-01-09 17:35:43'),(4,'pending_actions',2.00,'2026-01-09 17:35:43');
/*!40000 ALTER TABLE `admin_metrics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_logs`
--

DROP TABLE IF EXISTS `audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_logs` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `category` enum('user','security','system','data') NOT NULL,
  `target` varchar(255) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `status` enum('success','failed') DEFAULT 'success',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_created_at` (`created_at`),
  KEY `idx_category` (`category`),
  CONSTRAINT `audit_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=314 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_logs`
--

LOCK TABLES `audit_logs` WRITE;
/*!40000 ALTER TABLE `audit_logs` DISABLE KEYS */;
INSERT INTO `audit_logs` VALUES (1,NULL,'login_attempt','security','User not found: admin@smartserve.pk','::1','failed','2026-01-09 17:48:25'),(2,5,'login_attempt','security','a987_alaa@outlook.com','::1','failed','2026-01-09 17:48:33'),(3,14,'login_attempt','security','test@example.com','::1','failed','2026-01-09 17:49:14'),(4,14,'login_attempt','security','test@example.com','::1','failed','2026-01-09 17:49:29'),(5,30,'login_attempt','security','owner@example.com','::1','failed','2026-01-09 17:49:58'),(6,5,'login_attempt','security','a987_alaa@outlook.com','::1','failed','2026-01-10 13:25:55'),(7,5,'login_attempt','security','a987_alaa@outlook.com','::1','failed','2026-01-10 13:26:03'),(8,5,'login_attempt','security','a987_alaa@outlook.com','::1','failed','2026-01-10 13:27:18'),(9,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:28:30'),(10,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:28:36'),(11,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:30:09'),(12,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:30:32'),(13,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:37:19'),(14,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:37:20'),(15,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:37:21'),(16,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:37:43'),(17,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:42:28'),(18,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:42:29'),(19,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:42:29'),(20,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:42:29'),(21,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:42:29'),(22,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:42:30'),(23,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:42:30'),(24,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:42:30'),(25,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:42:30'),(26,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:42:30'),(27,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:42:31'),(28,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:42:31'),(29,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:42:31'),(30,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:42:31'),(31,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:42:31'),(32,1,'login_attempt','security','owner@smartserve.com','::1','failed','2026-01-10 13:42:53'),(33,5,'login_success','security','a987_alaa@outlook.com','::1','success','2026-01-10 13:50:45'),(34,4,'login_success','security','a.albashier987@gmail.com','127.0.0.1','success','2026-01-10 13:53:53'),(35,5,'login_success','security','a987_alaa@outlook.com','127.0.0.1','success','2026-01-10 13:54:07'),(36,5,'login_attempt','security','Role mismatch: expected admin, got owner','127.0.0.1','failed','2026-01-10 13:54:15'),(37,4,'login_attempt','security','Role mismatch: expected admin, got owner','127.0.0.1','failed','2026-01-10 13:56:43'),(38,NULL,'login_attempt','security','User not found: admin@smartserve.pk','127.0.0.1','failed','2026-01-10 13:59:58'),(39,31,'login_success','security','admin@smartserve.pk','127.0.0.1','success','2026-01-10 14:11:30'),(40,5,'login_success','security','a987_alaa@outlook.com','127.0.0.1','success','2026-01-10 14:16:22'),(41,5,'login_attempt','security','Role mismatch: expected admin, got owner','127.0.0.1','failed','2026-01-10 14:16:40'),(42,5,'login_attempt','security','Role mismatch: expected admin, got owner','127.0.0.1','failed','2026-01-10 14:16:41'),(43,5,'login_attempt','security','Role mismatch: expected admin, got owner','127.0.0.1','failed','2026-01-10 14:16:41'),(44,5,'login_attempt','security','Role mismatch: expected kitchen, got owner','127.0.0.1','failed','2026-01-10 14:16:46'),(45,5,'login_attempt','security','Role mismatch: expected supplier, got owner','127.0.0.1','failed','2026-01-10 14:16:50'),(46,5,'login_attempt','security','a987_alaa@outlook.com','127.0.0.1','failed','2026-01-11 14:45:10'),(47,1,'login_attempt','security','owner@smartserve.com','127.0.0.1','failed','2026-01-11 14:48:17'),(48,1,'login_success','security','owner@smartserve.com','127.0.0.1','success','2026-01-11 15:07:48'),(49,1,'login_attempt','security','owner@smartserve.com','127.0.0.1','failed','2026-01-11 15:11:52'),(50,1,'login_attempt','security','owner@smartserve.com','127.0.0.1','failed','2026-01-11 15:13:17'),(51,1,'login_attempt','security','owner@smartserve.com','127.0.0.1','failed','2026-01-11 15:13:18'),(52,1,'login_attempt','security','owner@smartserve.com','127.0.0.1','failed','2026-01-11 15:13:19'),(53,1,'login_success','security','owner@smartserve.com','127.0.0.1','success','2026-01-11 15:14:42'),(54,1,'login_attempt','security','Role mismatch: expected admin, got owner','127.0.0.1','failed','2026-01-11 15:16:07'),(55,1,'login_success','security','owner@smartserve.com','127.0.0.1','success','2026-01-11 15:16:11'),(56,5,'login_attempt','security','a987_alaa@outlook.com','127.0.0.1','failed','2026-01-11 15:29:50'),(57,1,'login_attempt','security','Invalid password hash detected: owner@smartserve.com','127.0.0.1','failed','2026-01-11 15:50:33'),(58,1,'password_reset_success','security','owner@smartserve.com','127.0.0.1','success','2026-01-11 15:50:50'),(59,1,'login_success','security','owner@smartserve.com','127.0.0.1','success','2026-01-11 15:50:59'),(60,5,'login_attempt','security','a987_alaa@outlook.com','127.0.0.1','failed','2026-01-11 15:51:17'),(61,2,'login_attempt','security','kitchen@smartserve.com','127.0.0.1','failed','2026-01-11 15:51:40'),(62,2,'login_attempt','security','kitchen@smartserve.com','127.0.0.1','failed','2026-01-11 15:51:47'),(63,1,'login_attempt','security','Role mismatch: expected kitchen, got owner','127.0.0.1','failed','2026-01-11 15:51:57'),(64,1,'login_success','security','owner@smartserve.com','127.0.0.1','success','2026-01-11 15:52:04'),(65,1,'login_success','security','owner@smartserve.com','127.0.0.1','success','2026-01-11 15:53:28'),(66,NULL,'login_attempt','security','User not found: owner@smartserve.com','127.0.0.1','failed','2026-01-11 18:36:24'),(67,NULL,'login_attempt','security','User not found: owner@smartserve.com','127.0.0.1','failed','2026-01-11 18:36:30'),(68,1,'login_success','security','aaloua674@gmail.com','127.0.0.1','success','2026-01-11 18:36:44'),(69,1,'password_changed','security','User 1','127.0.0.1','success','2026-01-11 18:37:10'),(70,5,'login_attempt','security','a987_alaa@outlook.com','127.0.0.1','failed','2026-01-11 18:41:26'),(71,15,'login_attempt','security','admin@example.com','127.0.0.1','failed','2026-01-11 18:41:44'),(72,1,'login_attempt','security','Role mismatch: expected admin, got owner','127.0.0.1','failed','2026-01-11 18:45:55'),(73,1,'login_success','security','aaloua674@gmail.com','127.0.0.1','success','2026-01-11 18:46:00'),(74,NULL,'login_attempt','security','User not found: admin@gmail.com','127.0.0.1','failed','2026-01-11 18:50:49'),(75,4,'login_attempt','security','a.albashier987@gmail.com','127.0.0.1','failed','2026-01-11 18:51:18'),(76,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-13 13:05:16'),(77,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-13 13:05:36'),(78,14,'Login Failed','security','User: test@example.com','::1','failed','2026-01-13 13:06:12'),(79,14,'Login Failed','security','User: test@example.com','::1','failed','2026-01-13 13:06:13'),(80,14,'Login Failed','security','User: test@example.com','::1','failed','2026-01-13 13:06:13'),(81,14,'Login Failed','security','User: test@example.com','::1','failed','2026-01-13 13:06:14'),(82,14,'Login Failed','security','User: test@example.com','::1','failed','2026-01-13 13:06:14'),(83,14,'Login Failed','security','User: test@example.com','::1','failed','2026-01-13 13:06:14'),(84,14,'Login Failed','security','User: test@example.com','::1','failed','2026-01-13 13:06:14'),(85,14,'Login Failed','security','User: test@example.com','::1','failed','2026-01-13 13:06:14'),(86,14,'Login Failed','security','User: test@example.com','::1','failed','2026-01-13 13:06:14'),(87,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-13 13:07:14'),(88,NULL,'Login Failed','security','User: owner@smartserve.com','::1','failed','2026-01-13 13:07:42'),(89,NULL,'Login Failed','security','User: owner@smartserve.com','::1','failed','2026-01-13 13:07:43'),(90,NULL,'Login Failed','security','User: owner@smartserve.com','::1','failed','2026-01-13 13:07:43'),(91,NULL,'Login Failed','security','User: owner@smartserve.com','::1','failed','2026-01-13 13:07:43'),(92,NULL,'Login Failed','security','User: owner@smartserve.com','::1','failed','2026-01-13 13:07:43'),(93,NULL,'Login Failed','security','User: owner@smartserve.com','::1','failed','2026-01-13 13:07:44'),(94,NULL,'Login Failed','security','User: owner@smartserve.com','::1','failed','2026-01-13 13:07:44'),(95,NULL,'Login Failed','security','User: owner@smartserve.com','::1','failed','2026-01-13 13:07:44'),(96,2,'Login Success','security','User: kitchen@smartserve.com','::1','success','2026-01-13 13:07:54'),(97,3,'Login Success','security','User: supplier@smartserve.com','::1','success','2026-01-13 13:08:16'),(98,NULL,'Login Failed','security','User: owner@smartserve.com','::1','failed','2026-01-13 13:08:35'),(99,NULL,'Login Failed','security','User: owner@smartserve.com','::1','failed','2026-01-13 13:10:08'),(100,2,'Login Success','security','User: kitchen@smartserve.com','::1','success','2026-01-13 13:10:10'),(101,1,'Login Success','security','User: aaloua674@gmail.com','::1','success','2026-01-13 13:10:54'),(102,14,'Login Success','security','User: test@example.com','::1','success','2026-01-13 13:10:56'),(103,1,'Login Success','security','User: aaloua674@gmail.com','::1','success','2026-01-13 13:11:23'),(104,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-13 13:12:23'),(105,33,'Login Success','security','User: owner@smartserve.com','::1','success','2026-01-13 13:18:09'),(106,6,'Login Failed','security','User: knlmgref@gmail.com','::1','failed','2026-01-13 13:32:26'),(107,6,'Login Failed','security','User: knlmgref@gmail.com','::1','failed','2026-01-13 13:32:30'),(108,6,'Login Failed','security','User: knlmgref@gmail.com','::1','failed','2026-01-13 13:32:36'),(109,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-13 13:33:50'),(110,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-13 13:37:36'),(111,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-13 13:38:03'),(112,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-13 14:00:25'),(113,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-13 14:41:23'),(114,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-13 14:41:24'),(115,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-13 14:41:24'),(116,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-13 14:41:24'),(117,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-13 14:41:24'),(118,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-13 14:41:24'),(119,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-13 14:41:29'),(120,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-13 14:41:54'),(121,33,'Login Success','security','User: owner@smartserve.com','::1','success','2026-01-13 14:42:15'),(122,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 10:34:09'),(123,14,'Login Failed','security','User: ahmed@gmail.com','::1','failed','2026-01-14 10:41:31'),(124,14,'Login Failed','security','User: ahmed@gmail.com','::1','failed','2026-01-14 10:41:31'),(125,14,'Login Failed','security','User: ahmed@gmail.com','::1','failed','2026-01-14 10:41:31'),(126,14,'Login Failed','security','User: ahmed@gmail.com','::1','failed','2026-01-14 10:41:32'),(127,14,'Login Failed','security','User: ahmed@gmail.com','::1','failed','2026-01-14 10:41:36'),(128,14,'Login Failed','security','User: ahmed@gmail.com','::1','failed','2026-01-14 10:41:36'),(129,14,'Login Failed','security','User: ahmed@gmail.com','::1','failed','2026-01-14 10:41:37'),(130,14,'Login Failed','security','User: ahmed@gmail.com','::1','failed','2026-01-14 10:41:37'),(131,14,'Login Failed','security','User: ahmed@gmail.com','::1','failed','2026-01-14 10:41:37'),(132,14,'Login Failed','security','User: ahmed@gmail.com','::1','failed','2026-01-14 10:41:37'),(133,14,'Login Failed','security','User: ahmed@gmail.com','::1','failed','2026-01-14 10:41:37'),(134,14,'Login Failed','security','User: ahmed@gmail.com','::1','failed','2026-01-14 10:41:37'),(135,14,'Login Failed','security','User: ahmed@gmail.com','::1','failed','2026-01-14 10:41:38'),(136,14,'Login Failed','security','User: ahmed@gmail.com','::1','failed','2026-01-14 10:41:38'),(137,14,'Login Failed','security','User: ahmed@gmail.com','::1','failed','2026-01-14 10:41:38'),(138,14,'Login Failed','security','User: ahmed@gmail.com','::1','failed','2026-01-14 10:45:03'),(139,14,'Login Failed','security','User: ahmed@gmail.com','::1','failed','2026-01-14 10:45:03'),(140,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 10:45:14'),(141,34,'User Created','user','User: ahmedomar (test456@gmail.com) - Role: owner','::1','success','2026-01-14 10:45:57'),(142,34,'Login Success','security','User: test456@gmail.com','::1','success','2026-01-14 10:46:21'),(143,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 10:46:51'),(144,NULL,'Login Failed','security','User: admin@smartserve.com','::1','failed','2026-01-14 10:47:00'),(145,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-14 11:07:03'),(146,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-14 11:07:05'),(147,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 11:08:58'),(148,34,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 11:47:55'),(149,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 11:49:07'),(150,34,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 11:49:13'),(151,34,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 11:50:34'),(152,34,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 11:56:07'),(153,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 11:59:16'),(154,34,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 11:59:21'),(155,34,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 12:01:42'),(156,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 12:01:54'),(157,34,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 12:02:00'),(158,34,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 12:02:45'),(159,33,'Login Success','security','User: owner@smartserve.com','::1','success','2026-01-14 12:06:05'),(160,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:07:08'),(161,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:07:09'),(162,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:07:09'),(163,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:07:09'),(164,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:07:09'),(165,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:07:10'),(166,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:07:10'),(167,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:07:10'),(168,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:07:19'),(169,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:07:20'),(170,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:07:20'),(171,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:07:20'),(172,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:07:29'),(173,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:07:30'),(174,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:07:30'),(175,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:08:18'),(176,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:08:18'),(177,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:08:18'),(178,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:08:19'),(179,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:08:19'),(180,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:08:19'),(181,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:08:19'),(182,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:08:19'),(183,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:08:19'),(184,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:08:36'),(185,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:08:36'),(186,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:08:36'),(187,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:08:37'),(188,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:08:37'),(189,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:08:42'),(190,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:08:42'),(191,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:08:43'),(192,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:08:43'),(193,NULL,'Login Failed','security','User: owner@restaurant.com','::1','failed','2026-01-14 12:08:43'),(194,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 12:08:52'),(195,34,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 12:08:56'),(196,34,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 12:09:02'),(197,34,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 12:09:19'),(198,34,'Profile Updated','user','User ID: 34','::1','success','2026-01-14 12:12:02'),(199,6,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 12:12:21'),(200,2,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 12:14:14'),(201,30,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 12:16:48'),(202,1,'Login Failed','security','User: aaloua674@gmail.com','::1','failed','2026-01-14 12:17:29'),(203,1,'Login Failed','security','User: aaloua674@gmail.com','::1','failed','2026-01-14 12:17:30'),(204,1,'Login Failed','security','User: aaloua674@gmail.com','::1','failed','2026-01-14 12:17:31'),(205,1,'Login Failed','security','User: aaloua674@gmail.com','::1','failed','2026-01-14 12:17:31'),(206,1,'Login Failed','security','User: aaloua674@gmail.com','::1','failed','2026-01-14 12:17:31'),(207,33,'Login Success','security','User: owner@smartserve.com','::1','success','2026-01-14 12:18:28'),(208,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 12:19:18'),(209,34,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 12:19:53'),(210,34,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 12:20:31'),(211,33,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 12:20:36'),(212,34,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 12:20:44'),(213,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 12:26:07'),(214,34,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 12:30:46'),(215,34,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 12:37:43'),(216,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 12:37:56'),(217,34,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-14 12:38:00'),(218,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-14 12:44:32'),(219,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 12:44:37'),(220,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 12:47:13'),(221,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 12:50:51'),(222,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-14 12:55:05'),(223,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 12:55:10'),(224,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 12:56:52'),(225,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 13:05:48'),(226,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 13:16:50'),(227,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 13:21:27'),(228,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 13:24:01'),(229,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-14 13:27:22'),(230,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 11:17:45'),(231,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 11:26:02'),(232,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 11:30:18'),(233,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 11:39:22'),(234,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 11:45:22'),(235,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 11:45:45'),(236,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 11:47:18'),(237,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 11:52:39'),(238,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 11:55:18'),(239,34,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-15 12:05:50'),(240,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-15 12:06:46'),(241,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-15 12:06:49'),(242,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-15 12:06:50'),(243,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-15 12:06:50'),(244,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-15 12:06:51'),(245,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-15 12:06:51'),(246,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-15 12:08:28'),(247,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 12:08:33'),(248,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 13:19:21'),(249,35,'User Created','user','User: majad (majad@gmail.com) - Role: kitchen','::1','success','2026-01-15 13:36:33'),(250,35,'Login Success','security','User: majad@gmail.com','::1','success','2026-01-15 13:37:04'),(251,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 13:37:39'),(252,33,'Login Success','security','User: owner@smartserve.com','::1','success','2026-01-15 14:04:12'),(253,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 14:04:34'),(254,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-15 14:20:54'),(255,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 14:20:59'),(256,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 14:47:05'),(257,NULL,'Backup Failed','system','Unknown column \'backup_name\' in \'field list\'','::1','failed','2026-01-15 14:47:10'),(258,NULL,'Backup Created','system','Backup created: backup-2026-01-15T14-51-07-799Z.sql (0.13 MB)','::1','success','2026-01-15 14:51:08'),(259,NULL,'Backup Created','system','Backup created: backup-2026-01-15T14-51-13-837Z.sql (0.13 MB)','::1','success','2026-01-15 14:51:13'),(260,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 14:54:56'),(261,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 15:01:29'),(262,NULL,'Backup Created','system','Backup created: backup-2026-01-15T15-02-20-406Z.sql (0.13 MB)','::1','success','2026-01-15 15:02:20'),(263,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 15:29:32'),(264,1,'Add IP Whitelist','security','Added IP: 192.168.0.0','::1','success','2026-01-15 15:29:57'),(265,1,'Update IP Whitelist','security','Updated IP ID: 1','::1','success','2026-01-15 15:30:01'),(266,1,'Update IP Whitelist','security','Updated IP ID: 1','::1','success','2026-01-15 15:30:05'),(267,1,'Delete IP Whitelist','security','Deleted IP: 192.168.0.0','::1','success','2026-01-15 15:30:08'),(268,1,'Add IP Whitelist','security','Added IP: 192.168.0.0','::1','success','2026-01-15 15:30:25'),(269,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 15:34:39'),(270,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 15:36:46'),(271,1,'Delete IP Whitelist','security','Deleted IP: 192.168.0.0','::1','success','2026-01-15 15:36:55'),(272,1,'Add IP Whitelist','security','Added IP: 192.168.0.0','::1','success','2026-01-15 15:37:10'),(273,NULL,'System Restored','system','Restored from backup: backup-2026-01-15T15-47-36-268Z.sql','::1','success','2026-01-15 19:12:37'),(274,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 19:48:49'),(275,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 19:59:28'),(276,33,'Login Success','security','User: owner@smartserve.com','::1','success','2026-01-15 20:04:00'),(277,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-15 20:46:53'),(278,3,'Login Failed','security','User: supplier@smartserve.com','::1','failed','2026-01-15 21:54:37'),(279,3,'Login Failed','security','User: supplier@smartserve.com','::1','failed','2026-01-15 21:54:38'),(280,3,'Login Failed','security','User: supplier@smartserve.com','::1','failed','2026-01-15 21:54:38'),(281,3,'Login Success','security','User: supplier@smartserve.com','::1','success','2026-01-15 21:54:47'),(282,33,'Login Success','security','User: owner@smartserve.com','::1','success','2026-01-15 21:55:28'),(283,NULL,'Order Created','data','Order: ORD-013','::1','success','2026-01-15 21:55:46'),(284,3,'Login Success','security','User: supplier@smartserve.com','::1','success','2026-01-15 21:55:54'),(285,NULL,'Order Updated','data','Order: ORD-013','::1','success','2026-01-15 21:55:58'),(286,33,'Login Success','security','User: owner@smartserve.com','::1','success','2026-01-15 21:56:26'),(287,33,'Login Success','security','User: owner@smartserve.com','::1','success','2026-01-15 22:00:23'),(288,33,'Login Success','security','User: owner@smartserve.com','::1','success','2026-01-16 00:45:27'),(289,2,'Login Success','security','User: kitchen@smartserve.com','::1','success','2026-01-16 00:47:14'),(290,33,'Login Failed','security','User: owner@smartserve.com','::1','failed','2026-01-16 00:47:48'),(291,33,'Login Success','security','User: owner@smartserve.com','::1','success','2026-01-16 00:47:53'),(292,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-16 00:48:03'),(293,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-16 00:48:07'),(294,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-16 00:48:11'),(295,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-16 00:49:08'),(296,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-16 00:55:55'),(297,35,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-16 00:56:14'),(298,35,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-16 00:56:19'),(299,NULL,'System Restored','system','Restored from backup: backup-2026-01-16T00-57-37-304Z.sql','::1','success','2026-01-16 00:57:43'),(300,35,'Status Change Failed','user','Failed to change status: Table \'smartserve_db.user_status_changes\' doesn\'t exist','::1','failed','2026-01-16 00:58:54'),(301,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-16 01:05:17'),(302,33,'Login Success','security','User: owner@smartserve.com','::1','success','2026-01-16 01:54:13'),(303,NULL,'Order Updated','data','Order: ORD-013','::1','success','2026-01-16 01:58:08'),(304,NULL,'Order Created','data','Order: ORD-014','::1','success','2026-01-16 01:58:44'),(305,2,'Login Success','security','User: kitchen@smartserve.com','::1','success','2026-01-16 02:00:27'),(306,3,'Login Success','security','User: supplier@smartserve.com','::1','success','2026-01-16 02:02:01'),(307,NULL,'Order Updated','data','Order: ORD-014','::1','success','2026-01-16 02:02:27'),(308,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-16 02:03:13'),(309,36,'User Created','user','User: Alaa Eddin (alaaeddin123@gmail.com) - Role: supplier','::1','success','2026-01-16 02:04:25'),(310,NULL,'System Restored','system','Restored from backup: backup-2026-01-16T02-07-17-754Z.sql','::1','success','2026-01-16 02:07:28'),(311,5,'Login Failed','security','User: a987_alaa@outlook.com','::1','failed','2026-01-16 23:06:08'),(312,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-16 23:06:15'),(313,5,'Login Success','security','User: a987_alaa@outlook.com','::1','success','2026-01-16 23:08:20');
/*!40000 ALTER TABLE `audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `backups`
--

DROP TABLE IF EXISTS `backups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `backups` (
  `backup_id` int NOT NULL AUTO_INCREMENT,
  `backup_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `backup_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `backup_size_mb` decimal(10,2) DEFAULT NULL,
  `status` enum('success','failed','in_progress') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'in_progress',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL,
  PRIMARY KEY (`backup_id`),
  KEY `created_by` (`created_by`),
  KEY `idx_status` (`status`),
  KEY `idx_created` (`created_at`),
  CONSTRAINT `backups_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `backups`
--

LOCK TABLES `backups` WRITE;
/*!40000 ALTER TABLE `backups` DISABLE KEYS */;
INSERT INTO `backups` VALUES (1,'backup-2026-01-15T14-51-07-799Z.sql','/Users/alaa/Documents/backup copy/SmartServe-System/SmartServe System (1)/backend/backups/backup-2026-01-15T14-51-07-799Z.sql',0.13,'success','2026-01-15 14:51:07',NULL),(2,'backup-2026-01-15T14-51-13-837Z.sql','/Users/alaa/Documents/backup copy/SmartServe-System/SmartServe System (1)/backend/backups/backup-2026-01-15T14-51-13-837Z.sql',0.13,'success','2026-01-15 14:51:13',NULL),(3,'backup-2026-01-15T15-02-20-406Z.sql','/Users/alaa/Documents/backup copy/SmartServe-System/SmartServe System (1)/backend/backups/backup-2026-01-15T15-02-20-406Z.sql',0.13,'success','2026-01-15 15:02:20',NULL),(4,'backup-2026-01-15T15-47-36-268Z.sql','/Users/alaa/Documents/backup copy/SmartServe-System/SmartServe System (1)/backend/backups/backup-2026-01-15T15-47-36-268Z.sql',NULL,'in_progress','2026-01-15 15:47:36',NULL),(5,'backup-2026-01-16T00-57-37-304Z.sql','/Users/alaa/Documents/backup copy/SmartServe-System/SmartServe System (1)/backend/backups/backup-2026-01-16T00-57-37-304Z.sql',NULL,'in_progress','2026-01-16 00:57:37',NULL),(6,'backup-2026-01-16T02-07-17-754Z.sql','/Users/alaa/Documents/backup copy/SmartServe-System/SmartServe System (1)/backend/backups/backup-2026-01-16T02-07-17-754Z.sql',NULL,'in_progress','2026-01-16 02:07:17',NULL);
/*!40000 ALTER TABLE `backups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ingredients`
--

DROP TABLE IF EXISTS `ingredients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingredients` (
  `ingredient_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `current_stock` decimal(10,2) NOT NULL DEFAULT '0.00',
  `unit` varchar(20) NOT NULL,
  `minimum_level` decimal(10,2) NOT NULL,
  `predicted_need` decimal(10,2) DEFAULT '0.00',
  `suggested_order` decimal(10,2) DEFAULT '0.00',
  `status` enum('ok','shortage') DEFAULT 'ok',
  `last_updated` date NOT NULL,
  `cost_per_unit` decimal(10,2) DEFAULT '0.00',
  `category` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`ingredient_id`),
  KEY `idx_name` (`name`),
  KEY `idx_status` (`status`),
  KEY `idx_category` (`category`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingredients`
--

LOCK TABLES `ingredients` WRITE;
/*!40000 ALTER TABLE `ingredients` DISABLE KEYS */;
INSERT INTO `ingredients` VALUES (13,'Rise',50.00,'kg',5.00,0.00,0.00,'ok','2026-01-16',0.00,'','2026-01-16 00:46:17','2026-01-16 00:46:17'),(14,'Chicken ',77.00,'kg',7.00,0.00,0.00,'ok','2026-01-16',0.00,'','2026-01-16 00:46:43','2026-01-16 02:02:27'),(16,'salt',50.00,'kg',10.00,0.00,0.00,'ok','2026-01-16',0.00,'','2026-01-16 01:57:12','2026-01-16 01:57:12');
/*!40000 ALTER TABLE `ingredients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ip_whitelist`
--

DROP TABLE IF EXISTS `ip_whitelist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ip_whitelist` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `added_by` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `added_by` (`added_by`),
  KEY `idx_ip` (`ip_address`),
  CONSTRAINT `ip_whitelist_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ip_whitelist`
--

LOCK TABLES `ip_whitelist` WRITE;
/*!40000 ALTER TABLE `ip_whitelist` DISABLE KEYS */;
INSERT INTO `ip_whitelist` VALUES (3,'192.168.0.0','Coffee Beam',1,'2026-01-15 15:37:10',1);
/*!40000 ALTER TABLE `ip_whitelist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meal_items`
--

DROP TABLE IF EXISTS `meal_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `meal_items` (
  `meal_item_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` text,
  `category` varchar(50) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `is_available` tinyint(1) DEFAULT '1',
  `preparation_time` int DEFAULT NULL,
  `popularity_score` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`meal_item_id`),
  KEY `idx_name` (`name`),
  KEY `idx_category` (`category`),
  KEY `idx_is_available` (`is_available`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meal_items`
--

LOCK TABLES `meal_items` WRITE;
/*!40000 ALTER TABLE `meal_items` DISABLE KEYS */;
INSERT INTO `meal_items` VALUES (1,'Chicken Biryani','Aromatic basmati rice cooked with tender chicken and traditional spices','Main Course',50.00,1,45,125,'2025-12-30 03:35:49','2025-12-30 03:35:49'),(2,'Chicken Karahi','Traditional Pakistani chicken curry cooked in a wok','Main Course',60.00,1,35,92,'2025-12-30 03:35:49','2025-12-30 03:35:49'),(3,'Roti','Fresh whole wheat flatbread','Bread',3.00,1,5,120,'2025-12-30 03:35:49','2025-12-30 03:35:49'),(4,'Dal Makhani','Creamy black lentils slow-cooked with butter and spices','Main Course',40.00,1,50,68,'2025-12-30 03:35:49','2025-12-30 03:35:49'),(5,'Mutton Korma','Tender mutton in rich, creamy gravy','Main Course',80.00,1,60,45,'2025-12-30 03:35:49','2025-12-30 03:35:49');
/*!40000 ALTER TABLE `meal_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notification_settings`
--

DROP TABLE IF EXISTS `notification_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_settings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email_notifications` tinyint(1) DEFAULT '1',
  `sms_notifications` tinyint(1) DEFAULT '0',
  `email_frequency` enum('instant','daily','weekly') DEFAULT 'instant',
  `admin_email` varchar(255) DEFAULT NULL,
  `notify_new_user` tinyint(1) DEFAULT '1',
  `notify_failed_login` tinyint(1) DEFAULT '1',
  `notify_system_errors` tinyint(1) DEFAULT '1',
  `notify_backup_status` tinyint(1) DEFAULT '1',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification_settings`
--

LOCK TABLES `notification_settings` WRITE;
/*!40000 ALTER TABLE `notification_settings` DISABLE KEYS */;
INSERT INTO `notification_settings` VALUES (1,1,0,'instant','admin@smartserve.pk',1,1,1,1,'2026-01-15 13:52:33');
/*!40000 ALTER TABLE `notification_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `order_item_id` int NOT NULL AUTO_INCREMENT,
  `order_id` varchar(20) DEFAULT NULL,
  `ingredient_id` int DEFAULT NULL,
  `ingredient` varchar(100) NOT NULL,
  `quantity` decimal(10,2) NOT NULL,
  `unit` varchar(20) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `idx_order` (`order_id`),
  KEY `idx_ingredient` (`ingredient_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`ingredient_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,'ORD-001',NULL,'Basmati Rice',20.00,'kg',40.00,800.00),(2,'ORD-001',NULL,'Chicken',20.00,'kg',80.00,1600.00),(3,'ORD-001',NULL,'Cooking Oil',10.00,'L',50.00,500.00),(4,'ORD-002',NULL,'Tomatoes',15.00,'kg',20.00,300.00),(5,'ORD-002',NULL,'Onions',20.00,'kg',20.00,400.00),(6,'ORD-003',NULL,'Garam Masala',2.00,'kg',300.00,600.00),(7,'ORD-003',NULL,'Yogurt',10.00,'kg',40.00,400.00),(8,'ORD-003',NULL,'Fresh Coriander',5.00,'kg',50.00,250.00),(9,'ORD-003',NULL,'Basmati Rice',25.00,'kg',40.00,1000.00),(10,'ORD-004',NULL,'Basmati Rice',20.00,'kg',40.00,800.00),(11,'ORD-004',NULL,'Chicken',20.00,'kg',80.00,1600.00),(12,'ORD-004',NULL,'Cooking Oil',10.00,'L',50.00,500.00),(13,'ORD-004',NULL,'Yogurt',10.00,'kg',40.00,400.00),(14,'ORD-004',NULL,'Fresh Coriander',5.00,'kg',50.00,250.00),(15,'ORD-005',NULL,'Basmati Rice',26.00,'kg',40.00,1040.00),(16,'ORD-005',NULL,'Chicken',11.00,'kg',80.00,880.00),(17,'ORD-005',NULL,'Cooking Oil',18.00,'L',50.00,900.00),(18,'ORD-005',NULL,'Fresh Coriander',3.00,'kg',50.00,150.00),(19,'ORD-005',NULL,'Garam Masala',3.00,'kg',300.00,900.00),(20,'ORD-005',NULL,'Onions',11.00,'kg',20.00,220.00),(21,'ORD-005',NULL,'Tomatoes',9.00,'kg',20.00,180.00),(22,'ORD-005',NULL,'Yogurt',9.00,'kg',40.00,360.00),(23,'ORD-006',NULL,'Basmati Rice',20.00,'kg',40.00,800.00),(24,'ORD-006',NULL,'Chicken',20.00,'kg',80.00,1600.00),(25,'ORD-006',NULL,'Cooking Oil',10.00,'L',50.00,500.00),(26,'ORD-006',NULL,'Yogurt',10.00,'kg',40.00,400.00),(27,'ORD-006',NULL,'Fresh Coriander',5.00,'kg',50.00,250.00),(28,'ORD-007',NULL,'Basmati Rice',20.00,'kg',40.00,800.00),(29,'ORD-007',NULL,'Chicken',20.00,'kg',80.00,1600.00),(30,'ORD-007',NULL,'Cooking Oil',10.00,'L',50.00,500.00),(31,'ORD-007',NULL,'Yogurt',10.00,'kg',40.00,400.00),(32,'ORD-007',NULL,'Fresh Coriander',5.00,'kg',50.00,250.00),(33,'ORD-008',NULL,'few',7.00,'kg',0.00,0.00),(34,'ORD-009',NULL,'few',4.00,'kg',40.00,160.00),(35,'ORD-010',NULL,'few',20.00,'kg',0.00,0.00),(36,'ORD-011',NULL,'few',5.00,'kg',0.00,0.00),(37,'ORD-012',NULL,'few',22.00,'kg',0.00,0.00),(38,'ORD-013',NULL,'few',18.00,'kg',0.00,0.00),(39,'ORD-014',NULL,'Chicken ',7.00,'kg',0.00,0.00);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` varchar(20) NOT NULL,
  `supplier_id` int DEFAULT NULL,
  `restaurant_name` varchar(100) DEFAULT NULL,
  `order_date` date NOT NULL,
  `delivery_date` date DEFAULT NULL,
  `total_items` int NOT NULL,
  `status` enum('pending','confirmed','delivered','cancelled','rejected') NOT NULL,
  `total_cost` decimal(10,2) NOT NULL,
  `created_by` int DEFAULT NULL,
  `notes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`order_id`),
  KEY `idx_supplier` (`supplier_id`),
  KEY `idx_status` (`status`),
  KEY `idx_order_date` (`order_date`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`) ON DELETE SET NULL,
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES ('ORD-001',1,'SmartServe Restaurant','2025-10-28',NULL,3,'delivered',2900.00,1,NULL,'2025-12-30 03:35:49','2026-01-04 12:53:50'),('ORD-002',2,'SmartServe Restaurant','2025-10-27',NULL,2,'delivered',700.00,1,NULL,'2025-12-30 03:35:49','2025-12-30 03:35:49'),('ORD-003',3,'SmartServe Restaurant','2025-10-26',NULL,4,'delivered',2250.00,1,NULL,'2025-12-30 03:35:49','2025-12-30 03:35:49'),('ORD-004',1,'SmartServe Restaurant','2025-12-30',NULL,5,'delivered',3550.00,NULL,NULL,'2025-12-30 04:17:56','2026-01-04 12:53:50'),('ORD-005',1,'SmartServe Restaurant','2026-01-04',NULL,8,'delivered',4630.00,NULL,NULL,'2026-01-04 12:46:05','2026-01-04 12:53:49'),('ORD-006',1,'SmartServe Restaurant','2026-01-04',NULL,5,'delivered',3550.00,NULL,NULL,'2026-01-04 12:51:44','2026-01-04 12:53:49'),('ORD-007',1,'SmartServe Restaurant','2026-01-04',NULL,5,'delivered',3550.00,NULL,NULL,'2026-01-04 12:53:38','2026-01-04 12:53:50'),('ORD-008',2,'SmartServe Restaurant','2026-01-06',NULL,1,'delivered',0.00,NULL,NULL,'2026-01-06 08:44:42','2026-01-06 09:03:00'),('ORD-009',1,'SmartServe Restaurant','2026-01-06',NULL,1,'rejected',160.00,NULL,NULL,'2026-01-06 09:04:17','2026-01-06 09:16:56'),('ORD-010',1,'SmartServe Restaurant','2026-01-06',NULL,1,'delivered',0.00,NULL,NULL,'2026-01-06 09:19:36','2026-01-12 23:26:56'),('ORD-011',1,'SmartServe Restaurant','2026-01-06',NULL,1,'rejected',0.00,NULL,NULL,'2026-01-06 09:20:10','2026-01-06 09:20:19'),('ORD-012',1,'SmartServe Restaurant','2026-01-13',NULL,1,'delivered',0.00,NULL,NULL,'2026-01-12 23:27:15','2026-01-13 09:57:49'),('ORD-013',1,'SmartServe Restaurant','2026-01-16',NULL,1,'delivered',0.00,NULL,NULL,'2026-01-15 21:55:45','2026-01-16 01:58:08'),('ORD-014',1,'SmartServe Restaurant','2026-01-16',NULL,1,'confirmed',0.00,NULL,NULL,'2026-01-16 01:58:44','2026-01-16 02:02:27');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `permission_id` int NOT NULL AUTO_INCREMENT,
  `permission_key` varchar(100) NOT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`permission_id`),
  UNIQUE KEY `permission_key` (`permission_key`),
  KEY `idx_permission_key` (`permission_key`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES (1,'view_dashboard','Ability to view the admin dashboard','2026-01-09 17:35:43'),(2,'manage_users','Full control over user accounts (create, edit, deactivate)','2026-01-09 17:35:43'),(3,'manage_roles','Assign and update role permissions','2026-01-09 17:35:43'),(4,'view_audit_logs','Access to system activity and security logs','2026-01-09 17:35:43'),(5,'manage_settings','Configure system, security, and notification settings','2026-01-09 17:35:43'),(6,'manage_inventory','Full access to ingredient management','2026-01-09 17:35:43'),(7,'view_sales','View financial and sales analytics','2026-01-09 17:35:43'),(8,'manage_backups','Trigger and manage system backups','2026-01-09 17:35:43'),(9,'view_reports','Access to all performance and efficiency reports','2026-01-09 17:35:43');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_permissions`
--

DROP TABLE IF EXISTS `role_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_permissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `role_name` enum('admin','owner','kitchen','supplier') NOT NULL,
  `permission_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_role_permission` (`role_name`,`permission_id`),
  KEY `permission_id` (`permission_id`),
  KEY `idx_role_name` (`role_name`),
  CONSTRAINT `role_permissions_ibfk_1` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`permission_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_permissions`
--

LOCK TABLES `role_permissions` WRITE;
/*!40000 ALTER TABLE `role_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `role_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_data`
--

DROP TABLE IF EXISTS `sales_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_data` (
  `sale_id` int NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `meal_item_id` int DEFAULT NULL,
  `item_sold` varchar(100) NOT NULL,
  `quantity` int NOT NULL,
  `revenue` decimal(10,2) NOT NULL,
  `payment_method` enum('cash','card','digital') DEFAULT NULL,
  `order_type` enum('dine-in','takeaway','delivery') DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL,
  PRIMARY KEY (`sale_id`),
  KEY `idx_date` (`date`),
  KEY `idx_meal_item` (`meal_item_id`),
  KEY `idx_item_sold` (`item_sold`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `sales_data_ibfk_1` FOREIGN KEY (`meal_item_id`) REFERENCES `meal_items` (`meal_item_id`) ON DELETE SET NULL,
  CONSTRAINT `sales_data_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_data`
--

LOCK TABLES `sales_data` WRITE;
/*!40000 ALTER TABLE `sales_data` DISABLE KEYS */;
INSERT INTO `sales_data` VALUES (1,'2025-10-28',NULL,'Chicken Biryani',45,2250.00,'cash','dine-in','2025-12-30 03:35:49',1),(2,'2025-10-28',NULL,'Chicken Karahi',32,1920.00,'card','dine-in','2025-12-30 03:35:49',1),(3,'2025-10-28',NULL,'Roti',120,360.00,'cash','takeaway','2025-12-30 03:35:49',1),(4,'2025-10-27',NULL,'Chicken Biryani',38,1900.00,'card','dine-in','2025-12-30 03:35:49',1),(5,'2025-10-27',NULL,'Chicken Karahi',28,1680.00,'cash','delivery','2025-12-30 03:35:49',1),(6,'2025-10-27',NULL,'Dal Makhani',25,1000.00,'digital','dine-in','2025-12-30 03:35:49',1),(7,'2025-10-26',NULL,'Chicken Biryani',42,2100.00,'card','dine-in','2025-12-30 03:35:49',1),(8,'2025-10-26',NULL,'Mutton Korma',18,1440.00,'cash','dine-in','2025-12-30 03:35:49',1),(9,'2025-10-25',NULL,'Chicken Biryani',40,2000.00,'cash','dine-in','2025-12-30 03:35:49',1),(10,'2025-10-25',NULL,'Roti',95,285.00,'cash','takeaway','2025-12-30 03:35:49',1),(11,'2025-10-24',NULL,'Chicken Karahi',35,2100.00,'card','delivery','2025-12-30 03:35:49',1),(12,'2025-10-24',NULL,'Dal Makhani',22,880.00,'digital','dine-in','2025-12-30 03:35:49',1);
/*!40000 ALTER TABLE `sales_data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `security_settings`
--

DROP TABLE IF EXISTS `security_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `security_settings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `two_factor_enabled` tinyint(1) DEFAULT '0',
  `session_timeout_minutes` int DEFAULT '30',
  `password_policy` json DEFAULT NULL,
  `max_login_attempts` int DEFAULT '5',
  `ip_whitelist` text,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `security_settings`
--

LOCK TABLES `security_settings` WRITE;
/*!40000 ALTER TABLE `security_settings` DISABLE KEYS */;
INSERT INTO `security_settings` VALUES (1,1,30,'\"strong\"',5,NULL,'2026-01-15 13:51:28');
/*!40000 ALTER TABLE `security_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `suppliers`
--

DROP TABLE IF EXISTS `suppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `suppliers` (
  `supplier_id` int NOT NULL AUTO_INCREMENT,
  `supplier_name` varchar(100) NOT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `address` text,
  `city` varchar(50) DEFAULT NULL,
  `rating` decimal(3,2) DEFAULT '0.00',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`supplier_id`),
  KEY `idx_supplier_name` (`supplier_name`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `suppliers`
--

LOCK TABLES `suppliers` WRITE;
/*!40000 ALTER TABLE `suppliers` DISABLE KEYS */;
INSERT INTO `suppliers` VALUES (1,'Fresh Farms Supply','Hassan Mahmood','contact@freshfarms.pk','+92-321-1111111','Plot 45, Industrial Area','Lahore',4.50,1,'2025-12-30 03:35:49','2025-12-30 03:35:49'),(2,'Green Valley Organics','Sara Ahmed','info@greenvalley.pk','+92-321-2222222','Sector 12, Agriculture Zone','Islamabad',4.80,1,'2025-12-30 03:35:49','2025-12-30 03:35:49'),(3,'Spice Masters','Ali Raza','sales@spicemasters.pk','+92-321-3333333','Main Bazaar Road','Karachi',4.30,1,'2025-12-30 03:35:49','2025-12-30 03:35:49'),(4,'milk',NULL,'fablousrajlalaslyya@gmail.com','09900768',NULL,NULL,0.00,1,'2026-01-14 13:18:35','2026-01-14 13:18:35');
/*!40000 ALTER TABLE `suppliers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `system_settings`
--

DROP TABLE IF EXISTS `system_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_settings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `system_name` varchar(100) DEFAULT 'SmartServe',
  `company_name` varchar(100) DEFAULT NULL,
  `timezone` varchar(50) DEFAULT 'UTC',
  `default_language` varchar(10) DEFAULT 'en',
  `currency` varchar(10) DEFAULT 'PKR',
  `maintenance_mode` tinyint(1) DEFAULT '0',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_settings`
--

LOCK TABLES `system_settings` WRITE;
/*!40000 ALTER TABLE `system_settings` DISABLE KEYS */;
INSERT INTO `system_settings` VALUES (1,'SmartServe Platform','SmartServe Solutions','utc','en','usd',0,'2026-01-16 02:06:39');
/*!40000 ALTER TABLE `system_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `name` varchar(100) NOT NULL,
  `role` enum('admin','owner','kitchen','supplier') NOT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `address` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `last_login` timestamp NULL DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `must_reset_password` tinyint(1) NOT NULL DEFAULT '0',
  `supplier_id` int DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_email` (`email`),
  KEY `idx_role` (`role`),
  KEY `fk_user_supplier` (`supplier_id`),
  KEY `idx_must_reset_password` (`must_reset_password`),
  CONSTRAINT `fk_user_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'aaloua674@gmail.com','$2b$10$YLeOU1Tm9SD6kIrDtnofL.umfXKtCPGpQJuFzIzPKxxANSmXWYZum','Alaa','owner','+60 148533200','JOHOR','2025-12-30 03:35:49','2026-01-13 13:11:23','2026-01-13 13:11:23',1,0,NULL),(2,'kitchen@smartserve.com','$2b$10$YLeOU1Tm9SD6kIrDtnofL.umfXKtCPGpQJuFzIzPKxxANSmXWYZum','Fatima Ali','kitchen','+92-300-7654321',NULL,'2025-12-30 03:35:49','2026-01-16 02:00:27','2026-01-16 02:00:27',1,1,NULL),(3,'supplier@smartserve.com','$2b$10$YLeOU1Tm9SD6kIrDtnofL.umfXKtCPGpQJuFzIzPKxxANSmXWYZum','Fresh Farms Supply','supplier','+92-300-9876543',NULL,'2025-12-30 03:35:49','2026-01-16 02:02:01','2026-01-16 02:02:01',1,1,NULL),(4,'a.albashier987@gmail.com','$2b$10$YLeOU1Tm9SD6kIrDtnofL.umfXKtCPGpQJuFzIzPKxxANSmXWYZum','a.albashier987','admin',NULL,NULL,'2025-12-30 03:45:50','2026-01-13 12:19:04','2026-01-13 10:14:56',1,1,NULL),(5,'a987_alaa@outlook.com','$2b$10$YLeOU1Tm9SD6kIrDtnofL.umfXKtCPGpQJuFzIzPKxxANSmXWYZum','a987_alaa','admin',NULL,NULL,'2025-12-30 03:49:12','2026-01-16 23:08:20','2026-01-16 23:08:20',1,1,NULL),(6,'knlmgref@gmail.com','Albash123aaAA','knlmgref','owner',NULL,NULL,'2025-12-30 03:49:39','2026-01-13 13:32:14',NULL,1,1,NULL),(7,'alaaeddin@graduate.utm.my','$2b$10$YLeOU1Tm9SD6kIrDtnofL.umfXKtCPGpQJuFzIzPKxxANSmXWYZum','alaaeddin','admin',NULL,NULL,'2025-12-30 03:49:54','2026-01-13 12:19:04','2026-01-13 10:31:42',1,1,NULL),(14,'ahmed@gmail.com','Ahmed123','test','owner',NULL,NULL,'2026-01-01 07:06:04','2026-01-14 10:41:04','2026-01-13 13:10:56',1,1,NULL),(15,'admin@example.com','$2b$10$YLeOU1Tm9SD6kIrDtnofL.umfXKtCPGpQJuFzIzPKxxANSmXWYZum','admin','owner',NULL,NULL,'2026-01-01 07:39:07','2026-01-13 12:19:04','2026-01-13 00:45:36',1,1,NULL),(30,'owner@example.com','$2b$10$YLeOU1Tm9SD6kIrDtnofL.umfXKtCPGpQJuFzIzPKxxANSmXWYZum','owner','owner',NULL,NULL,'2026-01-06 13:22:34','2026-01-13 12:19:04',NULL,1,1,NULL),(31,'admin@smartserve.pk','$2b$10$YLeOU1Tm9SD6kIrDtnofL.umfXKtCPGpQJuFzIzPKxxANSmXWYZum','System Administrator','admin',NULL,NULL,'2026-01-10 14:07:18','2026-01-13 12:19:04','2026-01-10 14:11:30',1,1,NULL),(32,'manager@example.com','$2b$10$YLeOU1Tm9SD6kIrDtnofL.umfXKtCPGpQJuFzIzPKxxANSmXWYZum','manager','owner',NULL,NULL,'2026-01-13 00:40:52','2026-01-13 12:19:04',NULL,1,0,NULL),(33,'owner@smartserve.com','$2b$10$YLeOU1Tm9SD6kIrDtnofL.umfXKtCPGpQJuFzIzPKxxANSmXWYZum','Ahmed Khan','owner','+92-300-1234567',NULL,'2026-01-13 13:11:55','2026-01-16 01:54:13','2026-01-16 01:54:13',1,0,NULL),(34,'test456@gmail.com','$2b$10$wFDvkWztNUiyUWVDtivlMe/ufCwHroHpTRxPKMr5Lm7DCa6/g0DFm','agiza','owner','+60 123456789',NULL,'2026-01-14 10:45:57','2026-01-14 12:12:01','2026-01-14 10:46:21',1,1,NULL),(35,'majad@gmail.com','$2b$10$CYDja4oMKlOIZk0tx.s/YObj7ntdfEG4Uzu20AaEjNFFnk/sZMLbi','majad','kitchen','+60b123456789',NULL,'2026-01-15 13:36:33','2026-01-15 13:37:04','2026-01-15 13:37:04',1,1,NULL),(36,'alaaeddin123@gmail.com','$2b$10$G/ZXSDDG9AgHQUXvxiVVYuoP.bCZ01OLrkv06/lk6P6xU9kCzIJrO','Alaa Eddin','supplier','+60 123456789',NULL,'2026-01-16 02:04:25','2026-01-16 02:04:25',NULL,1,1,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wastage_log`
--

DROP TABLE IF EXISTS `wastage_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wastage_log` (
  `wastage_id` int NOT NULL AUTO_INCREMENT,
  `ingredient_id` int DEFAULT NULL,
  `item` varchar(100) NOT NULL,
  `quantity` decimal(10,2) NOT NULL,
  `reason` enum('Spoiled','Expired','Contaminated','Damaged','Over-prepared') DEFAULT NULL,
  `date` date NOT NULL,
  `estimated_cost` decimal(10,2) DEFAULT NULL,
  `recorded_by` int DEFAULT NULL,
  `notes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`wastage_id`),
  KEY `idx_date` (`date`),
  KEY `idx_ingredient` (`ingredient_id`),
  KEY `idx_reason` (`reason`),
  KEY `recorded_by` (`recorded_by`),
  CONSTRAINT `wastage_log_ibfk_1` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`ingredient_id`) ON DELETE SET NULL,
  CONSTRAINT `wastage_log_ibfk_2` FOREIGN KEY (`recorded_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wastage_log`
--

LOCK TABLES `wastage_log` WRITE;
/*!40000 ALTER TABLE `wastage_log` DISABLE KEYS */;
INSERT INTO `wastage_log` VALUES (1,NULL,'Tomatoes',2.00,'Spoiled','2025-10-27',40.00,2,NULL,'2025-12-30 03:35:49'),(2,NULL,'Fresh Coriander',0.50,'Expired','2025-10-26',25.00,2,NULL,'2025-12-30 03:35:49'),(3,NULL,'Yogurt',1.00,'Contaminated','2025-10-25',40.00,2,NULL,'2025-12-30 03:35:49');
/*!40000 ALTER TABLE `wastage_log` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-24 12:51:14
