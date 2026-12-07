-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: commandopos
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
-- Temporary view structure for view `activeticketsbyserverview`
--

DROP TABLE IF EXISTS `activeticketsbyserverview`;
/*!50001 DROP VIEW IF EXISTS `activeticketsbyserverview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `activeticketsbyserverview` AS SELECT 
 1 AS `order_id`,
 1 AS `server_firstname`,
 1 AS `server_lastname`,
 1 AS `table_number`,
 1 AS `order_time`,
 1 AS `table_status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `closedticketstodaybyserverview`
--

DROP TABLE IF EXISTS `closedticketstodaybyserverview`;
/*!50001 DROP VIEW IF EXISTS `closedticketstodaybyserverview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `closedticketstodaybyserverview` AS SELECT 
 1 AS `order_id`,
 1 AS `server_firstname`,
 1 AS `server_lastname`,
 1 AS `table_number`,
 1 AS `order_time`,
 1 AS `table_status`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `firstname` varchar(50) NOT NULL,
  `lastname` varchar(50) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `running_total` decimal(10,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  UNIQUE KEY `phone` (`phone`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'John','Doe','805-555-5555','john@gmail.com',48.60);
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discounts`
--

DROP TABLE IF EXISTS `discounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discounts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `description` varchar(100) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `conditions` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discounts`
--

LOCK TABLES `discounts` WRITE;
/*!40000 ALTER TABLE `discounts` DISABLE KEYS */;
/*!40000 ALTER TABLE `discounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `id` int NOT NULL AUTO_INCREMENT,
  `firstname` varchar(50) NOT NULL,
  `lastname` varchar(50) NOT NULL,
  `role_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES (1,'Alice','Smith',1),(2,'Alice','Walker',1),(3,'Brian','Stone',1),(4,'Carla','Nguyen',1);
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `employeesbyroleview`
--

DROP TABLE IF EXISTS `employeesbyroleview`;
/*!50001 DROP VIEW IF EXISTS `employeesbyroleview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `employeesbyroleview` AS SELECT 
 1 AS `employee_id`,
 1 AS `firstname`,
 1 AS `lastname`,
 1 AS `role_name`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `fetchmenubycategoryview`
--

DROP TABLE IF EXISTS `fetchmenubycategoryview`;
/*!50001 DROP VIEW IF EXISTS `fetchmenubycategoryview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `fetchmenubycategoryview` AS SELECT 
 1 AS `category`,
 1 AS `item_name`,
 1 AS `price`,
 1 AS `price_halfoff`,
 1 AS `price_free`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `fullorderdetailsview`
--

DROP TABLE IF EXISTS `fullorderdetailsview`;
/*!50001 DROP VIEW IF EXISTS `fullorderdetailsview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `fullorderdetailsview` AS SELECT 
 1 AS `order_id`,
 1 AS `firstname`,
 1 AS `lastname`,
 1 AS `item_name`,
 1 AS `category`,
 1 AS `quantity`,
 1 AS `regular_price`,
 1 AS `price_halfoff`,
 1 AS `price_free`,
 1 AS `subtotal`,
 1 AS `order_time`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `gratuitycalculationsview`
--

DROP TABLE IF EXISTS `gratuitycalculationsview`;
/*!50001 DROP VIEW IF EXISTS `gratuitycalculationsview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `gratuitycalculationsview` AS SELECT 
 1 AS `payment_day`,
 1 AS `number_of_payments`,
 1 AS `total_gratuity_collected`,
 1 AS `average_gratuity_per_payment`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `hourlyorderstatsview`
--

DROP TABLE IF EXISTS `hourlyorderstatsview`;
/*!50001 DROP VIEW IF EXISTS `hourlyorderstatsview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `hourlyorderstatsview` AS SELECT 
 1 AS `order_day`,
 1 AS `order_hour`,
 1 AS `total_orders`,
 1 AS `avg_items_per_order`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `ingredients`
--

DROP TABLE IF EXISTS `ingredients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingredients` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `provision_id` int DEFAULT NULL,
  `unit_cost` decimal(10,4) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `provision_id` (`provision_id`),
  CONSTRAINT `ingredients_ibfk_1` FOREIGN KEY (`provision_id`) REFERENCES `provisions` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingredients`
--

LOCK TABLES `ingredients` WRITE;
/*!40000 ALTER TABLE `ingredients` DISABLE KEYS */;
INSERT INTO `ingredients` VALUES (1,'Rib',1,4.5000);
/*!40000 ALTER TABLE `ingredients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `kitchenordersbytableview`
--

DROP TABLE IF EXISTS `kitchenordersbytableview`;
/*!50001 DROP VIEW IF EXISTS `kitchenordersbytableview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `kitchenordersbytableview` AS SELECT 
 1 AS `table_number`,
 1 AS `order_id`,
 1 AS `order_status`,
 1 AS `order_time`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `menu_item_ingredients`
--

DROP TABLE IF EXISTS `menu_item_ingredients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_item_ingredients` (
  `id` int NOT NULL AUTO_INCREMENT,
  `menu_item_id` int NOT NULL,
  `ingredient_id` int NOT NULL,
  `quantity_used` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `menu_item_id` (`menu_item_id`),
  KEY `ingredient_id` (`ingredient_id`),
  CONSTRAINT `menu_item_ingredients_ibfk_1` FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`id`) ON DELETE CASCADE,
  CONSTRAINT `menu_item_ingredients_ibfk_2` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_item_ingredients`
--

LOCK TABLES `menu_item_ingredients` WRITE;
/*!40000 ALTER TABLE `menu_item_ingredients` DISABLE KEYS */;
/*!40000 ALTER TABLE `menu_item_ingredients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_items`
--

DROP TABLE IF EXISTS `menu_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `category` enum('Starters','Mains','Drinks') NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `taxable` tinyint(1) NOT NULL,
  `tax_id` int DEFAULT NULL,
  `is_alcoholic` tinyint(1) DEFAULT '0',
  `price_halfoff` decimal(10,2) DEFAULT NULL,
  `price_free` decimal(10,2) DEFAULT '0.00',
  `cost` decimal(10,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `fk_tax_id` (`tax_id`),
  CONSTRAINT `fk_tax_id` FOREIGN KEY (`tax_id`) REFERENCES `taxes` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_items`
--

LOCK TABLES `menu_items` WRITE;
/*!40000 ALTER TABLE `menu_items` DISABLE KEYS */;
INSERT INTO `menu_items` VALUES (1,'Nachos','Starters',7.99,1,1,0,4.00,0.00,0.00),(2,'Fried Pickles','Starters',6.99,1,1,0,3.50,0.00,0.00),(3,'Hot Wings','Starters',9.99,1,1,0,5.00,0.00,0.00),(4,'Mozzarella Cheese Sticks','Starters',8.49,1,1,0,4.25,0.00,0.00),(5,'Jalapeno Poppers','Starters',7.49,1,1,0,3.75,0.00,0.00),(6,'BBQ Ribs (Full-Rack)','Mains',18.99,1,1,0,9.50,0.00,0.00),(7,'Grilled Chicken Salad','Mains',12.99,1,1,0,6.50,0.00,0.00),(8,'Sloppy Joe','Mains',10.49,1,1,0,5.25,0.00,0.00),(9,'Grilled Chicken Sandwich','Mains',11.49,1,1,0,5.75,0.00,0.00),(10,'Smoky Grilled Burger','Mains',13.49,1,1,0,6.75,0.00,0.00),(11,'Loaded Fries','Mains',9.99,1,1,0,5.00,0.00,0.00),(12,'Margarita','Drinks',8.99,1,2,1,4.50,0.00,0.00),(13,'Draft Beer','Drinks',5.99,1,2,1,3.00,0.00,0.00),(14,'Spiked Lemonade','Drinks',7.49,1,2,1,3.75,0.00,0.00),(15,'Soda','Drinks',2.99,0,3,0,1.50,0.00,0.00);
/*!40000 ALTER TABLE `menu_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `menuitemingredientsview`
--

DROP TABLE IF EXISTS `menuitemingredientsview`;
/*!50001 DROP VIEW IF EXISTS `menuitemingredientsview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `menuitemingredientsview` AS SELECT 
 1 AS `menu_item_id`,
 1 AS `menu_item_name`,
 1 AS `ingredient_name`,
 1 AS `quantity_used`,
 1 AS `unit_cost`,
 1 AS `ingredient_cost`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `menuitemoptionsview`
--

DROP TABLE IF EXISTS `menuitemoptionsview`;
/*!50001 DROP VIEW IF EXISTS `menuitemoptionsview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `menuitemoptionsview` AS SELECT 
 1 AS `menu_item_id`,
 1 AS `menu_item_name`,
 1 AS `extra_name`,
 1 AS `extra_price`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `menuitemswithprofitmarginview`
--

DROP TABLE IF EXISTS `menuitemswithprofitmarginview`;
/*!50001 DROP VIEW IF EXISTS `menuitemswithprofitmarginview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `menuitemswithprofitmarginview` AS SELECT 
 1 AS `menu_item_id`,
 1 AS `item_name`,
 1 AS `price`,
 1 AS `cost`,
 1 AS `profit_margin_percent`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `order_extras`
--

DROP TABLE IF EXISTS `order_extras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_extras` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_item_id` int NOT NULL,
  `extra_name` varchar(100) NOT NULL,
  `extra_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `order_item_id` (`order_item_id`),
  CONSTRAINT `order_extras_ibfk_1` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_extras`
--

LOCK TABLES `order_extras` WRITE;
/*!40000 ALTER TABLE `order_extras` DISABLE KEYS */;
INSERT INTO `order_extras` VALUES (1,1,'Extra Cheese',2.00);
/*!40000 ALTER TABLE `order_extras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `menu_item_id` int NOT NULL,
  `quantity` int NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `menu_item_id` (`menu_item_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,1,2,20.00),(2,1,2,1,25.00);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `orderitemsbyservicetypeview`
--

DROP TABLE IF EXISTS `orderitemsbyservicetypeview`;
/*!50001 DROP VIEW IF EXISTS `orderitemsbyservicetypeview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `orderitemsbyservicetypeview` AS SELECT 
 1 AS `order_id`,
 1 AS `item_name`,
 1 AS `service_type`,
 1 AS `quantity`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int DEFAULT NULL,
  `table_id` int DEFAULT NULL,
  `total` decimal(10,2) NOT NULL,
  `tax` decimal(10,2) NOT NULL,
  `discount_id` int DEFAULT NULL,
  `order_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `server_id` int DEFAULT NULL,
  `order_status` varchar(50) DEFAULT NULL,
  `delivery_type` varchar(20) DEFAULT 'sit down',
  PRIMARY KEY (`id`),
  KEY `customer_id` (`customer_id`),
  KEY `table_id` (`table_id`),
  KEY `discount_id` (`discount_id`),
  KEY `fk_orders_server` (`server_id`),
  CONSTRAINT `fk_orders_server` FOREIGN KEY (`server_id`) REFERENCES `employees` (`id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL,
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`table_id`) REFERENCES `tables` (`id`) ON DELETE SET NULL,
  CONSTRAINT `orders_ibfk_3` FOREIGN KEY (`discount_id`) REFERENCES `discounts` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,1,1,45.00,3.60,NULL,'2025-04-09 21:45:52',NULL,'kitchen','sit down');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `payment_method` enum('Cash','Card') NOT NULL,
  `total_cash` decimal(10,2) NOT NULL,
  `total_tax` decimal(10,2) NOT NULL,
  `total_tender` decimal(10,2) NOT NULL,
  `running_total` decimal(10,2) NOT NULL,
  `payment_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `gratuity` decimal(10,2) DEFAULT '0.00',
  `total_discounts` decimal(10,2) DEFAULT '0.00',
  `daily_cash` decimal(10,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (10,1,'Cash',45.00,3.60,48.60,48.60,'2025-04-09 22:44:42',5.00,0.00,48.60);
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payroll_summary`
--

DROP TABLE IF EXISTS `payroll_summary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payroll_summary` (
  `id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int NOT NULL,
  `role_id` int NOT NULL,
  `pay_period_start` date NOT NULL,
  `pay_period_end` date NOT NULL,
  `hours_worked` decimal(5,2) NOT NULL DEFAULT '0.00',
  `hourly_rate` decimal(10,2) NOT NULL,
  `total_pay` decimal(10,2) NOT NULL,
  `generated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `employee_id` (`employee_id`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `payroll_summary_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE,
  CONSTRAINT `payroll_summary_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payroll_summary`
--

LOCK TABLES `payroll_summary` WRITE;
/*!40000 ALTER TABLE `payroll_summary` DISABLE KEYS */;
INSERT INTO `payroll_summary` VALUES (1,1,1,'2025-04-01','2025-04-09',8.00,15.00,120.00,'2025-04-09 22:02:34');
/*!40000 ALTER TABLE `payroll_summary` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `provision_log`
--

DROP TABLE IF EXISTS `provision_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `provision_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `provision_id` int DEFAULT NULL,
  `updated_total_units` int DEFAULT NULL,
  `updated_total_cost` decimal(10,2) DEFAULT NULL,
  `log_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `provision_log`
--

LOCK TABLES `provision_log` WRITE;
/*!40000 ALTER TABLE `provision_log` DISABLE KEYS */;
INSERT INTO `provision_log` VALUES (2,1,30,135.00,'2025-05-15 01:03:28');
/*!40000 ALTER TABLE `provision_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `provisioningallotmentsview`
--

DROP TABLE IF EXISTS `provisioningallotmentsview`;
/*!50001 DROP VIEW IF EXISTS `provisioningallotmentsview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `provisioningallotmentsview` AS SELECT 
 1 AS `provision_id`,
 1 AS `provision_name`,
 1 AS `total_units`,
 1 AS `total_cost`,
 1 AS `cost_per_unit`,
 1 AS `ingredient_name`,
 1 AS `unit_cost`,
 1 AS `estimated_servings`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `provisions`
--

DROP TABLE IF EXISTS `provisions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `provisions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `vendor_id` int DEFAULT NULL,
  `provision_name` varchar(100) DEFAULT NULL,
  `total_units` int DEFAULT NULL,
  `total_cost` decimal(10,2) DEFAULT NULL,
  `provision_date` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `vendor_id` (`vendor_id`),
  CONSTRAINT `provisions_ibfk_1` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `provisions`
--

LOCK TABLES `provisions` WRITE;
/*!40000 ALTER TABLE `provisions` DISABLE KEYS */;
INSERT INTO `provisions` VALUES (1,1,'Rack of Ribs',24,120.00,'2025-05-14');
/*!40000 ALTER TABLE `provisions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recipes`
--

DROP TABLE IF EXISTS `recipes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `menu_item_id` int DEFAULT NULL,
  `ingredient_id` int DEFAULT NULL,
  `units_used` decimal(10,2) DEFAULT NULL,
  `cost_contribution` decimal(10,4) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `menu_item_id` (`menu_item_id`),
  KEY `ingredient_id` (`ingredient_id`),
  CONSTRAINT `recipes_ibfk_1` FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`id`),
  CONSTRAINT `recipes_ibfk_2` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipes`
--

LOCK TABLES `recipes` WRITE;
/*!40000 ALTER TABLE `recipes` DISABLE KEYS */;
INSERT INTO `recipes` VALUES (1,6,1,1.00,4.5000);
/*!40000 ALTER TABLE `recipes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `refunds`
--

DROP TABLE IF EXISTS `refunds`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `refunds` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `refund_reason` text NOT NULL,
  `refund_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `refunds_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `refunds`
--

LOCK TABLES `refunds` WRITE;
/*!40000 ALTER TABLE `refunds` DISABLE KEYS */;
/*!40000 ALTER TABLE `refunds` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `role_name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Server');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tables`
--

DROP TABLE IF EXISTS `tables`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tables` (
  `id` int NOT NULL AUTO_INCREMENT,
  `table_number` int NOT NULL,
  `capacity` int NOT NULL,
  `status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `table_number` (`table_number`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tables`
--

LOCK TABLES `tables` WRITE;
/*!40000 ALTER TABLE `tables` DISABLE KEYS */;
INSERT INTO `tables` VALUES (1,1,4,'occupied'),(2,4,4,'occupied'),(3,5,4,'occupied'),(4,6,4,'occupied');
/*!40000 ALTER TABLE `tables` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `taxcalculationsview`
--

DROP TABLE IF EXISTS `taxcalculationsview`;
/*!50001 DROP VIEW IF EXISTS `taxcalculationsview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `taxcalculationsview` AS SELECT 
 1 AS `payment_day`,
 1 AS `number_of_payments`,
 1 AS `total_tax_collected`,
 1 AS `average_tax_per_payment`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `taxes`
--

DROP TABLE IF EXISTS `taxes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `taxes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tax_type` varchar(50) NOT NULL,
  `tax_rate` decimal(5,4) NOT NULL COMMENT 'e.g., 0.0725 for 7.25%',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `taxes`
--

LOCK TABLES `taxes` WRITE;
/*!40000 ALTER TABLE `taxes` DISABLE KEYS */;
INSERT INTO `taxes` VALUES (1,'General Sales Tax',0.0725),(2,'Alcohol Tax',0.1000),(3,'No Tax',0.0000);
/*!40000 ALTER TABLE `taxes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `threepricespermenuitemview`
--

DROP TABLE IF EXISTS `threepricespermenuitemview`;
/*!50001 DROP VIEW IF EXISTS `threepricespermenuitemview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `threepricespermenuitemview` AS SELECT 
 1 AS `id`,
 1 AS `name`,
 1 AS `category`,
 1 AS `price`,
 1 AS `price_halfoff`,
 1 AS `price_free`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `ticket_splits`
--

DROP TABLE IF EXISTS `ticket_splits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_splits` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `split_amount` decimal(10,2) NOT NULL,
  `payment_method` enum('Cash','Card') NOT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `ticket_splits_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ticket_splits`
--

LOCK TABLES `ticket_splits` WRITE;
/*!40000 ALTER TABLE `ticket_splits` DISABLE KEYS */;
/*!40000 ALTER TABLE `ticket_splits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `ticketsbydeliverytypeview`
--

DROP TABLE IF EXISTS `ticketsbydeliverytypeview`;
/*!50001 DROP VIEW IF EXISTS `ticketsbydeliverytypeview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `ticketsbydeliverytypeview` AS SELECT 
 1 AS `order_id`,
 1 AS `delivery_type`,
 1 AS `order_time`,
 1 AS `table_number`,
 1 AS `server_firstname`,
 1 AS `server_lastname`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `timekeeping`
--

DROP TABLE IF EXISTS `timekeeping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `timekeeping` (
  `id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int NOT NULL,
  `clock_in` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `clock_out` timestamp NULL DEFAULT NULL,
  `payroll_summary_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `employee_id` (`employee_id`),
  KEY `fk_timekeeping_payroll` (`payroll_summary_id`),
  CONSTRAINT `fk_timekeeping_payroll` FOREIGN KEY (`payroll_summary_id`) REFERENCES `payroll_summary` (`id`) ON DELETE SET NULL,
  CONSTRAINT `timekeeping_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `timekeeping`
--

LOCK TABLES `timekeeping` WRITE;
/*!40000 ALTER TABLE `timekeeping` DISABLE KEYS */;
INSERT INTO `timekeeping` VALUES (1,1,'2025-04-09 16:00:00','2025-04-10 00:00:00',NULL);
/*!40000 ALTER TABLE `timekeeping` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `totalsalesbydayview`
--

DROP TABLE IF EXISTS `totalsalesbydayview`;
/*!50001 DROP VIEW IF EXISTS `totalsalesbydayview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `totalsalesbydayview` AS SELECT 
 1 AS `day`,
 1 AS `total_gross`,
 1 AS `total_tax`,
 1 AS `total_gratuity`,
 1 AS `total_discounts`,
 1 AS `total_refunds`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `totalsalesbytenderperdayview`
--

DROP TABLE IF EXISTS `totalsalesbytenderperdayview`;
/*!50001 DROP VIEW IF EXISTS `totalsalesbytenderperdayview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `totalsalesbytenderperdayview` AS SELECT 
 1 AS `day`,
 1 AS `payment_method`,
 1 AS `total_sales`,
 1 AS `total_tax`,
 1 AS `total_gratuity`,
 1 AS `total_discounts`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `vendor_orders`
--

DROP TABLE IF EXISTS `vendor_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor_orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `vendor_id` int NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `order_date` date NOT NULL,
  PRIMARY KEY (`id`),
  KEY `vendor_id` (`vendor_id`),
  CONSTRAINT `vendor_orders_ibfk_1` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor_orders`
--

LOCK TABLES `vendor_orders` WRITE;
/*!40000 ALTER TABLE `vendor_orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `vendor_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vendormonthlyspendingview`
--

DROP TABLE IF EXISTS `vendormonthlyspendingview`;
/*!50001 DROP VIEW IF EXISTS `vendormonthlyspendingview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vendormonthlyspendingview` AS SELECT 
 1 AS `vendor_id`,
 1 AS `vendor_name`,
 1 AS `purchase_year`,
 1 AS `purchase_month`,
 1 AS `total_spent`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `vendors`
--

DROP TABLE IF EXISTS `vendors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendors` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `contact_info` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendors`
--

LOCK TABLES `vendors` WRITE;
/*!40000 ALTER TABLE `vendors` DISABLE KEYS */;
INSERT INTO `vendors` VALUES (1,'MeatMaster Supplies','meatmaster@yahoo.com');
/*!40000 ALTER TABLE `vendors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `weeklyemployeehoursview`
--

DROP TABLE IF EXISTS `weeklyemployeehoursview`;
/*!50001 DROP VIEW IF EXISTS `weeklyemployeehoursview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `weeklyemployeehoursview` AS SELECT 
 1 AS `employee_id`,
 1 AS `firstname`,
 1 AS `lastname`,
 1 AS `week_number`,
 1 AS `year`,
 1 AS `total_hours`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `activeticketsbyserverview`
--

/*!50001 DROP VIEW IF EXISTS `activeticketsbyserverview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `activeticketsbyserverview` AS select `o`.`id` AS `order_id`,`e`.`firstname` AS `server_firstname`,`e`.`lastname` AS `server_lastname`,`t`.`table_number` AS `table_number`,`o`.`order_time` AS `order_time`,`t`.`status` AS `table_status` from ((`orders` `o` join `employees` `e` on((`o`.`server_id` = `e`.`id`))) join `tables` `t` on((`o`.`table_id` = `t`.`id`))) where (`t`.`status` = 'occupied') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `closedticketstodaybyserverview`
--

/*!50001 DROP VIEW IF EXISTS `closedticketstodaybyserverview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `closedticketstodaybyserverview` AS select `o`.`id` AS `order_id`,`e`.`firstname` AS `server_firstname`,`e`.`lastname` AS `server_lastname`,`t`.`table_number` AS `table_number`,`o`.`order_time` AS `order_time`,`t`.`status` AS `table_status` from ((`orders` `o` join `employees` `e` on((`o`.`server_id` = `e`.`id`))) join `tables` `t` on((`o`.`table_id` = `t`.`id`))) where ((`t`.`status` = 'available') and (cast(`o`.`order_time` as date) = curdate())) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `employeesbyroleview`
--

/*!50001 DROP VIEW IF EXISTS `employeesbyroleview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `employeesbyroleview` AS select `e`.`id` AS `employee_id`,`e`.`firstname` AS `firstname`,`e`.`lastname` AS `lastname`,`r`.`role_name` AS `role_name` from (`employees` `e` join `roles` `r` on((`e`.`role_id` = `r`.`id`))) order by `r`.`role_name`,`e`.`lastname` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `fetchmenubycategoryview`
--

/*!50001 DROP VIEW IF EXISTS `fetchmenubycategoryview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `fetchmenubycategoryview` AS select `menu_items`.`category` AS `category`,`menu_items`.`name` AS `item_name`,`menu_items`.`price` AS `price`,`menu_items`.`price_halfoff` AS `price_halfoff`,`menu_items`.`price_free` AS `price_free` from `menu_items` order by `menu_items`.`category`,`menu_items`.`name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `fullorderdetailsview`
--

/*!50001 DROP VIEW IF EXISTS `fullorderdetailsview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `fullorderdetailsview` AS select `o`.`id` AS `order_id`,`c`.`firstname` AS `firstname`,`c`.`lastname` AS `lastname`,`mi`.`name` AS `item_name`,`mi`.`category` AS `category`,`oi`.`quantity` AS `quantity`,`mi`.`price` AS `regular_price`,`mi`.`price_halfoff` AS `price_halfoff`,`mi`.`price_free` AS `price_free`,`oi`.`subtotal` AS `subtotal`,`o`.`order_time` AS `order_time` from (((`orders` `o` join `customers` `c` on((`o`.`customer_id` = `c`.`id`))) join `order_items` `oi` on((`o`.`id` = `oi`.`order_id`))) join `menu_items` `mi` on((`oi`.`menu_item_id` = `mi`.`id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `gratuitycalculationsview`
--

/*!50001 DROP VIEW IF EXISTS `gratuitycalculationsview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `gratuitycalculationsview` AS select cast(`p`.`payment_time` as date) AS `payment_day`,count(`p`.`id`) AS `number_of_payments`,sum(`p`.`gratuity`) AS `total_gratuity_collected`,round(avg(`p`.`gratuity`),2) AS `average_gratuity_per_payment` from `payments` `p` group by cast(`p`.`payment_time` as date) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `hourlyorderstatsview`
--

/*!50001 DROP VIEW IF EXISTS `hourlyorderstatsview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `hourlyorderstatsview` AS select cast(`o`.`order_time` as date) AS `order_day`,hour(`o`.`order_time`) AS `order_hour`,count(distinct `o`.`id`) AS `total_orders`,round((count(`oi`.`id`) / count(distinct `o`.`id`)),2) AS `avg_items_per_order` from (`orders` `o` join `order_items` `oi` on((`o`.`id` = `oi`.`order_id`))) group by `order_day`,`order_hour` order by `order_day`,`order_hour` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `kitchenordersbytableview`
--

/*!50001 DROP VIEW IF EXISTS `kitchenordersbytableview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `kitchenordersbytableview` AS select `t`.`table_number` AS `table_number`,`o`.`id` AS `order_id`,`o`.`order_status` AS `order_status`,`o`.`order_time` AS `order_time` from (`orders` `o` join `tables` `t` on((`o`.`table_id` = `t`.`id`))) where (`o`.`order_status` = 'kitchen') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `menuitemingredientsview`
--

/*!50001 DROP VIEW IF EXISTS `menuitemingredientsview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `menuitemingredientsview` AS select `mi`.`id` AS `menu_item_id`,`mi`.`name` AS `menu_item_name`,`ing`.`name` AS `ingredient_name`,`mii`.`quantity_used` AS `quantity_used`,`ing`.`unit_cost` AS `unit_cost`,round((`mii`.`quantity_used` * `ing`.`unit_cost`),2) AS `ingredient_cost` from ((`menu_items` `mi` join `menu_item_ingredients` `mii` on((`mi`.`id` = `mii`.`menu_item_id`))) join `ingredients` `ing` on((`mii`.`ingredient_id` = `ing`.`id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `menuitemoptionsview`
--

/*!50001 DROP VIEW IF EXISTS `menuitemoptionsview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `menuitemoptionsview` AS select distinct `mi`.`id` AS `menu_item_id`,`mi`.`name` AS `menu_item_name`,`oe`.`extra_name` AS `extra_name`,`oe`.`extra_price` AS `extra_price` from ((`menu_items` `mi` join `order_items` `oi` on((`mi`.`id` = `oi`.`menu_item_id`))) join `order_extras` `oe` on((`oi`.`id` = `oe`.`order_item_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `menuitemswithprofitmarginview`
--

/*!50001 DROP VIEW IF EXISTS `menuitemswithprofitmarginview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `menuitemswithprofitmarginview` AS select `menu_items`.`id` AS `menu_item_id`,`menu_items`.`name` AS `item_name`,`menu_items`.`price` AS `price`,`menu_items`.`cost` AS `cost`,round((((`menu_items`.`price` - `menu_items`.`cost`) / `menu_items`.`cost`) * 100),2) AS `profit_margin_percent` from `menu_items` where (`menu_items`.`cost` > 0) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `orderitemsbyservicetypeview`
--

/*!50001 DROP VIEW IF EXISTS `orderitemsbyservicetypeview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `orderitemsbyservicetypeview` AS select `o`.`id` AS `order_id`,`mi`.`name` AS `item_name`,`mi`.`category` AS `service_type`,`oi`.`quantity` AS `quantity` from ((`orders` `o` join `order_items` `oi` on((`o`.`id` = `oi`.`order_id`))) join `menu_items` `mi` on((`oi`.`menu_item_id` = `mi`.`id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `provisioningallotmentsview`
--

/*!50001 DROP VIEW IF EXISTS `provisioningallotmentsview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `provisioningallotmentsview` AS select `p`.`id` AS `provision_id`,`p`.`provision_name` AS `provision_name`,`p`.`total_units` AS `total_units`,`p`.`total_cost` AS `total_cost`,round((`p`.`total_cost` / `p`.`total_units`),2) AS `cost_per_unit`,`i`.`name` AS `ingredient_name`,`i`.`unit_cost` AS `unit_cost`,round((`p`.`total_units` / (`p`.`total_cost` / `i`.`unit_cost`)),2) AS `estimated_servings` from (`provisions` `p` join `ingredients` `i` on((`p`.`id` = `i`.`provision_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `taxcalculationsview`
--

/*!50001 DROP VIEW IF EXISTS `taxcalculationsview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `taxcalculationsview` AS select cast(`p`.`payment_time` as date) AS `payment_day`,count(`p`.`id`) AS `number_of_payments`,sum(`p`.`total_tax`) AS `total_tax_collected`,round(avg(`p`.`total_tax`),2) AS `average_tax_per_payment` from `payments` `p` group by cast(`p`.`payment_time` as date) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `threepricespermenuitemview`
--

/*!50001 DROP VIEW IF EXISTS `threepricespermenuitemview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `threepricespermenuitemview` AS select `menu_items`.`id` AS `id`,`menu_items`.`name` AS `name`,`menu_items`.`category` AS `category`,`menu_items`.`price` AS `price`,`menu_items`.`price_halfoff` AS `price_halfoff`,`menu_items`.`price_free` AS `price_free` from `menu_items` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `ticketsbydeliverytypeview`
--

/*!50001 DROP VIEW IF EXISTS `ticketsbydeliverytypeview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `ticketsbydeliverytypeview` AS select `o`.`id` AS `order_id`,`o`.`delivery_type` AS `delivery_type`,`o`.`order_time` AS `order_time`,`t`.`table_number` AS `table_number`,`e`.`firstname` AS `server_firstname`,`e`.`lastname` AS `server_lastname` from ((`orders` `o` left join `tables` `t` on((`o`.`table_id` = `t`.`id`))) left join `employees` `e` on((`o`.`server_id` = `e`.`id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `totalsalesbydayview`
--

/*!50001 DROP VIEW IF EXISTS `totalsalesbydayview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `totalsalesbydayview` AS select cast(`p`.`payment_time` as date) AS `day`,sum(`p`.`total_tender`) AS `total_gross`,sum(`p`.`total_tax`) AS `total_tax`,sum(`p`.`gratuity`) AS `total_gratuity`,sum(`p`.`total_discounts`) AS `total_discounts`,ifnull(sum(`r`.`amount`),0) AS `total_refunds` from (`payments` `p` left join `refunds` `r` on(((`p`.`order_id` = `r`.`order_id`) and (cast(`p`.`payment_time` as date) = cast(`r`.`refund_time` as date))))) group by cast(`p`.`payment_time` as date) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `totalsalesbytenderperdayview`
--

/*!50001 DROP VIEW IF EXISTS `totalsalesbytenderperdayview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `totalsalesbytenderperdayview` AS select cast(`p`.`payment_time` as date) AS `day`,`p`.`payment_method` AS `payment_method`,sum(`p`.`total_tender`) AS `total_sales`,sum(`p`.`total_tax`) AS `total_tax`,sum(`p`.`gratuity`) AS `total_gratuity`,sum(`p`.`total_discounts`) AS `total_discounts` from `payments` `p` group by cast(`p`.`payment_time` as date),`p`.`payment_method` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vendormonthlyspendingview`
--

/*!50001 DROP VIEW IF EXISTS `vendormonthlyspendingview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vendormonthlyspendingview` AS select `v`.`id` AS `vendor_id`,`v`.`name` AS `vendor_name`,year(`vo`.`order_date`) AS `purchase_year`,month(`vo`.`order_date`) AS `purchase_month`,sum(`vo`.`amount`) AS `total_spent` from (`vendor_orders` `vo` join `vendors` `v` on((`vo`.`vendor_id` = `v`.`id`))) group by `v`.`id`,`purchase_year`,`purchase_month` order by `vendor_name`,`purchase_year`,`purchase_month` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `weeklyemployeehoursview`
--

/*!50001 DROP VIEW IF EXISTS `weeklyemployeehoursview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `weeklyemployeehoursview` AS select `e`.`id` AS `employee_id`,`e`.`firstname` AS `firstname`,`e`.`lastname` AS `lastname`,week(`t`.`clock_in`,1) AS `week_number`,year(`t`.`clock_in`) AS `year`,sum((timestampdiff(SECOND,`t`.`clock_in`,`t`.`clock_out`) / 3600)) AS `total_hours` from (`timekeeping` `t` join `employees` `e` on((`t`.`employee_id` = `e`.`id`))) where (`t`.`clock_out` is not null) group by `e`.`id`,`year`,`week_number` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-05-15 20:21:40
