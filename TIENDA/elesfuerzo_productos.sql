CREATE DATABASE  IF NOT EXISTS `elesfuerzo` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `elesfuerzo`;
-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: elesfuerzo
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
-- Table structure for table `productos`
--

DROP TABLE IF EXISTS `productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productos` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(25) NOT NULL,
  `precio` decimal(7,2) NOT NULL,
  `marca` varchar(25) NOT NULL,
  `existencia` int NOT NULL,
  `tamanio` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos`
--

LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
INSERT INTO `productos` VALUES (1,'chetos',15.00,'Sabritas',3,'150g'),(2,'doritos',18.00,'Sabritas',8,'200g'),(3,'chokis',24.50,'Gamesa',14,'120g'),(4,'coca-cola',18.00,'Coca-Cola',18,'600ml'),(5,'pepsi',17.00,'PepsiCo',12,'600ml'),(6,'fanta',16.00,'Coca-Cola',10,'600ml'),(7,'sprite',16.00,'Coca-Cola',11,'600ml'),(8,'sabritas',14.00,'Sabritas',25,'150g'),(9,'runners',12.00,'Barcel',7,'120g'),(10,'takis fuego',17.00,'Barcel',9,'150g'),(11,'emperador',22.00,'Gamesa',20,'150g'),(12,'arcoiris',23.00,'Marinela',15,'120g'),(13,'pingüinos',28.00,'Marinela',12,'120g'),(14,'gansito',27.00,'Marinela',16,'100g'),(15,'pan bimbo',45.00,'Bimbo',8,'680g'),(16,'roles canela',33.00,'Bimbo',10,'120g'),(17,'donas bimbo',29.00,'Bimbo',13,'100g'),(18,'oreos',26.00,'Nabisco',9,'133g'),(19,'chok crispis',42.00,'Kellogg’s',5,'250g'),(20,'zucaritas',46.00,'Kellogg’s',6,'300g'),(21,'tang naranja',7.00,'Tang',30,'25g'),(22,'nescafé clásico',89.00,'Nestlé',4,'200g'),(23,'leche lala',28.00,'Lala',20,'1L'),(24,'yoghurt lala',17.00,'Lala',22,'500ml'),(25,'agua epura',13.00,'PepsiCo',25,'1L'),(26,'agua ciel',12.00,'Coca-Cola',23,'1L'),(27,'powerade',22.00,'Coca-Cola',14,'600ml'),(28,'gatorade',23.00,'PepsiCo',18,'600ml'),(29,'mazapán',10.00,'De la Rosa',40,'28g'),(30,'pelón pelo rico',12.00,'Hershey’s',35,'30g'),(31,'snickers',18.00,'Mars',17,'50g'),(32,'m&m’s',20.00,'Mars',14,'40g'),(40,'Torta de Arroz',15.00,'Kelloggs',8,'22g');
/*!40000 ALTER TABLE `productos` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-02 22:18:08
