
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

/*!40000 ALTER TABLE `cities` DISABLE KEYS */;
INSERT INTO `cities` VALUES (1,'Pune','Maharashtra',1,'2026-12-13 21:26:22'),(2,'Mumbai','Maharashtra',1,'2026-12-13 21:26:22'),(3,'Nagpur','Maharashtra',1,'2026-12-13 21:26:22'),(4,'Amravati','Maharashtra',1,'2026-12-13 21:26:22');
/*!40000 ALTER TABLE `cities` ENABLE KEYS */;

/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Citizen','Reports civic problems and tracks complaints',1,'2026-12-13 21:27:43','2026-12-13 21:27:43'),(2,'City Administrator','Manages civic complaints and city operations',1,'2026-12-13 21:27:43','2026-12-13 21:27:43'),(3,'Data Analyst','Analyzes civic data and generates reports',1,'2026-12-13 21:27:43','2026-12-13 21:27:43');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;

/*!40000 ALTER TABLE `permission_categories` DISABLE KEYS */;
INSERT INTO `permission_categories` VALUES (1,'Complaint Management','Permissions for creating, viewing, and managing civic complaints',1,'2026-12-13 21:28:57','2026-12-13 21:28:57'),(2,'User Management','Permissions for managing platform users and access',1,'2026-12-13 21:28:57','2026-12-13 21:28:57'),(3,'Analytics','Permissions for viewing civic data analytics and reports',1,'2026-12-13 21:28:57','2026-12-13 21:28:57'),(4,'Administration','Permissions for platform administration and configuration',1,'2026-12-13 21:28:57','2026-12-13 21:28:57');
/*!40000 ALTER TABLE `permission_categories` ENABLE KEYS */;

/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES (1,1,'COMPLAINT_CREATE','Create Complaint','Allows users to submit civic complaints',1,'2026-12-13 21:31:15','2026-12-13 21:31:15'),(2,1,'COMPLAINT_UPDATE','Update Complaint','Allows authorized users to update complaint details',1,'2026-12-13 21:31:15','2026-12-13 21:31:15'),(3,1,'COMPLAINT_VIEW','View Complaint','Allows users to view civic complaints',1,'2026-12-13 21:31:15','2026-12-13 21:31:15'),(4,2,'USER_MANAGE','Manage Users','Allows authorized users to manage platform users',1,'2026-12-13 21:31:15','2026-12-13 21:31:15'),(5,3,'ANALYTICS_VIEW','View Analytics','Allows users to view civic data analytics and reports',1,'2026-12-13 21:31:15','2026-12-13 21:31:15');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;

/*!40000 ALTER TABLE `role_permissions` DISABLE KEYS */;
INSERT INTO `role_permissions` VALUES (1,1,'2026-12-13 21:39:21'),(1,3,'2026-12-13 21:39:21'),(2,2,'2026-12-13 21:39:21'),(3,5,'2026-12-13 21:39:21');
/*!40000 ALTER TABLE `role_permissions` ENABLE KEYS */;

/*!40000 ALTER TABLE `complaint_categories` DISABLE KEYS */;
INSERT INTO `complaint_categories` VALUES (1,'Roads and Potholes','Road damage, potholes, and road maintenance issues',1,'2026-12-13 21:34:14','2026-12-13 21:34:14'),(2,'Water Supply','Water shortage, leakage, and water supply issues',1,'2026-12-13 21:34:14','2026-12-13 21:34:14'),(3,'Garbage and Sanitation','Garbage collection, waste disposal, and sanitation issues',1,'2026-12-13 21:34:14','2026-12-13 21:34:14'),(4,'Street Lights','Non-functional street lights and public lighting issues',1,'2026-12-13 21:34:14','2026-12-13 21:34:14'),(5,'Drainage','Blocked drains, drainage overflow, and sewerage issues',1,'2026-12-13 21:34:14','2026-12-13 21:34:14'),(6,'Electricity','Public electricity supply and infrastructure issues',1,'2026-12-13 21:34:14','2026-12-13 21:34:14');
/*!40000 ALTER TABLE `complaint_categories` ENABLE KEYS */;

/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,1,'Road Maintenance','Handles road repairs, potholes, and road infrastructure maintenance',1,'2026-12-13 21:36:05','2026-12-13 21:36:05'),(2,1,'Water Supply','Handles water supply complaints and infrastructure maintenance',1,'2026-12-13 21:36:05','2026-12-13 21:36:05'),(3,2,'Road Maintenance','Handles road repairs and road infrastructure maintenance',1,'2026-12-13 21:36:05','2026-12-13 21:36:05'),(4,2,'Sanitation','Handles garbage collection and sanitation complaints',1,'2026-12-13 21:36:05','2026-12-13 21:36:05'),(5,3,'Electrical Maintenance','Handles electrical infrastructure and public lighting maintenance',1,'2026-12-13 21:36:05','2026-12-13 21:36:05');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;

/*!40000 ALTER TABLE `complaint_statuses` DISABLE KEYS */;
INSERT INTO `complaint_statuses` VALUES (1,'Verified','Complaint has been reviewed and verified by an authorized administrator',1,'2026-12-13 21:37:10','2026-12-13 21:37:10'),(2,'Assigned','Complaint has been assigned to the responsible department',1,'2026-12-13 21:37:10','2026-12-13 21:37:10'),(3,'In Progress','Work on resolving the complaint is currently in progress',1,'2026-12-13 21:37:10','2026-12-13 21:37:10'),(4,'Resolved','Complaint has been resolved',1,'2026-12-13 21:37:10','2026-12-13 21:37:10'),(5,'Rejected','Complaint has been reviewed and rejected with a reason',1,'2026-12-13 21:37:10','2026-12-13 21:37:10'),(6,'Reopen','Previously resolved complaint has been reopened',1,'2026-12-13 21:37:10','2026-12-13 21:37:10');
/*!40000 ALTER TABLE `complaint_statuses` ENABLE KEYS */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

