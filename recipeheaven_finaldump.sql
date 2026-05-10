-- MySQL dump 10.19  Distrib 10.3.38-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: recipeheaven
-- ------------------------------------------------------
-- Server version	10.3.38-MariaDB-0+deb10u1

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
-- Table structure for table `Category`
--

DROP TABLE IF EXISTS `Category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Category` (
  `CategoryID` int(11) NOT NULL AUTO_INCREMENT,
  `CategoryName` varchar(255) NOT NULL,
  PRIMARY KEY (`CategoryID`),
  UNIQUE KEY `CategoryName` (`CategoryName`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci `ENCRYPTION_KEY_ID`=100;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Category`
--

LOCK TABLES `Category` WRITE;
/*!40000 ALTER TABLE `Category` DISABLE KEYS */;
INSERT INTO `Category` VALUES (1,'Appetizers'),(19,'Baked Goods'),(5,'Beverages'),(7,'Breakfast'),(8,'Brunch'),(3,'Desserts'),(10,'Drinks'),(12,'Entrees'),(16,'Grilled Dishes'),(14,'Healthy Choices'),(15,'Kids Menu'),(2,'Main Course'),(17,'Pasta'),(13,'Pastries'),(4,'Salads'),(20,'Sauces'),(18,'Seafood'),(9,'Side Dishes'),(6,'Snacks'),(11,'Soups');
/*!40000 ALTER TABLE `Category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `DeletedRecipesLog`
--

DROP TABLE IF EXISTS `DeletedRecipesLog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `DeletedRecipesLog` (
  `LogID` int(11) NOT NULL AUTO_INCREMENT,
  `RecipeID` int(11) NOT NULL,
  `DeletedDate` datetime NOT NULL,
  PRIMARY KEY (`LogID`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci `ENCRYPTION_KEY_ID`=100;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `DeletedRecipesLog`
--

LOCK TABLES `DeletedRecipesLog` WRITE;
/*!40000 ALTER TABLE `DeletedRecipesLog` DISABLE KEYS */;
INSERT INTO `DeletedRecipesLog` VALUES (4,3,'2024-11-23 21:07:57'),(5,20,'2024-11-23 21:07:57'),(6,21,'2024-11-23 21:07:57'),(7,71,'2024-12-03 13:49:40'),(8,72,'2024-12-03 14:09:29'),(9,73,'2024-12-03 14:09:34'),(10,74,'2024-12-03 14:15:58'),(11,75,'2024-12-03 14:17:44'),(12,76,'2024-12-03 14:26:07'),(13,77,'2024-12-03 14:27:04'),(14,78,'2024-12-03 14:35:05'),(15,79,'2024-12-03 14:40:03'),(16,80,'2024-12-03 14:40:08'),(17,81,'2024-12-03 14:45:34'),(18,82,'2024-12-03 17:39:13'),(19,83,'2024-12-03 17:39:18'),(20,84,'2024-12-03 17:39:22'),(21,86,'2024-12-03 17:42:15'),(22,87,'2024-12-03 17:42:23'),(23,90,'2024-12-03 18:05:24'),(24,91,'2024-12-03 18:05:28'),(25,92,'2024-12-03 18:05:32'),(26,93,'2024-12-03 18:05:36'),(27,94,'2024-12-03 18:05:42'),(28,95,'2024-12-03 18:05:47'),(29,85,'2024-12-04 08:24:58'),(30,97,'2024-12-04 14:06:13'),(31,88,'2024-12-04 14:06:37');
/*!40000 ALTER TABLE `DeletedRecipesLog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `FavoriteActionsLog`
--

DROP TABLE IF EXISTS `FavoriteActionsLog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `FavoriteActionsLog` (
  `LogID` int(11) NOT NULL AUTO_INCREMENT,
  `UserID` int(11) NOT NULL,
  `RecipeID` int(11) NOT NULL,
  `ActionDate` datetime NOT NULL,
  PRIMARY KEY (`LogID`),
  KEY `UserID` (`UserID`),
  KEY `RecipeID` (`RecipeID`),
  CONSTRAINT `FavoriteActionsLog_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `User` (`UserID`),
  CONSTRAINT `FavoriteActionsLog_ibfk_2` FOREIGN KEY (`RecipeID`) REFERENCES `Recipe` (`RecipeID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci `ENCRYPTION_KEY_ID`=100;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `FavoriteActionsLog`
--

LOCK TABLES `FavoriteActionsLog` WRITE;
/*!40000 ALTER TABLE `FavoriteActionsLog` DISABLE KEYS */;
INSERT INTO `FavoriteActionsLog` VALUES (1,1,4,'2024-11-23 21:46:12');
/*!40000 ALTER TABLE `FavoriteActionsLog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `FavoriteRecipes`
--

DROP TABLE IF EXISTS `FavoriteRecipes`;
/*!50001 DROP VIEW IF EXISTS `FavoriteRecipes`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `FavoriteRecipes` AS SELECT
 1 AS `UserID`,
  1 AS `RecipeID`,
  1 AS `RecipeName` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `HighRatedRecipes`
--

DROP TABLE IF EXISTS `HighRatedRecipes`;
/*!50001 DROP VIEW IF EXISTS `HighRatedRecipes`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `HighRatedRecipes` AS SELECT
 1 AS `RecipeID`,
  1 AS `RecipeName`,
  1 AS `Rating` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Ingredient`
--

DROP TABLE IF EXISTS `Ingredient`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Ingredient` (
  `IngredientID` int(11) NOT NULL AUTO_INCREMENT,
  `IngredientName` varchar(100) DEFAULT NULL,
  `Unit` varchar(50) DEFAULT NULL,
  `Type` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`IngredientID`)
) ENGINE=InnoDB AUTO_INCREMENT=118 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci `ENCRYPTION_KEY_ID`=100;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Ingredient`
--

LOCK TABLES `Ingredient` WRITE;
/*!40000 ALTER TABLE `Ingredient` DISABLE KEYS */;
INSERT INTO `Ingredient` VALUES (1,'Tomato','kg','Vegetable'),(2,'Chicken Breast','g','Meat'),(3,'Sugar','g','Condiment'),(4,'Lettuce','head','Vegetable'),(5,'Cheese','g','Dairy'),(6,'Chocolate','g','Candy'),(7,'Vanilla Extract','ml','Flavoring'),(8,'Blueberries','g','Fruit'),(9,'Strawberries','g','Fruit'),(10,'Apples','g','Fruit'),(11,'Raspberries','g','Fruit'),(12,'Bananas','g','Fruit'),(13,'Yogurt','g','Dairy'),(14,'Granola','g','Grain'),(15,'Honey','g','Flavoring'),(16,'Orange Juice','ml','Juice'),(17,'Cucumber','unit','Vegetable'),(18,'Cherry Tomatoes','unit','Vegetable'),(19,'Lemon','unit','Fruit'),(20,'Mustard','g','Condiment'),(21,'Carrot','unit','Vegetable'),(22,'Celery','unit','Vegetable'),(23,'Red Wine','ml','Condiment'),(24,'Bay Leaves','g','Herb'),(25,'Parmesan Cheese','g','Dairy'),(26,'Tomato Paste','g','Condiment'),(27,'Cocoa Powder','g','Condiment'),(28,'Baking Powder','g','Condiment'),(29,'Brown Sugar','g','Condiment'),(30,'Ginger','g','Vegetable'),(31,'Turmeric','g','Condiment'),(32,'Garam Masala','g','Condiment'),(33,'Tomato Puree','g','Condiment'),(34,'Heavy Cream','ml','Dairy'),(35,'Cilantro','g','Herb'),(36,'Bell Pepper','unit','Vegetable'),(37,'Broccoli','unit','Vegetable'),(38,'Mushrooms','unit','Vegetable'),(39,'Soy Sauce','ml','Condiment'),(40,'Rice','g','Grain'),(41,'Maple Syrup','ml','Condiment'),(42,'Bread','g','Grain'),(43,'Tomato Soup','ml','Liquid'),(44,'Baking Soda','g','Condiment'),(45,'Sour Cream','ml','Dairy'),(46,'Salsa','ml','Condiment'),(47,'Lime','unit','Fruit'),(48,'Lemon Zest','g','Fruit'),(49,'Icing Sugar','g','Condiment'),(50,'Croutons','g','Grain'),(51,'Caesar Dressing','ml','Condiment'),(52,'Bacon','g','Meat'),(53,'Coconut Milk','ml','Dairy'),(54,'Fish Sauce','ml','Condiment'),(55,'Bamboo Shoots','g','Vegetable'),(56,'Cinnamon','g','Spice'),(57,'Nutmeg','g','Spice'),(58,'Pine Nuts','g','Nut'),(59,'Spinach','g','Vegetable'),(60,'Oats','g','Grain'),(61,'Kalamata Olives','unit','Vegetable'),(62,'Red Onion','unit','Vegetable'),(63,'Feta Cheese','g','Dairy'),(64,'Oregano','g','Herb'),(65,'Parsley','g','Herb'),(66,'Garlic Powder','g','Condiment'),(67,'Olive Oil','ml','Condiment'),(68,'Garlic','clove','Vegetable'),(69,'Pasta','g','Grain'),(70,'Salt','g','Condiment'),(71,'Pepper','g','Condiment'),(72,'Beef','kg','Meat'),(73,'Taco Shells','unit','Grain'),(74,'Avocado','unit','Fruit'),(75,'Flour','g','Grain'),(76,'Eggs','unit','Dairy'),(77,'Basil','g','Herb'),(78,'Butter','g','Dairy'),(79,'Milk','ml','Dairy'),(80,'Onion','unit','Vegetable'),(81,'Soy Sauce','ml','Condiment'),(82,'Cream Cheese','g','Dairy'),(83,'Breadcrumbs','g','Grain'),(84,'Rice Paper','sheet','Grain'),(85,'Peanut Sauce','ml','Condiment'),(86,'Potatoes','kg','Vegetable'),(87,'Teriyaki Sauce','ml','Condiment'),(88,'Ricotta Cheese','g','Dairy'),(89,'Puff Pastry','sheet','Grain'),(90,'Eggplant','unit','Vegetable'),(91,'Mozzarella','g','Dairy'),(92,'Marinara Sauce','ml','Condiment'),(93,'Shrimp','g','Meat'),(94,'Tofu','g','Meat'),(95,'Tamarind Sauce','ml','Condiment'),(96,'Ladyfingers','g','Grain'),(97,'Mascarpone','g','Dairy'),(98,'Meringue','g','Dairy'),(99,'Tuna','g','Meat'),(100,'Matcha','g','Flavoring'),(101,'Hummus','g','Condiment'),(102,'Mayonnaise','g','Condiment'),(103,'Asparagus','unit','Vegetable'),(104,'Lemongrass','g','Herb'),(105,'Sausages','kg','Meat'),(106,'Ketchup','ml','Condiment'),(107,'Balsamic Vinegar','ml','Condiment'),(108,'Salmon','kg','Meat'),(109,'Lamb','kg','Meat'),(110,'Watermelon','unit','Fruit'),(111,'Tomatoes','grams',NULL),(112,'Spaghetti','g',NULL),(116,'Parmesan','g','Undefined'),(117,'Spaghetti','g','Undefined');
/*!40000 ALTER TABLE `Ingredient` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Inventory`
--

DROP TABLE IF EXISTS `Inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Inventory` (
  `IngredientID` int(11) NOT NULL,
  `StockLevel` decimal(10,2) NOT NULL DEFAULT 0.00,
  `ReorderLevel` decimal(10,2) DEFAULT 0.00,
  `LastUpdated` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`IngredientID`),
  CONSTRAINT `fk_ingredient` FOREIGN KEY (`IngredientID`) REFERENCES `Ingredient` (`IngredientID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci `ENCRYPTION_KEY_ID`=100;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Inventory`
--

LOCK TABLES `Inventory` WRITE;
/*!40000 ALTER TABLE `Inventory` DISABLE KEYS */;
/*!40000 ALTER TABLE `Inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Needs`
--

DROP TABLE IF EXISTS `Needs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Needs` (
  `RecipeID` int(11) NOT NULL,
  `IngredientID` int(11) NOT NULL,
  `Quantity` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`RecipeID`,`IngredientID`),
  KEY `IngredientID` (`IngredientID`),
  CONSTRAINT `Needs_ibfk_1` FOREIGN KEY (`RecipeID`) REFERENCES `Recipe` (`RecipeID`),
  CONSTRAINT `Needs_ibfk_2` FOREIGN KEY (`IngredientID`) REFERENCES `Ingredient` (`IngredientID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci `ENCRYPTION_KEY_ID`=100;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Needs`
--

LOCK TABLES `Needs` WRITE;
/*!40000 ALTER TABLE `Needs` DISABLE KEYS */;
INSERT INTO `Needs` VALUES (1,1,0.50),(1,2,500.00),(1,4,1.00),(1,5,100.00),(1,17,1.00),(1,19,1.00),(1,20,2.00),(1,67,100.00),(1,70,50.00),(1,71,50.00),(1,74,1.00),(2,1,0.50),(2,21,2.00),(2,22,2.00),(2,23,16.00),(2,24,0.80),(2,25,3.00),(2,26,8.00),(2,67,100.00),(2,70,50.00),(2,71,50.00),(2,72,500.00),(2,80,1.00),(3,3,200.00),(3,6,300.00),(3,7,19.00),(3,28,200.00),(3,76,3.00),(4,2,3.00),(4,30,400.00),(4,31,400.00),(4,32,200.00),(4,33,500.00),(4,35,800.00),(4,67,100.00),(4,70,50.00),(4,71,50.00),(5,8,15.00),(5,9,15.00),(5,10,15.00),(5,11,15.00),(5,13,200.00),(5,14,100.00),(5,15,50.00),(6,8,200.00),(6,9,200.00),(6,10,200.00),(6,12,200.00),(6,13,200.00),(6,15,50.00),(6,16,400.00),(6,79,100.00),(7,36,4.00),(7,37,2.00),(7,38,15.00),(7,39,15.00),(7,40,100.00),(7,67,100.00),(7,70,50.00),(7,71,50.00),(8,7,15.00),(8,28,90.00),(8,41,10.00),(8,75,150.00),(8,76,1.00),(8,79,50.00),(9,5,70.00),(9,42,2.00),(9,43,100.00),(10,6,50.00),(10,7,15.00),(10,29,250.00),(10,44,20.00),(10,76,3.00),(11,4,0.50),(11,45,15.00),(11,46,10.00),(11,47,1.00),(11,67,100.00),(11,70,50.00),(11,71,50.00),(11,72,500.00),(12,28,25.00),(12,48,150.00),(12,49,300.00),(12,75,300.00),(12,76,2.00),(12,78,100.00),(13,4,1.00),(13,50,50.00),(13,51,80.00),(13,52,70.00),(13,67,100.00),(13,70,50.00),(13,71,50.00),(14,2,500.00),(14,47,2.00),(14,53,800.00),(14,54,25.00),(14,55,50.00),(14,67,100.00),(14,70,50.00),(14,71,50.00),(14,77,75.00),(15,41,35.00),(15,42,2.00),(15,56,30.00),(15,57,30.00),(15,76,1.00),(16,19,1.00),(16,25,330.00),(16,58,100.00),(16,59,400.00),(16,67,100.00),(16,70,50.00),(16,71,50.00),(17,2,500.00),(17,25,600.00),(17,34,400.00),(17,68,3.00),(17,69,80.00),(17,70,50.00),(17,71,50.00),(17,78,150.00),(18,10,150.00),(18,29,300.00),(18,60,300.00),(18,78,150.00),(19,17,2.00),(19,61,15.00),(19,62,0.50),(19,63,100.00),(19,64,70.00),(19,67,80.00),(19,70,50.00),(19,71,50.00),(20,25,200.00),(20,42,200.00),(20,65,90.00),(20,66,90.00),(20,67,100.00),(21,1,3.00),(21,42,5.00),(21,77,1.00),(22,38,2.00),(22,82,3.00),(22,83,5.00),(23,55,1.00),(23,85,2.00),(24,2,300.00),(24,30,1.00),(24,37,1.00),(25,2,300.00),(25,87,3.00),(26,4,2.00),(26,69,6.00),(26,88,3.00),(26,92,15.00),(27,55,3.00),(27,56,2.00),(27,72,800.00),(28,90,2.00),(28,91,3.00),(28,92,1.00),(29,69,8.00),(29,93,2.00),(29,94,1.00),(29,95,1.00),(30,15,1.00),(30,27,1.00),(30,96,6.00),(30,97,4.00),(31,48,1.00),(31,79,3.00),(31,98,1.00),(32,12,1.00),(32,15,2.00),(32,78,1.00),(33,7,3.00),(33,79,2.00),(34,11,200.00),(34,15,100.00),(34,34,100.00),(35,18,100.00),(35,40,200.00),(35,64,50.00),(35,74,1.00),(36,19,1.00),(36,22,50.00),(36,52,100.00),(36,74,1.00),(37,5,50.00),(37,19,1.00),(37,36,1.00),(37,64,20.00),(38,12,200.00),(38,13,100.00),(38,100,5.00),(39,79,200.00),(39,100,10.00),(40,10,300.00),(40,16,100.00),(41,17,10.00),(41,101,200.00),(42,5,50.00),(42,76,6.00),(43,40,100.00),(43,74,1.00),(44,8,50.00),(44,12,100.00),(44,13,50.00),(45,76,100.00),(45,78,50.00),(45,86,500.00),(46,78,50.00),(46,103,200.00),(47,40,100.00),(47,43,500.00),(47,77,20.00),(48,39,50.00),(48,59,100.00),(49,75,200.00),(49,89,1.00),(50,10,200.00),(50,89,100.00),(51,1,10.00),(51,5,100.00),(51,36,10.00),(51,40,100.00),(51,72,10.00),(51,80,2.00),(52,20,20.00),(52,76,1.00),(52,89,1.00),(52,105,10.00),(52,106,20.00),(53,18,20.00),(53,77,200.00),(53,91,90.00),(53,107,20.00),(54,2,10.00),(54,24,20.00),(54,39,20.00),(54,70,10.00),(54,71,30.00),(55,50,40.00),(55,59,30.00),(55,63,40.00),(55,70,50.00),(55,78,50.00),(56,2,60.00),(56,5,60.00),(56,24,70.00),(56,25,70.00),(56,70,80.00),(57,19,90.00),(57,67,100.00),(57,70,100.00),(57,108,90.00),(58,37,100.00),(58,39,200.00),(58,70,200.00),(58,72,100.00),(59,35,300.00),(59,70,100.00),(59,72,200.00),(59,109,200.00),(60,2,20.00),(60,39,80.00),(60,70,90.00),(60,71,100.00),(61,3,1.00),(61,7,1.00),(61,27,0.50),(61,28,1.00),(61,75,2.00),(61,76,2.00),(61,78,0.50),(61,79,0.50),(61,82,1.00),(62,3,0.75),(62,7,1.00),(62,19,2.00),(62,75,1.00),(62,76,3.00),(62,78,0.50),(63,3,0.75),(63,9,2.00),(63,34,1.00),(63,75,1.50),(63,76,2.00),(63,78,0.50),(64,3,1.00),(64,7,1.00),(64,8,1.00),(64,9,1.00),(64,11,0.50),(64,76,3.00),(64,78,0.50),(64,82,2.00),(65,3,0.50),(65,6,200.00),(65,34,1.00),(65,76,3.00),(66,2,150.00),(66,4,1.00),(66,5,50.00),(66,36,1.00),(66,51,50.00),(66,67,30.00),(66,68,2.00),(67,4,1.00),(67,9,100.00),(67,17,1.00),(67,63,50.00),(67,67,20.00),(68,7,10.00),(68,8,100.00),(68,9,100.00),(68,67,20.00),(69,2,200.00),(69,4,1.00),(69,36,1.00),(69,52,50.00),(69,63,50.00),(69,74,1.00),(70,8,100.00),(70,12,200.00),(70,15,50.00),(70,19,2.00),(70,47,2.00),(70,77,10.00),(70,110,1.00),(89,70,2.00),(89,111,200.00),(89,112,200.00),(89,116,4.00),(96,70,1.00),(96,117,100.00);
/*!40000 ALTER TABLE `Needs` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`hrocha`@`localhost`*/ /*!50003 TRIGGER UpdateRecipeStock_AfterInsert 
AFTER INSERT ON Needs 
FOR EACH ROW 
BEGIN 
UPDATE Inventory 
SET StockLevel = StockLevel - NEW.Quantity 
WHERE IngredientID = NEW.IngredientID; 

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`hrocha`@`localhost`*/ /*!50003 TRIGGER prevent_negative_recipe_stock
BEFORE UPDATE ON Needs
FOR EACH ROW
BEGIN

    IF NEW.Quantity < 0 THEN

        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Quantity cannot be negative';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`hrocha`@`localhost`*/ /*!50003 TRIGGER UpdateRecipeStock_AfterUpdate
AFTER UPDATE ON Needs 
FOR EACH ROW
BEGIN 
UPDATE Inventory 
SET StockLevel = StockLevel + OLD.Quantity - NEW.Quantity WHERE IngredientID = NEW.IngredientID; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`hrocha`@`localhost`*/ /*!50003 TRIGGER track_ingredient_quantity_change
AFTER UPDATE ON Needs
FOR EACH ROW
BEGIN
    IF OLD.Quantity <> NEW.Quantity THEN
        INSERT INTO log_ingredient_changes (
            RecipeID, 
            IngredientID, 
            IngredientName, 
            OldQuantity, 
            NewQuantity, 
            ChangeDate
        )
        SELECT 
            NEW.RecipeID, 
            NEW.IngredientID, 
            i.IngredientName, 
            OLD.Quantity, 
            NEW.Quantity, 
            NOW()
        FROM Ingredient i
        WHERE i.IngredientID = NEW.IngredientID;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`hrocha`@`localhost`*/ /*!50003 TRIGGER UpdateRecipeStock_AfterDelete 
AFTER DELETE ON Needs 
FOR EACH ROW 
BEGIN 
UPDATE Inventory 
SET StockLevel = StockLevel + OLD.Quantity WHERE IngredientID = OLD.IngredientID; 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `Notifications`
--

DROP TABLE IF EXISTS `Notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Notifications` (
  `NotificationID` int(11) NOT NULL AUTO_INCREMENT,
  `Message` text NOT NULL,
  `RecipeID` int(11) NOT NULL,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`NotificationID`),
  KEY `RecipeID` (`RecipeID`),
  CONSTRAINT `Notifications_ibfk_1` FOREIGN KEY (`RecipeID`) REFERENCES `Recipe` (`RecipeID`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci `ENCRYPTION_KEY_ID`=100;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Notifications`
--

LOCK TABLES `Notifications` WRITE;
/*!40000 ALTER TABLE `Notifications` DISABLE KEYS */;
INSERT INTO `Notifications` VALUES (1,'Recipe \"Updated Recipe Name\" has been updated.',5,'2024-11-24 05:14:03'),(2,'Recipe \"Updated Recipe Name\" has been updated.',5,'2024-11-24 05:30:45'),(3,'Recipe \"Updated Recipe Name\" has been updated.',5,'2024-11-24 05:31:53'),(4,'Recipe \"Updated Recipe Name\" has been updated.',5,'2024-11-24 05:32:25'),(5,'Recipe \"Updated Recipe Name\" has been updated.',5,'2024-11-24 05:32:31'),(6,'Recipe \"Berry Parfait\" has been updated.',5,'2024-12-03 06:31:22'),(7,'Recipe \"Beef Stir Fry with Broccoli\" has been updated.',58,'2024-12-03 06:51:40'),(8,'Recipe \"Spaghetti Carbonara\" has been updated.',89,'2024-12-04 03:57:24'),(9,'Recipe \"Spaghetti Carbonara\" has been updated.',89,'2024-12-04 04:02:11'),(10,'Recipe \"Spaghetti Carbonara\" has been updated.',89,'2024-12-04 04:05:27'),(11,'Recipe \"Spaghetti Carbonara\" has been updated.',89,'2024-12-04 04:05:35'),(12,'Recipe \"Grilled Cheese Sandwich\" has been updated.',9,'2024-12-04 07:38:07'),(13,'Recipe \"Grilled Cheese Sandwich\" has been updated.',9,'2024-12-04 07:39:54'),(14,'Recipe \"Grilled Cheese Sandwich\" has been updated.',9,'2024-12-04 07:41:13'),(15,'Recipe \"Grilled Cheese Sandwich\" has been updated.',9,'2024-12-04 07:41:23'),(16,'Recipe \"Grilled Cheese Sandwich\" has been updated.',9,'2024-12-04 07:41:32'),(17,'Recipe \"Grilled Cheese Sandwich\" has been updated.',9,'2024-12-04 07:41:41'),(18,'Recipe \"Grilled Cheese Sandwich\" has been updated.',9,'2024-12-04 08:10:52'),(19,'Recipe \"Grilled Cheese Sandwich\" has been updated.',9,'2024-12-04 08:20:43'),(20,'Recipe \"Grilled Cheese Sandwich\" has been updated.',9,'2024-12-04 08:48:01'),(21,'Recipe \"Spaghetti Carbonara\" has been updated.',89,'2024-12-04 15:48:40'),(22,'Recipe \"Spaghetti Carbonara\" has been updated.',89,'2024-12-04 15:51:46'),(23,'Recipe \"Grilled Cheese Sandwich\" has been updated.',9,'2024-12-04 16:31:47'),(24,'Recipe \"Spaghetti Aglio e Olio\" has been updated.',96,'2024-12-04 21:18:45'),(25,'Recipe \"Spaghetti Aglio e Olio\" has been updated.',96,'2024-12-04 21:19:24'),(26,'Recipe \"Spaghetti Aglio e Olio\" has been updated.',96,'2024-12-04 21:20:41'),(27,'Recipe \"Buffalo Wings\" has been updated.',54,'2024-12-05 21:08:53'),(28,'Recipe \"Chicken Salad\" has been updated.',1,'2024-12-05 21:44:26'),(29,'Recipe \"Hogs In A Blanket\" has been updated.',52,'2024-12-05 21:47:16'),(30,'Recipe \"Hogs In A Blanket\" has been updated.',52,'2024-12-05 21:47:36'),(31,'Recipe \"Butter Chicken\" has been updated.',4,'2024-12-05 21:48:47'),(32,'Recipe \"Butter Chicken\" has been updated.',4,'2024-12-05 21:48:56'),(33,'Recipe \"Stuffed Bell Peppers\" has been updated.',51,'2024-12-05 21:49:35'),(36,'Recipe \"Apple Crumble\" has been updated.',18,'2024-12-05 21:59:27'),(37,'Recipe \"Butter Chicken\" has been updated.',4,'2024-12-05 22:00:04'),(38,'Recipe \"Berry Parfait\" has been updated.',5,'2024-12-06 20:48:01'),(39,'Recipe \"Quinoa Salad\" has been updated.',35,'2024-12-06 20:49:00');
/*!40000 ALTER TABLE `Notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `RecentRecipes`
--

DROP TABLE IF EXISTS `RecentRecipes`;
/*!50001 DROP VIEW IF EXISTS `RecentRecipes`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `RecentRecipes` AS SELECT
 1 AS `RecipeID`,
  1 AS `RecipeName`,
  1 AS `CreatedDate` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Recipe`
--

DROP TABLE IF EXISTS `Recipe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Recipe` (
  `RecipeID` int(11) NOT NULL AUTO_INCREMENT,
  `RecipeName` varchar(100) DEFAULT NULL,
  `Description` text DEFAULT NULL,
  `CookTime` int(11) DEFAULT NULL,
  `Servings` int(11) DEFAULT NULL,
  `Difficulty` varchar(50) DEFAULT NULL,
  `UserID` int(11) DEFAULT NULL,
  `CategoryID` int(11) NOT NULL,
  `CreatedDate` datetime DEFAULT current_timestamp(),
  `AverageRating` float DEFAULT NULL,
  PRIMARY KEY (`RecipeID`),
  KEY `UserID` (`UserID`),
  KEY `CategoryID` (`CategoryID`),
  CONSTRAINT `Recipe_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `User` (`UserID`),
  CONSTRAINT `Recipe_ibfk_2` FOREIGN KEY (`CategoryID`) REFERENCES `Category` (`CategoryID`)
) ENGINE=InnoDB AUTO_INCREMENT=99 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci `ENCRYPTION_KEY_ID`=100;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Recipe`
--

LOCK TABLES `Recipe` WRITE;
/*!40000 ALTER TABLE `Recipe` DISABLE KEYS */;
INSERT INTO `Recipe` VALUES (1,'Chicken Salad','A fresh salad with chicken, lettuce, and dressing.',15,2,'Easy',1,4,'2024-11-25 08:48:22',4.75),(2,'Spaghetti Bolognese','Spaghetti with a rich meat sauce.',30,4,'Medium',2,2,'2024-11-25 08:48:22',NULL),(3,'Chocolate Cake','A delicious chocolate cake for dessert.',45,8,'Hard',3,3,'2024-11-25 08:48:22',NULL),(4,'Butter Chicken','Creamy Indian butter chicken served with rice or naan.',40,4,'Medium',4,12,'2024-11-25 08:48:22',4.125),(5,'Berry Parfait','Layers of fresh berries, yogurt, and granola for a healthy dessert.',10,2,'Easy',5,14,'2024-11-25 08:48:22',4),(6,'Fruit Smoothie','A refreshing smoothie made with mixed fruits and yogurt.',10,2,'Easy',16,5,'2024-11-25 08:48:22',NULL),(7,'Vegetable Stir Fry','A quick stir fry with seasonal vegetables and tofu.',20,3,'Medium',17,14,'2024-11-25 08:48:22',NULL),(8,'Pancakes','Fluffy pancakes served with maple syrup.',25,4,'Easy',18,7,'2024-11-25 08:48:22',NULL),(9,'Grilled Cheese Sandwich','A classic grilled cheese sandwich with a crispy crust.',5,1,'Easy',19,1,'2024-11-25 08:48:22',NULL),(10,'Chocolate Chip Cookies','Delicious cookies loaded with chocolate chips.',30,12,'Medium',20,3,'2024-11-25 08:48:22',NULL),(11,'Beef Tacos','Savory beef tacos topped with fresh cilantro and onions.',20,4,'Easy',6,16,'2024-11-25 08:48:22',NULL),(12,'Lemon Drizzle Cake','Moist lemon cake with a tangy glaze.',50,8,'Hard',7,3,'2024-11-25 08:48:22',NULL),(13,'Caesar Salad','Classic Caesar salad with romaine, croutons, and Caesar dressing.',15,2,'Easy',4,4,'2024-11-25 08:48:22',NULL),(14,'Thai Green Curry','Spicy Thai curry with chicken and coconut milk.',35,4,'Medium',8,12,'2024-11-25 08:48:22',NULL),(15,'French Toast','Golden French toast with a hint of cinnamon.',15,2,'Easy',9,8,'2024-11-25 08:48:22',NULL),(16,'Pesto Pasta','Pasta tossed in homemade basil pesto sauce.',20,2,'Easy',11,17,'2024-11-25 08:48:22',NULL),(17,'Chicken Alfredo','Creamy pasta with grilled chicken and parmesan cheese.',30,4,'Medium',12,17,'2024-11-25 08:48:22',NULL),(18,'Apple Crumble','Warm apple crumble topped with oat and sugar mixture.',40,6,'Medium',13,3,'2024-11-25 08:48:22',3.5),(19,'Greek Salad','A refreshing salad with cucumber, tomato, feta, and olives.',15,2,'Easy',14,4,'2024-11-25 08:48:22',NULL),(20,'Garlic Bread','Toasted bread with garlic and butter spread.',10,4,'Easy',15,9,'2024-11-25 08:48:22',NULL),(21,'Bruschetta','Grilled bread topped with tomatoes, garlic, and basil',10,4,'Easy',3,1,'2024-12-01 15:30:11',NULL),(22,'Stuffed Mushrooms','Mushrooms filled with cream cheese and breadcrumbs',25,6,'Medium',6,1,'2024-12-01 15:30:11',NULL),(23,'Spring Rolls','Fresh veggies wrapped in rice paper served with peanut sauce',20,4,'Medium',8,1,'2024-12-01 15:30:11',NULL),(24,'Shepherd’s Pie','Ground meat and veggies topped with mashed potatoes',60,6,'Medium',4,2,'2024-12-01 15:30:11',NULL),(25,'Teriyaki Chicken','Grilled chicken glazed with teriyaki sauce',30,4,'Medium',7,2,'2024-12-01 15:30:11',NULL),(26,'Vegetarian Lasagna','Layers of pasta, ricotta, and roasted vegetables',60,8,'Medium',9,2,'2024-12-01 15:30:11',NULL),(27,'Beef Wellington','Tenderloin wrapped in puff pastry with mushroom duxelles',90,4,'Hard',10,2,'2024-12-01 15:30:11',NULL),(28,'Eggplant Parmesan','Breaded eggplant baked with marinara and mozzarella',50,4,'Medium',12,17,'2024-12-01 15:30:11',NULL),(29,'Pad Thai','Stir-fried noodles with shrimp, tofu, and tamarind sauce',25,4,'Medium',18,18,'2024-12-01 15:30:11',NULL),(30,'Tiramisu','Coffee-soaked ladyfingers layered with mascarpone',30,8,'Medium',5,3,'2024-12-01 15:30:11',NULL),(31,'Pavlova','Meringue dessert topped with cream and fresh fruits',45,6,'Hard',14,3,'2024-12-01 15:30:11',NULL),(32,'Banoffee Pie','A pie with bananas, cream, and toffee',20,8,'Easy',16,3,'2024-12-01 15:30:11',NULL),(33,'Creme Brulee','Rich custard topped with a caramelized sugar crust',50,6,'Hard',19,3,'2024-12-01 15:30:11',NULL),(34,'Raspberry Sorbet','Light and refreshing raspberry frozen dessert',10,4,'Easy',15,3,'2024-12-01 15:30:11',NULL),(35,'Quinoa Salad','Quinoa mixed with cucumbers, tomatoes, and feta',20,4,'Easy',1,4,'2024-12-01 15:30:11',2.7),(36,'Nicoise Salad','A French salad with tuna, olives, and hard-boiled eggs',25,4,'Medium',2,4,'2024-12-01 15:30:11',NULL),(37,'Caprese Salad','Fresh mozzarella, tomatoes, and basil drizzled with balsamic',10,4,'Easy',3,4,'2024-12-01 15:30:11',NULL),(38,'Mango Lassi','Yogurt-based mango smoothie',10,2,'Easy',4,5,'2024-12-01 15:30:11',NULL),(39,'Iced Matcha Latte','Green tea with milk served over ice',5,1,'Easy',6,5,'2024-12-01 15:30:11',NULL),(40,'Hot Apple Cider','Spiced apple cider served warm',15,4,'Easy',11,5,'2024-12-01 15:30:11',NULL),(41,'Hummus and Veggie Platter','Hummus served with fresh vegetables',15,4,'Easy',10,6,'2024-12-01 15:30:11',NULL),(42,'Deviled Eggs','Hard-boiled eggs with a creamy filling',20,6,'Easy',5,6,'2024-12-01 15:30:11',NULL),(43,'Avocado Toast','Toasted bread with smashed avocado and a poached egg',15,1,'Easy',19,7,'2024-12-01 15:30:11',NULL),(44,'Smoothie Bowl','Blended fruits topped with granola and seeds',10,2,'Easy',8,7,'2024-12-01 15:30:11',NULL),(45,'Garlic Mashed Potatoes','Creamy mashed potatoes with garlic',25,6,'Easy',14,9,'2024-12-01 15:30:11',NULL),(46,'Grilled Asparagus','Asparagus spears grilled and drizzled with lemon',15,4,'Easy',12,16,'2024-12-01 15:30:11',NULL),(47,'Minestrone','Italian vegetable soup with beans and pasta',40,6,'Medium',20,11,'2024-12-01 15:30:11',NULL),(48,'Tom Yum','Spicy and sour Thai soup with shrimp',30,4,'Medium',17,11,'2024-12-01 15:30:11',NULL),(49,'Croissants','Buttery and flaky French pastries',180,8,'Hard',13,13,'2024-12-01 15:30:11',NULL),(50,'Apple Turnovers','Puff pastry filled with spiced apples',40,6,'Medium',15,19,'2024-12-01 15:30:11',NULL),(51,'Stuffed Bell Peppers','These colorful bell peppers are stuffed with a savory mixture of rice, ground beef, tomatoes, and spices, then baked to perfection.',45,4,'Medium',1,1,'2024-12-01 18:50:28',3.6),(52,'Hogs In A Blanket','Mini sausages wrapped in flaky pastry and baked until golden. A classic',20,6,'Easy',2,1,'2024-12-01 18:50:28',4),(53,'Caprese Skewers','These fresh and vibrant skewers are made with mozzarella balls, cherry tomatoes, and basil, drizzled with balsamic glaze.',10,4,'Easy',3,1,'2024-12-01 18:50:28',NULL),(54,'Buffalo Wings','Crispy, spicy, and tangy buffalo wings served with a creamy ranch dipping sauce.',40,4,'Easy',4,1,'2024-12-01 18:50:28',NULL),(55,'Spinach and Feta Puffs','Flaky pastry filled with a flavorful mixture of spinach and feta cheese, baked to a golden crisp.',25,6,'Medium',5,1,'2024-12-01 18:50:28',NULL),(56,'Chicken Parmesan','Breaded chicken cutlets topped with marinara sauce and melted cheese, served over pasta for a classic Italian dish.',45,4,'Medium',6,2,'2024-12-01 18:50:28',NULL),(57,'Grilled Salmon with Lemon','A simple yet flavorful grilled salmon fillet with a tangy lemon sauce, perfect for a light and healthy meal.',20,2,'Easy',7,2,'2024-12-01 18:50:28',NULL),(58,'Beef Stir Fry with Broccoli','Tender strips of beef stir-fried with crisp broccoli and a savory soy-based sauce, served with rice.',30,4,'Medium',8,2,'2024-12-01 18:50:28',3.9),(59,'Lamb Chops with Mint Sauce','Juicy lamb chops grilled to perfection and served with a refreshing mint sauce for a savory and aromatic dish.',40,4,'Medium',9,2,'2024-12-01 18:50:28',NULL),(60,'Chicken Piccata','Lightly breaded chicken breasts sautéed in a tangy lemon and caper sauce, served with a side of pasta or vegetables.',30,4,'Medium',10,2,'2024-12-01 18:50:28',NULL),(61,'Red Velvet Cake','A rich, moist cake with a slight cocoa flavor and a beautiful red color, topped with cream cheese frosting.',60,8,'Medium',11,3,'2024-12-01 18:50:28',NULL),(62,'Lemon Meringue Pie','A tangy lemon filling topped with a fluffy meringue, baked in a golden, flaky crust.',45,6,'Medium',12,3,'2024-12-01 18:50:28',NULL),(63,'Strawberry Shortcake','Light and fluffy sponge cake layered with fresh strawberries and whipped cream.',40,6,'Easy',13,3,'2024-12-01 18:50:28',NULL),(64,'Cheesecake with Berry Sauce','Creamy cheesecake with a rich, smooth texture, topped with a sweet and tangy berry sauce.',75,8,'Medium',14,3,'2024-12-01 18:50:28',NULL),(65,'Chocolate Mousse','A decadent chocolate mousse made with rich dark chocolate and whipped cream for a light, airy texture.',30,4,'Easy',15,3,'2024-12-01 18:50:28',NULL),(66,'Caesar Salad with Grilled Chicken','A classic Caesar salad topped with tender grilled chicken, crispy croutons, and a creamy Caesar dressing.',15,4,'Easy',16,4,'2024-12-01 18:50:28',NULL),(67,'Cucumber and Feta Salad','A refreshing salad with crisp cucumber, tangy feta cheese, and a simple vinaigrette dressing.',10,4,'Easy',17,4,'2024-12-01 18:50:28',NULL),(68,'Grilled Peach Salad','Grilled peaches paired with mixed greens, goat cheese, and a light balsamic dressing for a sweet and savory combination.',20,4,'Medium',18,4,'2024-12-01 18:50:28',NULL),(69,'Cobb Salad','A hearty salad with grilled chicken, bacon, avocado, hard-boiled eggs, and blue cheese, served with a tangy dressing.',25,4,'Medium',19,4,'2024-12-01 18:50:28',NULL),(70,'Watermelon and Mint Salad','A refreshing summer salad featuring juicy watermelon, fresh mint, and a squeeze of lime for a light, zesty flavor.',10,4,'Easy',20,4,'2024-12-01 18:50:28',NULL),(89,'Spaghetti Carbonara','Simple pasta dish.',45,5,'Easy',NULL,17,'2024-12-03 17:43:40',NULL),(96,'Spaghetti Aglio e Olio','A classic Italian pasta dish.',45,5,'Medium',23,17,'2024-12-04 13:18:12',NULL),(98,'Spaghetti Aglio e Olio','A classic Italian pasta dish.',45,3,'Medium',23,17,'2024-12-05 13:45:52',NULL);
/*!40000 ALTER TABLE `Recipe` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`hrocha`@`localhost`*/ /*!50003 TRIGGER NotifyRecipeUpdate
AFTER UPDATE ON Recipe
FOR EACH ROW
BEGIN
    INSERT INTO Notifications (Message, RecipeID)
    VALUES (CONCAT('Recipe "', NEW.RecipeName, '" has been updated.'), NEW.RecipeID);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`hrocha`@`localhost`*/ /*!50003 TRIGGER LogRecipeDeletion
BEFORE DELETE ON Recipe
FOR EACH ROW
BEGIN
    INSERT INTO DeletedRecipesLog (RecipeID, DeletedDate)
    VALUES (OLD.RecipeID, NOW());
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary table structure for view `RecipesWithIngredientCount`
--

DROP TABLE IF EXISTS `RecipesWithIngredientCount`;
/*!50001 DROP VIEW IF EXISTS `RecipesWithIngredientCount`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `RecipesWithIngredientCount` AS SELECT
 1 AS `RecipeID`,
  1 AS `RecipeName`,
  1 AS `IngredientCount` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Review`
--

DROP TABLE IF EXISTS `Review`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Review` (
  `ReviewID` int(11) NOT NULL AUTO_INCREMENT,
  `RecipeID` int(11) DEFAULT NULL,
  `UserID` int(11) DEFAULT NULL,
  `ReviewDate` date DEFAULT NULL,
  `Rating` decimal(2,1) DEFAULT NULL,
  PRIMARY KEY (`ReviewID`),
  KEY `UserID` (`UserID`),
  CONSTRAINT `Review_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `User` (`UserID`),
  CONSTRAINT `check_rating` CHECK (`Rating` >= 0 and `Rating` <= 5)
) ENGINE=InnoDB AUTO_INCREMENT=86 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci `ENCRYPTION_KEY_ID`=100;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Review`
--

LOCK TABLES `Review` WRITE;
/*!40000 ALTER TABLE `Review` DISABLE KEYS */;
INSERT INTO `Review` VALUES (1,1,1,'2024-10-15',4.5),(2,2,2,'2024-10-16',5.0),(3,3,3,'2024-10-17',3.5),(4,4,4,'2024-10-17',4.5),(5,5,5,'2024-10-17',3.5),(6,6,16,'2024-10-18',4.0),(7,7,17,'2024-10-19',4.8),(8,8,18,'2024-10-20',5.0),(9,9,19,'2024-10-21',4.2),(10,10,20,'2024-10-22',4.7),(11,11,6,'2024-10-23',4.3),(12,12,7,'2024-10-24',3.9),(13,13,4,'2024-10-25',5.0),(14,14,8,'2024-10-26',4.1),(15,15,9,'2024-10-27',4.6),(16,16,11,'2024-10-28',3.8),(17,17,12,'2024-10-29',4.5),(18,18,13,'2024-10-30',4.0),(19,19,14,'2024-10-31',4.9),(20,20,15,'2024-11-01',4.3),(21,21,2,'2024-11-02',4.5),(22,22,3,'2024-11-03',4.8),(23,23,5,'2024-11-04',4.2),(24,24,6,'2024-11-05',3.9),(25,25,7,'2024-11-06',5.0),(26,26,8,'2024-11-07',4.7),(27,27,9,'2024-11-08',3.5),(28,28,10,'2024-11-09',4.0),(29,29,11,'2024-11-10',4.6),(30,30,12,'2024-11-11',4.1),(31,31,13,'2024-11-12',4.3),(32,32,14,'2024-11-13',3.8),(33,33,15,'2024-11-14',5.0),(34,34,16,'2024-11-15',4.9),(35,35,17,'2024-11-16',4.4),(36,36,18,'2024-11-17',4.2),(37,37,19,'2024-11-18',4.8),(38,38,20,'2024-11-19',4.6),(39,39,1,'2024-11-20',4.0),(40,40,2,'2024-11-21',4.7),(41,41,3,'2024-11-22',3.9),(42,42,4,'2024-11-23',4.5),(43,43,5,'2024-11-24',4.0),(44,44,6,'2024-11-25',3.7),(45,45,7,'2024-11-26',4.3),(46,46,8,'2024-11-27',4.9),(47,47,9,'2024-11-28',4.8),(48,48,10,'2024-11-29',4.2),(49,49,11,'2024-11-30',4.5),(50,50,12,'2024-12-01',5.0),(51,51,1,'2024-11-01',4.2),(52,52,2,'2024-11-02',5.0),(53,53,3,'2024-11-03',3.4),(54,54,4,'2024-11-04',4.5),(55,55,5,'2024-11-05',4.0),(56,56,6,'2024-11-06',4.7),(57,57,7,'2024-11-07',4.5),(58,58,8,'2024-11-08',4.3),(59,59,9,'2024-11-09',4.6),(60,60,10,'2024-11-10',4.8),(61,61,11,'2024-12-11',4.5),(62,62,12,'2024-12-12',4.8),(63,63,13,'2024-12-13',4.2),(64,64,14,'2024-12-14',4.7),(65,65,15,'2024-12-15',5.0),(66,66,16,'2024-11-12',4.0),(67,67,17,'2024-11-14',4.2),(68,68,18,'2024-11-04',4.2),(69,69,19,'2024-11-16',4.4),(70,70,20,'2024-11-11',4.8),(71,5,2,'2024-11-20',4.5),(72,58,2,'2024-11-20',3.5),(74,1,1,'2024-12-05',5.0),(75,52,NULL,'2024-12-05',4.0),(76,52,NULL,'2024-12-05',3.0),(77,4,NULL,'2024-12-05',4.0),(78,4,NULL,'2024-12-05',4.0),(79,51,NULL,'2024-12-05',3.0),(82,18,NULL,'2024-12-05',3.0),(83,4,NULL,'2024-12-05',4.0),(84,5,NULL,'2024-12-06',4.0),(85,35,NULL,'2024-12-06',1.0);
/*!40000 ALTER TABLE `Review` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`hrocha`@`localhost`*/ /*!50003 TRIGGER EnforcePositiveRating
BEFORE INSERT ON Review
FOR EACH ROW
BEGIN
    IF NEW.Rating < 1 THEN
        SET NEW.Rating = 1;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`hrocha`@`localhost`*/ /*!50003 TRIGGER UpdateAverageRating
AFTER INSERT ON Review
FOR EACH ROW
BEGIN
    UPDATE Recipe
    SET AverageRating = (
        SELECT AVG(Rating) 
        FROM Review 
        WHERE RecipeID = NEW.RecipeID
    )
    WHERE RecipeID = NEW.RecipeID;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `Review_Comment`
--

DROP TABLE IF EXISTS `Review_Comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Review_Comment` (
  `ReviewID` int(11) NOT NULL AUTO_INCREMENT,
  `Comment` varchar(255) NOT NULL,
  PRIMARY KEY (`ReviewID`),
  CONSTRAINT `Review_Comment_ibfk_1` FOREIGN KEY (`ReviewID`) REFERENCES `Review` (`ReviewID`)
) ENGINE=InnoDB AUTO_INCREMENT=86 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci `ENCRYPTION_KEY_ID`=100;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Review_Comment`
--

LOCK TABLES `Review_Comment` WRITE;
/*!40000 ALTER TABLE `Review_Comment` DISABLE KEYS */;
INSERT INTO `Review_Comment` VALUES (1,'Great salad! Very refreshing.'),(2,'Absolutely loved this recipe!'),(3,'The cake was good but a bit too sweet.'),(4,'Buttery and Tasty! Would cook again if it was not so hard'),(5,'Could be better if you added something bitter to constrast the sweetness'),(6,'This was a game changer! Super fresh.'),(7,'A delightful dish; my family loved it!'),(8,'The pancake was indulgent!'),(9,'Perfect for a summer meal; highly recommend!'),(10,'An instant favorite; will definitely make again!'),(11,'The tacos were a hit, though I did overcook the beef.'),(12,'The Lemon was a bit too strong for us.'),(13,'Good ole Caesar has my back each time!'),(14,'A beautifully spiced curry, will make this again.'),(15,'Deliciously light and healthy! Perfect for brunch.'),(16,'The pesto was incredibly flavorful, and the pasta was perfectly cooked.'),(17,'Chicken Alfredo is a creamy delight! The grilled chicken was tender and juicy.'),(18,'The apple crumble was a great dessert! The texture of the crumble was perfect.'),(19,'Greek Salad was very refreshing! The feta added a nice touch of saltiness.'),(20,'Olive Garden prepare to be challenged !'),(21,'Absolutely delicious! Perfectly balanced flavors.'),(22,'Great recipe, easy to follow, and tastes amazing!'),(23,'A bit salty for my taste but still good overall.'),(24,'Could use a bit more seasoning, but very wholesome.'),(25,'Best version of this dish I have tried! Highly recommended.'),(26,'Amazing recipe! Everyone loved it.'),(27,'A bit too bland, needs more spices.'),(28,'Good, but the instructions were a bit unclear.'),(29,'Fantastic recipe, came out perfectly!'),(30,'Enjoyed it but took longer than expected.'),(31,'Great for a quick meal, very tasty!'),(32,'Slightly overcomplicated but worth the effort.'),(33,'Absolutely perfect, a keeper!'),(34,'Delicious and easy to prepare!'),(35,'Tasted great but was a bit dry.'),(36,'A hit with the whole family!'),(37,'Fantastic recipe, will definitely make it again.'),(38,'Nice flavors but a bit too rich for me.'),(39,'Simple and delicious, great for weeknights!'),(40,'Loved it, perfect seasoning and texture!'),(41,'Good but could use more variety in ingredients.'),(42,'Very satisfying, reminds me of home cooking!'),(43,'Not bad, but needs better instructions.'),(44,'A solid recipe but not very unique.'),(45,'Perfect balance of flavors, a favorite!'),(46,'Elegant and tasty, just like a restaurant dish.'),(47,'Rich and flavorful, will make again.'),(48,'Good but could use a bit more spice.'),(49,'Very enjoyable and simple to prepare.'),(50,'Perfect! Everyone asked for seconds.'),(51,'A crowd-pleasing appetizer with a perfect balance of flavors. The stuffed peppers are flavorful, tender, and cheesy, making them a great option for a quick and delicious starter.'),(52,'These mini sausages are a hit at parties!'),(53,'The combination of juicy tomatoes, creamy mozzarella, and fragrant basil is fantastic. The balsamic glaze was not my favorite'),(54,'These buffalo wings were crispy and spicy, and the ranch dipping sauce was a great complement. Perfect for a game day snack.'),(55,'Flaky, flavorful, and cheesy – these spinach and feta puffs were a hit! The perfect appetizer for a cozy evening.'),(56,'Delicious and comforting! The chicken was perfectly crispy and the sauce was amazing. A family favorite.'),(57,'The grilled salmon was light and refreshing. The lemon sauce added a nice zesty touch. Great for a healthy meal.'),(58,'A quick and tasty stir fry. The beef was tender and the broccoli added a nice crunch. Would make again!'),(59,'The lamb chops were perfectly grilled, and the mint sauce was a refreshing addition. A sophisticated dish for special occasions.'),(60,'This was a fantastic dish! The chicken was tender and the lemon-caper sauce was flavorful. Highly recommend!'),(61,'The cake was rich and delicious, but the color was a bit too bright for my liking. The frosting was perfect though!'),(62,'The pie had the perfect balance of tangy lemon and sweet meringue. A family favorite!'),(63,'A classic dessert. The cake was a bit dry, but the whipped cream and fresh strawberries made up for it.'),(64,'The cheesecake was creamy and smooth. The berry sauce was a delightful touch, but I wish it was a bit sweeter.'),(65,'Absolutely divine! The mousse was so light and chocolaty. Perfect dessert for chocolate lovers.'),(66,'The grilled chicken adds a nice touch to the classic Caesar salad, making it a fulfilling and tasty dish. Highly recommended for a light meal.'),(67,'This cucumber and feta salad is super refreshing and light. The perfect side dish for any meal, especially in summer.'),(68,'The grilled peaches give this salad a sweet and savory flavor combo that is simply delicious. A unique twist on a classic salad.'),(69,'The Cobb salad was amazing! The combination of flavors with the chicken, avocado, and bacon was perfect. A hearty meal in itself.'),(70,'A refreshing salad with the perfect balance of sweetness and minty freshness. The watermelon really shines, making it a great summer dish.'),(74,'Great recipe!'),(75,'dbsjk'),(76,'Good dish'),(77,'Chicken taste good.'),(78,'The chicken taste good.'),(79,'good'),(82,'Good'),(83,'Chicken'),(84,'It is good.'),(85,'Did not like it.');
/*!40000 ALTER TABLE `Review_Comment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Step`
--

DROP TABLE IF EXISTS `Step`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Step` (
  `StepID` int(11) NOT NULL AUTO_INCREMENT,
  `StepNumber` int(11) NOT NULL,
  `Instruction` text NOT NULL,
  `RecipeID` int(11) DEFAULT NULL,
  PRIMARY KEY (`StepID`),
  KEY `RecipeID` (`RecipeID`),
  CONSTRAINT `Step_ibfk_1` FOREIGN KEY (`RecipeID`) REFERENCES `Recipe` (`RecipeID`)
) ENGINE=InnoDB AUTO_INCREMENT=242 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci `ENCRYPTION_KEY_ID`=100;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Step`
--

LOCK TABLES `Step` WRITE;
/*!40000 ALTER TABLE `Step` DISABLE KEYS */;
INSERT INTO `Step` VALUES (1,1,'Chop the lettuce and tomatoes.',1),(2,2,'Grill the chicken breast.',1),(3,3,'Mix all ingredients and serve.',1),(4,1,'Boil the spaghetti.',2),(5,2,'Cook the meat sauce in a pan.',2),(6,3,'Combine spaghetti with sauce and serve.',2),(7,1,'Preheat the oven to 180 degrees Celsius.',3),(8,2,'Mix all cake ingredients in a bowl.',3),(9,3,'Bake in the oven for 30 minutes.',3),(10,1,'Cook chicken pieces in a pan until browned.',4),(11,2,'Prepare the creamy butter sauce by combining butter, cream, and spices.',4),(12,3,'Add the cooked chicken to the sauce and simmer.',4),(13,4,'Serve the butter chicken with rice or naan.',4),(14,1,'Layer fresh berries in a glass.',5),(15,2,'Add a layer of yogurt.',5),(16,3,'Top with granola.',5),(17,4,'Repeat the layers as desired and serve chilled.',5),(18,1,'Prepare the dressing and chop mixed fruits for the Fruit Smoothie.',6),(19,2,'Blend the fruits until smooth.',6),(20,1,'Cook the rice and heat olive oil in a pan.',7),(21,2,'Add the vegetables and stir-fry for 5 minutes.',7),(22,1,'Mix flour, sugar, and eggs for the Pancakes.',8),(23,2,'Cook until golden brown on both sides.',8),(24,1,'Butter the bread, place cheese, and grill.',9),(25,1,'Mix butter, sugars, and chocolate chips for Chocolate Chip Cookies.',10),(26,1,'Cook beef and prepare taco fillings.',11),(27,2,'Fill taco shells with beef, lettuce, and cheese.',11),(28,1,'Preheat oven and prepare cake mixture.',12),(29,2,'Bake the cake and prepare glaze.',12),(30,1,'Grill bacon, Chop the romaine lettuce and prepare croutons',13),(31,2,'Assemble salad with lettuce, croutons, and dressing.',13),(32,1,'Cook chicken and prepare curry base.',14),(33,2,'Simmer curry and serve with rice.',14),(34,1,'Prepare bread and egg mixture.',15),(35,2,'Cook French toast and serve with syrup.',15),(36,1,'Cook pasta in salted boiling water until al dente.',16),(37,2,'Blend basil, garlic, pine nuts, parmesan, and olive oil to make pesto sauce.',16),(38,3,'Toss the pasta in the pesto sauce and serve.',16),(39,1,'Cook pasta according to package instructions.',17),(40,2,'Grill chicken breast and slice into strips.',17),(41,3,'Prepare the Alfredo sauce by melting butter, adding cream, and stirring in parmesan cheese.',17),(42,4,'Combine pasta, grilled chicken, and Alfredo sauce. Serve immediately.',17),(43,1,'Peel and slice apples, then place them in a baking dish.',18),(44,2,'Mix oats, flour, butter, sugar, and cinnamon to create the crumble topping.',18),(45,3,'Spread the crumble topping over the apples and bake for 40 minutes.',18),(46,1,'Chop cucumber, tomatoes, and olives.',19),(47,2,'Combine chopped vegetables with feta cheese in a bowl.',19),(48,3,'Drizzle olive oil and lemon juice over the salad and toss.',19),(49,1,'Preheat oven to 375°F (190°C).',20),(50,2,'Spread garlic butter mixture on slices of bread.',20),(51,3,'Toast the bread in the oven for 10 minutes until golden and crispy.',20),(52,1,'Preheat oven to 400°F.',21),(53,2,'Brush sliced bread with olive oil and bake until toasted.',21),(54,3,'Mix tomatoes, garlic, basil, and olive oil, then top the bread.',21),(55,1,'Preheat oven to 375°F.',22),(56,2,'Remove stems from mushrooms and set aside.',22),(57,3,'Mix cream cheese, breadcrumbs, and seasoning.',22),(58,4,'Fill mushrooms with the mixture and bake for 20 minutes.',22),(59,1,'Prepare vegetables by slicing them thinly.',23),(60,2,'Dip rice paper in water to soften.',23),(61,3,'Place veggies in the center of rice paper and roll tightly.',23),(62,4,'Serve with peanut dipping sauce.',23),(63,1,'Preheat oven to 400°F.',24),(64,2,'Cook ground meat and vegetables in a skillet.',24),(65,3,'Spread mashed potatoes over meat mixture in a baking dish.',24),(66,4,'Bake for 30 minutes until golden brown.',24),(67,1,'Marinate chicken in teriyaki sauce for 15 minutes.',25),(68,2,'Grill chicken until fully cooked.',25),(69,3,'Brush with additional teriyaki sauce and serve.',25),(70,1,'Preheat oven to 375°F.',26),(71,2,'Layer lasagna noodles, ricotta, and vegetables in a baking dish.',26),(72,3,'Top with marinara sauce and mozzarella.',26),(73,4,'Bake for 45 minutes.',26),(74,1,'Sear beef tenderloin on all sides.',27),(75,2,'Spread mushroom duxelles over the tenderloin.',27),(76,3,'Wrap beef in puff pastry and chill.',27),(77,4,'Bake at 425°F for 40 minutes.',27),(78,1,'Slice eggplant and season with salt.',28),(79,2,'Coat eggplant slices with breadcrumbs.',28),(80,3,'Fry slices until golden and layer with marinara and mozzarella.',28),(81,4,'Bake at 375°F for 25 minutes.',28),(82,1,'Cook rice noodles according to package instructions.',29),(83,2,'Stir-fry shrimp, tofu, and vegetables.',29),(84,3,'Mix noodles with tamarind sauce and toppings.',29),(85,4,'Serve with lime wedges.',29),(86,1,'Dip ladyfingers in coffee.',30),(87,2,'Layer mascarpone mixture and ladyfingers in a dish.',30),(88,3,'Dust with cocoa powder and chill.',30),(89,1,'Preheat oven to 250°F.',31),(90,2,'Whisk egg whites with sugar to form stiff peaks.',31),(91,3,'Bake meringue for 1 hour.',31),(92,4,'Top with whipped cream and fruit.',31),(93,1,'Prepare crust and press into a pie dish.',32),(94,2,'Layer bananas and toffee.',32),(95,3,'Top with whipped cream and serve.',32),(96,1,'Preheat oven to 325°F.',33),(97,2,'Mix cream, sugar, and vanilla in a saucepan.',33),(98,3,'Pour mixture into ramekins and bake in a water bath.',33),(99,4,'Caramelize sugar on top with a torch.',33),(100,1,'Blend raspberries with sugar and lemon juice.',34),(101,2,'Freeze mixture until firm.',34),(102,3,'Serve chilled.',34),(103,1,'Cook quinoa and let cool.',35),(104,2,'Mix with cucumbers, tomatoes, and feta.',35),(105,3,'Toss with dressing and serve.',35),(106,1,'Prepare vegetables and tuna.',36),(107,2,'Arrange ingredients on a plate.',36),(108,3,'Drizzle with vinaigrette and serve.',36),(109,1,'Slice tomatoes and mozzarella.',37),(110,2,'Layer with basil and drizzle with balsamic.',37),(111,3,'Serve chilled.',37),(112,1,'Blend mango, yogurt, and sugar.',38),(113,2,'Serve chilled.',38),(114,1,'Whisk matcha powder with hot water.',39),(115,2,'Pour over ice and milk.',39),(116,3,'Serve immediately.',39),(117,1,'Heat apple cider with cinnamon and cloves in a saucepan.',40),(118,2,'Simmer for 10 minutes.',40),(119,3,'Strain and serve warm.',40),(120,1,'Prepare vegetables by washing and cutting into sticks.',41),(121,2,'Arrange hummus in a bowl and place veggies around it.',41),(122,3,'Serve as a platter.',41),(123,1,'Boil eggs, then peel and cut in half.',42),(124,2,'Remove yolks and mash with mayonnaise and mustard.',42),(125,3,'Fill egg whites with the yolk mixture.',42),(126,4,'Garnish with paprika.',42),(127,1,'Toast slices of bread.',43),(128,2,'Mash avocado with lemon juice and spread on toast.',43),(129,3,'Top with a poached egg.',43),(130,1,'Blend frozen fruits with a splash of milk.',44),(131,2,'Pour mixture into a bowl.',44),(132,3,'Top with granola, seeds, and fresh fruit.',44),(133,1,'Boil potatoes until soft.',45),(134,2,'Mash potatoes with butter, garlic, and cream.',45),(135,3,'Season with salt and serve warm.',45),(136,1,'Trim asparagus and toss with olive oil.',46),(137,2,'Grill for 5–7 minutes until tender.',46),(138,3,'Drizzle with lemon juice and serve.',46),(139,1,'Saute onions, carrots, and celery in a pot.',47),(140,2,'Add broth, beans, pasta, and seasonings.',47),(141,3,'Simmer until pasta is cooked.',47),(142,4,'Serve warm with grated Parmesan.',47),(143,1,'Heat broth with lemongrass, lime leaves, and chili paste.',48),(144,2,'Add shrimp, mushrooms, and fish sauce.',48),(145,3,'Simmer until shrimp is cooked.',48),(146,4,'Serve hot with lime wedges.',48),(147,1,'Prepare dough and chill overnight.',49),(148,2,'Roll out dough and fold with butter layers.',49),(149,3,'Cut and shape into croissants.',49),(150,4,'Proof for 2 hours and bake at 375°F.',49),(151,1,'Prepare puff pastry squares.',50),(152,2,'Fill with spiced apple mixture and fold into triangles.',50),(153,3,'Seal edges and bake at 400°F for 20 minutes.',50),(154,1,'Preheat oven to 375°F (190°C). Cut off the tops of the peppers and remove the seeds.',51),(155,2,'In a skillet, cook the ground meat and chopped onion until browned, then stir in the cooked rice, diced tomatoes, garlic powder, chili powder, salt, and pepper.',51),(156,3,'Stuff the bell peppers with the meat and rice mixture, then place them in a baking dish.',51),(157,4,'Cover with foil and bake for 30-35 minutes. Remove the foil, sprinkle cheese on top, and bake for another 5-10 minutes until cheese is melted.',51),(158,1,'Preheat oven to 375°F (190°C). Roll out the puff pastry and cut it into 12 small rectangles.',52),(159,2,'Place a mini sausage at the edge of each rectangle and roll it up tightly.',52),(160,3,'Place the wrapped sausages on a baking sheet. Brush with beaten egg.',52),(161,4,'Bake for 15-20 minutes until golden brown, then serve with mustard or ketchup.',52),(162,1,'On small skewers or toothpicks, alternate threading cherry tomatoes, mozzarella balls, and basil leaves.',53),(163,2,'Arrange the skewers on a plate.',53),(164,3,'Drizzle with balsamic glaze.',53),(165,4,'Sprinkle with salt and pepper, then serve chilled.',53),(166,1,'Heat oil in a deep fryer or large pot to 375°F (190°C). Season chicken wings with salt, pepper, and garlic powder.',54),(167,2,'Fry the chicken wings for about 10-12 minutes or until crispy and golden brown.',54),(168,3,'In a bowl, mix buffalo sauce and melted butter.',54),(169,4,'Toss the wings in the buffalo sauce mixture and serve with dipping sauce.',54),(170,1,'Preheat oven to 375°F (190°C). Roll out the puff pastry and cut it into 6 squares.',55),(171,2,'In a bowl, mix the cooked spinach, feta, ricotta, salt, and pepper.',55),(172,3,'Place a spoonful of the spinach mixture in the center of each pastry square.',55),(173,4,'Fold the pastry into triangles, seal the edges, brush with egg wash, and bake for 20 minutes until golden brown.',55),(174,1,'Preheat the oven to 375°F (190°C). Coat chicken cutlets in breadcrumbs and Parmesan cheese.',56),(175,2,'Fry the breaded chicken in a hot skillet until golden brown on both sides, then top with marinara sauce and mozzarella cheese.',56),(176,3,'Bake the chicken in the oven for 10 minutes until the cheese is melted and bubbly.',56),(177,4,'Serve the chicken over cooked pasta and garnish with fresh basil.',56),(178,1,'Preheat grill to medium heat. Season salmon fillets with salt, pepper, and olive oil.',57),(179,2,'Grill the salmon for 4-5 minutes on each side until cooked through and lightly charred.',57),(180,3,'In a small bowl, mix lemon juice, zest, and olive oil to make the sauce.',57),(181,4,'Drizzle the lemon sauce over the grilled salmon and serve with a side of vegetables.',57),(182,1,'Slice beef into thin strips and season with salt, pepper, and soy sauce.',58),(183,2,'Heat oil in a pan and stir-fry the beef for 2-3 minutes until browned and cooked through.',58),(184,3,'Add broccoli florets and stir-fry for another 3-4 minutes.',58),(185,4,'Pour in the stir-fry sauce and cook for an additional minute before serving over rice.',58),(186,1,'Preheat grill to medium-high heat. Season lamb chops with olive oil, salt, pepper, and minced garlic.',59),(187,2,'Grill the lamb chops for 4-5 minutes on each side for medium-rare, or longer for desired doneness.',59),(188,3,'In a small bowl, combine mint leaves, lemon juice, and honey to make the mint sauce.',59),(189,4,'Serve the grilled lamb chops with the mint sauce on top.',59),(190,1,'Season chicken breasts with salt, pepper, and flour on both sides.',60),(191,2,'Heat olive oil in a pan and cook the chicken breasts for 4-5 minutes per side until golden brown and cooked through.',60),(192,3,'Remove the chicken from the pan and add lemon juice, capers, and butter to make the sauce.',60),(193,4,'Pour the sauce over the chicken and serve with pasta or vegetables.',60),(194,1,'Preheat oven to 350°F (175°C). Grease and flour a cake pan.',61),(195,2,'In a bowl, mix flour, cocoa powder, baking soda, and salt. Set aside.',61),(196,3,'In another bowl, cream together butter, sugar, and eggs until light and fluffy. Add food coloring and mix well.',61),(197,4,'Alternately add the dry ingredients and buttermilk to the wet ingredients. Mix until smooth.',61),(198,5,'Pour the batter into the prepared pan and bake for 30-35 minutes or until a toothpick comes out clean.',61),(199,6,'Let the cake cool completely, then frost with cream cheese frosting.',61),(200,1,'Preheat oven to 375°F (190°C). Prepare pie crust.',62),(201,2,'In a saucepan, combine sugar, cornstarch, and water. Cook over medium heat until thickened.',62),(202,3,'Add lemon juice and zest, then stir in egg yolks and cook until the mixture thickens. Pour into the pie crust.',62),(203,4,'Beat egg whites until stiff peaks form, then spread over the lemon filling.',62),(204,5,'Bake for 10-12 minutes until the meringue is golden brown.',62),(205,1,'Preheat oven to 350°F (175°C). Bake the sponge cake for 25 minutes or until golden.',63),(206,2,'Slice the strawberries and mix with sugar. Let them sit to release juice.',63),(207,3,'Whip the cream until stiff peaks form.',63),(208,4,'Assemble the shortcake by layering sponge cake, strawberries, and whipped cream.',63),(209,1,'Preheat oven to 325°F (165°C). Prepare cheesecake crust and press it into the pan.',64),(210,2,'In a bowl, mix cream cheese, sugar, and eggs until smooth and creamy.',64),(211,3,'Pour the cheesecake mixture into the prepared crust and bake for 50-60 minutes until set.',64),(212,4,'Let the cheesecake cool and chill in the fridge for at least 4 hours before serving. Top with berry sauce.',64),(213,1,'Melt the chocolate over a double boiler or in the microwave.',65),(214,2,'Whip the cream until soft peaks form.',65),(215,3,'Gently fold the whipped cream into the melted chocolate until smooth and fluffy.',65),(216,4,'Spoon the mousse into serving dishes and chill for at least 2 hours before serving.',65),(217,1,'Grill the chicken until cooked through and slice it into thin strips.',66),(218,2,'Toss romaine lettuce, croutons, and Caesar dressing together in a large bowl.',66),(219,3,'Top the salad with the sliced grilled chicken and additional Caesar dressing, if desired.',66),(220,1,'Slice the cucumber into thin rounds and chop the feta cheese into small cubes.',67),(221,2,'Toss the cucumber and feta together in a bowl.',67),(222,3,'Drizzle with olive oil and sprinkle with salt, pepper, and oregano to taste.',67),(223,1,'Grill the peaches until caramelized and warm, then slice them into wedges.',68),(224,2,'In a large bowl, mix together the greens and crumbled goat cheese.',68),(225,3,'Add the grilled peach slices to the salad and drizzle with balsamic glaze.',68),(226,1,'Cook the chicken breast and chop into small cubes.',69),(227,2,'In a large bowl, combine the lettuce, bacon, avocado, hard-boiled eggs, and blue cheese.',69),(228,3,'Top the salad with the cooked chicken, then drizzle with dressing of choice.',69),(229,1,'Cube the watermelon and chop the mint leaves.',70),(230,2,'In a large bowl, combine the watermelon cubes and mint leaves.',70),(231,3,'Drizzle with fresh lime juice and serve chilled.',70),(232,1,'Bring a large pot of salted water to a boil. Cook spaghetti until al dente.',89),(233,2,'Cook diced pancetta in a skillet until crispy. Set aside.',89),(237,2,'place on plate and enjoy',9),(238,3,'While pasta is cooking, in a small bowl beat the 3 eggs, then add the parmesan and mix very well.',89),(240,1,'Boil water for pasta',96),(241,2,'Add salt to water',96);
/*!40000 ALTER TABLE `Step` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`hrocha`@`localhost`*/ /*!50003 TRIGGER ordered_steps
BEFORE INSERT ON `Step`
FOR EACH ROW
BEGIN
      IF NEW.StepNumber < 1 THEN
        SET NEW.StepNumber = (SELECT IFNULL(MAX(StepNumber), 0) + 1 
                              FROM `Step`
                              WHERE RecipeID = NEW.RecipeID);
    END IF;

       IF EXISTS (SELECT 1 FROM `Step` WHERE RecipeID = NEW.RecipeID AND StepNumber = NEW.StepNumber) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Step number already exists for this recipe';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `User`
--

DROP TABLE IF EXISTS `User`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `User` (
  `UserID` int(11) NOT NULL AUTO_INCREMENT,
  `Username` varchar(255) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `Password` varchar(255) NOT NULL,
  `UserType` enum('customer','employee') NOT NULL DEFAULT 'customer',
  `DOS` date NOT NULL,
  `address` varchar(255) NOT NULL,
  `phone_number` varchar(20) NOT NULL,
  PRIMARY KEY (`UserID`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci `ENCRYPTION_KEY_ID`=100;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `User`
--

LOCK TABLES `User` WRITE;
/*!40000 ALTER TABLE `User` DISABLE KEYS */;
INSERT INTO `User` VALUES (1,'Alice Johnson','alice.johnson@gmail.com','$2y$10$geRC/Ko0HSiN6k1ri7CKwe7ND4O3IrIZ.sJgMiAdNHb0p42PpJkMG','customer','2024-12-01','123 Main St, City, Country','123-456-7890'),(2,'Michael Smith','michael.smith@gmail.com','$2y$10$A2jfcKEhvLCuZ0LS/PSnTedTP71O/yI0WDj.nJ77IjR5JkF8v0cYS','customer','2024-11-15','456 Elm St, City, Country','234-567-8901'),(3,'Sophia Brown','sophia.brown@gmail.com','i9J0k1L2','customer','2024-10-10','789 Oak St, City, Country','345-678-9012'),(4,'Liam Davis','liam.davis@gmail.com','m3N4o5P6','customer','2024-09-20','321 Pine St, City, Country','456-789-0123'),(5,'Emma Wilson','emma.wilson@gmail.com','q7R8s9T0','customer','2024-08-30','654 Maple St, City, Country','567-890-1234'),(6,'Noah Taylor','noah.taylor@gmail.com','x1Y2z3A4','customer','2024-07-25','987 Birch St, City, Country','678-901-2345'),(7,'Mia Johnson','mia.johnson@gmail.com','b5C6d7E8','customer','2024-06-15','123 Cedar St, City, Country','789-012-3456'),(8,'Oliver Lee','oliver.lee@gmail.com','f9G0h1I2','customer','2024-05-10','456 Willow St, City, Country','890-123-4567'),(9,'Ava Brown','ava.brown@gmail.com','j3K4l5M6','customer','2024-04-05','789 Redwood St, City, Country','901-234-5678'),(10,'Ethan Martinez','ethan.martinez@gmail.com','n7O8p9Q0','customer','2024-03-15','321 Palm St, City, Country','012-345-6789'),(11,'Charlotte Green','charlotte.green@gmail.com','z2X3y4W5','customer','2024-02-20','654 Oakwood St, City, Country','123-456-7891'),(12,'James Robinson','james.robinson@gmail.com','u6V7w8Y9','customer','2024-01-18','987 Birchwood St, City, Country','234-567-8902'),(13,'Amelia Walker','amelia.walker@gmail.com','o1P2q3R4','customer','2023-12-25','321 Aspen St, City, Country','345-678-9013'),(14,'Benjamin Harris','benjamin.harris@gmail.com','d5E6f7G8','customer','2023-11-10','654 Sycamore St, City, Country','456-789-0124'),(15,'Harper Clark','harper.clark@gmail.com','m9N0p1Q2','customer','2023-10-01','789 Chestnut St, City, Country','567-890-1235'),(16,'Sophia Rodriguez','sophia.rodriguez@gmail.com','o3P4q5R6','customer','2023-09-15','321 Ash St, City, Country','678-901-2346'),(17,'Jackson Young','jackson.young@gmail.com','t7U8v9W0','customer','2023-08-05','654 Poplar St, City, Country','789-012-3457'),(18,'Mason Martinez','mason.martinez@gmail.com','x1Y2z3A5','customer','2023-07-20','987 Elmwood St, City, Country','890-123-4568'),(19,'Chloe Ramirez','chloe.ramirez@gmail.com','c5D6e7F8','customer','2023-06-10','123 Spruce St, City, Country','901-234-5679'),(20,'Daniel White','daniel.white@gmail.com','h9I0j1K2','customer','2023-05-18','456 Fir St, City, Country','012-345-6790'),(21,'Stella Marie','Stella@gmail.com','$2y$10$EQGvNnamXu3xVXtgpRRiQ.2veOF3GEqFx2RSX59Pl.DCzLcIpCF.u','customer','2023-04-10','789 Pinewood St, City, Country','123-456-7892'),(22,'john_doe','john.doe@example.com','password123','employee','2023-03-25','321 Maplewood St, City, Country','234-567-8903'),(23,'Peter Maxwell','peter.maxwell@gmail.com','$2y$10$PzzOr0EYNHPEDsgg2h6FNeNfubQlB6lmco/Irl84bnQDXozTeVRw6','employee','2023-02-10','654 Cedarwood St, City, Country','345-678-9014');
/*!40000 ALTER TABLE `User` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `UserFavorites`
--

DROP TABLE IF EXISTS `UserFavorites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `UserFavorites` (
  `UserID` int(11) NOT NULL,
  `RecipeID` int(11) NOT NULL,
  PRIMARY KEY (`UserID`,`RecipeID`),
  KEY `UserFavorites_ibfk_1` (`RecipeID`),
  CONSTRAINT `UserFavorites_ibfk_1` FOREIGN KEY (`RecipeID`) REFERENCES `Recipe` (`RecipeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci `ENCRYPTION_KEY_ID`=100;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `UserFavorites`
--

LOCK TABLES `UserFavorites` WRITE;
/*!40000 ALTER TABLE `UserFavorites` DISABLE KEYS */;
INSERT INTO `UserFavorites` VALUES (1,4),(1,5);
/*!40000 ALTER TABLE `UserFavorites` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`recipeheaven`@`localhost`*/ /*!50003 TRIGGER LogUserFavoriteAddition
AFTER INSERT ON UserFavorites
FOR EACH ROW
BEGIN
    INSERT INTO FavoriteActionsLog (UserID, RecipeID, ActionDate)
    VALUES (NEW.UserID, NEW.RecipeID, NOW());
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary table structure for view `UserRecipeRatings`
--

DROP TABLE IF EXISTS `UserRecipeRatings`;
/*!50001 DROP VIEW IF EXISTS `UserRecipeRatings`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `UserRecipeRatings` AS SELECT
 1 AS `UserID`,
  1 AS `Username`,
  1 AS `RecipeName`,
  1 AS `Rating`,
  1 AS `ReviewComment` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `customer_profile`
--

DROP TABLE IF EXISTS `customer_profile`;
/*!50001 DROP VIEW IF EXISTS `customer_profile`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `customer_profile` AS SELECT
 1 AS `UserID`,
  1 AS `Username`,
  1 AS `Email`,
  1 AS `SavedRecipes` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `employee_profile`
--

DROP TABLE IF EXISTS `employee_profile`;
/*!50001 DROP VIEW IF EXISTS `employee_profile`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `employee_profile` AS SELECT
 1 AS `UserID`,
  1 AS `Username`,
  1 AS `UserType`,
  1 AS `Email` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `log_ingredient_changes`
--

DROP TABLE IF EXISTS `log_ingredient_changes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `log_ingredient_changes` (
  `LogID` int(11) NOT NULL AUTO_INCREMENT,
  `RecipeID` int(11) DEFAULT NULL,
  `IngredientID` int(11) DEFAULT NULL,
  `IngredientName` varchar(100) DEFAULT NULL,
  `OldQuantity` decimal(10,2) DEFAULT NULL,
  `NewQuantity` decimal(10,2) DEFAULT NULL,
  `ChangeDate` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`LogID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci `ENCRYPTION_KEY_ID`=100;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `log_ingredient_changes`
--

LOCK TABLES `log_ingredient_changes` WRITE;
/*!40000 ALTER TABLE `log_ingredient_changes` DISABLE KEYS */;
/*!40000 ALTER TABLE `log_ingredient_changes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `recipe_ingredient`
--

DROP TABLE IF EXISTS `recipe_ingredient`;
/*!50001 DROP VIEW IF EXISTS `recipe_ingredient`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `recipe_ingredient` AS SELECT
 1 AS `RecipeID`,
  1 AS `RecipeName`,
  1 AS `IngredientName`,
  1 AS `Quantity`,
  1 AS `Unit` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `recipe_list`
--

DROP TABLE IF EXISTS `recipe_list`;
/*!50001 DROP VIEW IF EXISTS `recipe_list`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `recipe_list` AS SELECT
 1 AS `RecipeID`,
  1 AS `RecipeName`,
  1 AS `Difficulty`,
  1 AS `Category` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `recipe_review`
--

DROP TABLE IF EXISTS `recipe_review`;
/*!50001 DROP VIEW IF EXISTS `recipe_review`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `recipe_review` AS SELECT
 1 AS `RecipeID`,
  1 AS `RecipeName`,
  1 AS `UserID`,
  1 AS `UserName`,
  1 AS `Rating`,
  1 AS `ReviewDate`,
  1 AS `ReviewComment` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `recipe_reviews`
--

DROP TABLE IF EXISTS `recipe_reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `recipe_reviews` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `recipe_id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `rating` int(11) NOT NULL CHECK (`rating` >= 1 and `rating` <= 5),
  `review_comment` text DEFAULT NULL,
  `review_date` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `recipe_id` (`recipe_id`),
  CONSTRAINT `recipe_reviews_ibfk_1` FOREIGN KEY (`recipe_id`) REFERENCES `recipes` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci `ENCRYPTION_KEY_ID`=100;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipe_reviews`
--

LOCK TABLES `recipe_reviews` WRITE;
/*!40000 ALTER TABLE `recipe_reviews` DISABLE KEYS */;
/*!40000 ALTER TABLE `recipe_reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `recipe_step`
--

DROP TABLE IF EXISTS `recipe_step`;
/*!50001 DROP VIEW IF EXISTS `recipe_step`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `recipe_step` AS SELECT
 1 AS `RecipeID`,
  1 AS `RecipeName`,
  1 AS `StepNumber`,
  1 AS `Instruction` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `recipes`
--

DROP TABLE IF EXISTS `recipes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `recipes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `ingredients` text NOT NULL,
  `instructions` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci `ENCRYPTION_KEY_ID`=100;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipes`
--

LOCK TABLES `recipes` WRITE;
/*!40000 ALTER TABLE `recipes` DISABLE KEYS */;
INSERT INTO `recipes` VALUES (1,'Chocolate Cake','Flour, Sugar, Cocoa, Eggs','Mix and bake at 350°F for 30 minutes','2024-12-04 18:26:51'),(3,'Chicken Salad','Tomato, Chicken Breast, Lettuce, Cheese, Cucumber, Lemon','Chop the lettuce and tomatoes. Grill the chicken breast. Mix all ingredients and serve.','2024-12-04 19:15:34');
/*!40000 ALTER TABLE `recipes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `FavoriteRecipes`
--

/*!50001 DROP VIEW IF EXISTS `FavoriteRecipes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`hrocha`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `FavoriteRecipes` AS select `UserFavorites`.`UserID` AS `UserID`,`UserFavorites`.`RecipeID` AS `RecipeID`,`Recipe`.`RecipeName` AS `RecipeName` from (`UserFavorites` join `Recipe` on(`UserFavorites`.`RecipeID` = `Recipe`.`RecipeID`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `HighRatedRecipes`
--

/*!50001 DROP VIEW IF EXISTS `HighRatedRecipes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`hrocha`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `HighRatedRecipes` AS select `Review`.`RecipeID` AS `RecipeID`,`Recipe`.`RecipeName` AS `RecipeName`,`Review`.`Rating` AS `Rating` from (`Review` join `Recipe` on(`Review`.`RecipeID` = `Recipe`.`RecipeID`)) where `Review`.`Rating` >= 4.5 */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `RecentRecipes`
--

/*!50001 DROP VIEW IF EXISTS `RecentRecipes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`hrocha`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `RecentRecipes` AS select `Recipe`.`RecipeID` AS `RecipeID`,`Recipe`.`RecipeName` AS `RecipeName`,`Recipe`.`CreatedDate` AS `CreatedDate` from `Recipe` where `Recipe`.`CreatedDate` >= curdate() - interval 30 day */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `RecipesWithIngredientCount`
--

/*!50001 DROP VIEW IF EXISTS `RecipesWithIngredientCount`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`hrocha`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `RecipesWithIngredientCount` AS select `r`.`RecipeID` AS `RecipeID`,`r`.`RecipeName` AS `RecipeName`,count(`i`.`IngredientID`) AS `IngredientCount` from ((`Recipe` `r` join `Needs` `n` on(`r`.`RecipeID` = `n`.`RecipeID`)) join `Ingredient` `i` on(`n`.`IngredientID` = `i`.`IngredientID`)) group by `r`.`RecipeID`,`r`.`RecipeName` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `UserRecipeRatings`
--

/*!50001 DROP VIEW IF EXISTS `UserRecipeRatings`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`hrocha`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `UserRecipeRatings` AS select `User`.`UserID` AS `UserID`,`User`.`Username` AS `Username`,`Recipe`.`RecipeName` AS `RecipeName`,`Review`.`Rating` AS `Rating`,`Review_Comment`.`Comment` AS `ReviewComment` from (((`User` join `Review` on(`User`.`UserID` = `Review`.`UserID`)) join `Recipe` on(`Review`.`RecipeID` = `Recipe`.`RecipeID`)) left join `Review_Comment` on(`Review`.`ReviewID` = `Review_Comment`.`ReviewID`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `customer_profile`
--

/*!50001 DROP VIEW IF EXISTS `customer_profile`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`hrocha`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `customer_profile` AS select `u`.`UserID` AS `UserID`,`u`.`Username` AS `Username`,`u`.`Email` AS `Email`,group_concat(`r`.`RecipeName` separator ',') AS `SavedRecipes` from ((`User` `u` join `UserFavorites` `uf` on(`u`.`UserID` = `uf`.`UserID`)) join `Recipe` `r` on(`uf`.`RecipeID` = `r`.`RecipeID`)) group by `u`.`UserID`,`u`.`Username`,`u`.`Email` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `employee_profile`
--

/*!50001 DROP VIEW IF EXISTS `employee_profile`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`hrocha`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `employee_profile` AS select `u`.`UserID` AS `UserID`,`u`.`Username` AS `Username`,`u`.`UserType` AS `UserType`,`u`.`Email` AS `Email` from `User` `u` where `u`.`UserType` = 'employee' */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `recipe_ingredient`
--

/*!50001 DROP VIEW IF EXISTS `recipe_ingredient`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`hrocha`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `recipe_ingredient` AS select `r`.`RecipeID` AS `RecipeID`,`r`.`RecipeName` AS `RecipeName`,`i`.`IngredientName` AS `IngredientName`,`n`.`Quantity` AS `Quantity`,`i`.`Unit` AS `Unit` from ((`Recipe` `r` join `Needs` `n` on(`r`.`RecipeID` = `n`.`RecipeID`)) join `Ingredient` `i` on(`n`.`IngredientID` = `i`.`IngredientID`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `recipe_list`
--

/*!50001 DROP VIEW IF EXISTS `recipe_list`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`hrocha`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `recipe_list` AS select `r`.`RecipeID` AS `RecipeID`,`r`.`RecipeName` AS `RecipeName`,`r`.`Difficulty` AS `Difficulty`,`c`.`CategoryName` AS `Category` from (`Recipe` `r` join `Category` `c` on(`r`.`CategoryID` = `c`.`CategoryID`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `recipe_review`
--

/*!50001 DROP VIEW IF EXISTS `recipe_review`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`hrocha`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `recipe_review` AS select `rv`.`RecipeID` AS `RecipeID`,`rc`.`RecipeName` AS `RecipeName`,`u`.`UserID` AS `UserID`,`u`.`Username` AS `UserName`,`rv`.`Rating` AS `Rating`,`rv`.`ReviewDate` AS `ReviewDate`,`rcmt`.`Comment` AS `ReviewComment` from (((`Review` `rv` join `Recipe` `rc` on(`rv`.`RecipeID` = `rc`.`RecipeID`)) join `User` `u` on(`rv`.`UserID` = `u`.`UserID`)) left join `Review_Comment` `rcmt` on(`rv`.`ReviewID` = `rcmt`.`ReviewID`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `recipe_step`
--

/*!50001 DROP VIEW IF EXISTS `recipe_step`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`hrocha`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `recipe_step` AS select `r`.`RecipeID` AS `RecipeID`,`r`.`RecipeName` AS `RecipeName`,`s`.`StepNumber` AS `StepNumber`,`s`.`Instruction` AS `Instruction` from (`Recipe` `r` join `Step` `s` on(`r`.`RecipeID` = `s`.`RecipeID`)) */;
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

-- Dump completed on 2024-12-07 14:17:27
