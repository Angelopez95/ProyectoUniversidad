-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: db_biblioteca
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `autores`
--

DROP TABLE IF EXISTS `autores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `autores` (
  `autor_id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `nacionalidad` varchar(50) DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  PRIMARY KEY (`autor_id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `autores`
--

LOCK TABLES `autores` WRITE;
/*!40000 ALTER TABLE `autores` DISABLE KEYS */;
INSERT INTO `autores` VALUES (1,'Gabriel García Márquez','Colombiana','1927-03-06'),(2,'Isabel Allende','Chilena','1942-08-02'),(3,'Jorge Luis Borges','Argentina','1899-08-24'),(4,'Mario Vargas Llosa','Peruana','1936-03-28'),(5,'Julio Cortázar','Argentina','1914-08-26'),(6,'Haruki Murakami','Japonesa','1949-01-12'),(7,'George Orwell','Británica','1903-06-25'),(8,'J.K. Rowling','Británica','1965-07-31'),(9,'Stephen King','Estadounidense','1947-09-21'),(10,'Antoine de Saint-Exupéry','Francesa','1900-06-29'),(11,'Mary Shelley','Británica','1797-08-30'),(12,'Fiódor Dostoyevski','Rusa','1821-11-11'),(13,'Jane Austen','Británica','1775-12-16'),(14,'Isaac Asimov','Estadounidense','1920-01-02'),(15,'Ernest Hemingway','Estadounidense','1899-07-21'),(16,'Álvaro Mutis','Colombiana','1923-08-25'),(17,'Laura Restrepo','Colombiana','1950-01-01'),(18,'Carlos Ruiz Zafón','Española','1964-09-25'),(19,'Agatha Christie','Británica','1890-09-15'),(20,'José Saramago','Portuguesa','1922-11-16');
/*!40000 ALTER TABLE `autores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `devoluciones`
--

DROP TABLE IF EXISTS `devoluciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `devoluciones` (
  `devolucion_id` int NOT NULL AUTO_INCREMENT,
  `prestamo_id` int NOT NULL,
  `fecha_entrega_real` date NOT NULL,
  `observaciones` text,
  PRIMARY KEY (`devolucion_id`),
  KEY `fk_devoluciones_prestamos` (`prestamo_id`),
  CONSTRAINT `fk_devoluciones_prestamos` FOREIGN KEY (`prestamo_id`) REFERENCES `prestamos` (`prestamo_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `devoluciones`
--

LOCK TABLES `devoluciones` WRITE;
/*!40000 ALTER TABLE `devoluciones` DISABLE KEYS */;
/*!40000 ALTER TABLE `devoluciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `libros`
--

DROP TABLE IF EXISTS `libros`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `libros` (
  `libro_id` int NOT NULL AUTO_INCREMENT,
  `titulo` varchar(150) NOT NULL,
  `nombre_autor` varchar(100) NOT NULL,
  `isbn` varchar(20) DEFAULT NULL,
  `editorial` varchar(100) DEFAULT NULL,
  `anio_publicacion` int DEFAULT NULL,
  `ejemplares_disponibles` int DEFAULT '1',
  PRIMARY KEY (`libro_id`),
  UNIQUE KEY `isbn` (`isbn`),
  KEY `fk_libros_autores` (`nombre_autor`),
  CONSTRAINT `fk_libros_autores` FOREIGN KEY (`nombre_autor`) REFERENCES `autores` (`nombre`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `libros`
--

LOCK TABLES `libros` WRITE;
/*!40000 ALTER TABLE `libros` DISABLE KEYS */;
INSERT INTO `libros` VALUES (1,'Cien años de soledad','Gabriel García Márquez','978-0307474728','Editorial Sudamericana',1967,5),(2,'La casa de los espíritus','Isabel Allende','978-0307474759','Plaza & Janés',1982,4),(3,'Ficciones','Jorge Luis Borges','978-0307950925','Sur',1944,2),(4,'La ciudad y los perros','Mario Vargas Llosa','978-6071111000','Seix Barral',1963,3),(5,'Rayuela','Julio Cortázar','978-0307474735','Editorial Sudamericana',1963,3),(6,'Tokio blues','Haruki Murakami','978-8483835036','Tusquets Editores',1987,4),(7,'1984','George Orwell','978-0451524935','Secker & Warburg',1949,6),(8,'Harry Potter y la piedra filosofal','J.K. Rowling','978-8498384338','Salamandra',1997,8),(9,'El resplandor','Stephen King','978-8401337475','Doubleday',1977,4),(10,'El principito','Antoine de Saint-Exupéry','978-0156013987','Reynal & Hitchcock',1943,10),(11,'Frankenstein','Mary Shelley','978-8491051244','Lackington, Hughes',1818,2),(12,'Crimen y castigo','Fiódor Dostoyevski','978-8420684338','El Mensajero Ruso',1866,3),(13,'Orgullo y prejuicio','Jane Austen','978-8420674209','T. Egerton',1813,4),(14,'Fundación','Isaac Asimov','978-8497599245','Gnome Press',1951,3),(15,'El viejo y el mar','Ernest Hemingway','978-0684830490','Charles Scribner\'s Sons',1952,4),(16,'Tríptico de mar y tierra','Álvaro Mutis','978-8420442549','Alfaguara',1993,2),(17,'Delirio','Laura Restrepo','978-1400095131','Alfaguara',2004,3),(18,'La sombra del viento','Carlos Ruiz Zafón','978-8408163381','Planeta',2001,5),(19,'Diez negritos','Agatha Christie','978-8467036664','Collins Crime Club',1939,4),(20,'Ensayo sobre la ceguera','José Saramago','978-8420448749','Caminho',1995,4);
/*!40000 ALTER TABLE `libros` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prestamos`
--

DROP TABLE IF EXISTS `prestamos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prestamos` (
  `prestamo_id` int NOT NULL AUTO_INCREMENT,
  `usuario_id` int NOT NULL,
  `nombre_usuario` varchar(100) NOT NULL,
  `libro_id` int NOT NULL,
  `fecha_prestamo` date NOT NULL,
  `fecha_devolucion_pactada` date NOT NULL,
  `estado` enum('Activo','Devuelto','Vencido') DEFAULT 'Activo',
  PRIMARY KEY (`prestamo_id`),
  KEY `fk_prestamos_usuarios_id` (`usuario_id`),
  KEY `fk_prestamos_usuarios_nombre` (`nombre_usuario`),
  KEY `fk_prestamos_libros` (`libro_id`),
  CONSTRAINT `fk_prestamos_libros` FOREIGN KEY (`libro_id`) REFERENCES `libros` (`libro_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_prestamos_usuarios_id` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`usuario_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_prestamos_usuarios_nombre` FOREIGN KEY (`nombre_usuario`) REFERENCES `usuarios` (`nombre`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prestamos`
--

LOCK TABLES `prestamos` WRITE;
/*!40000 ALTER TABLE `prestamos` DISABLE KEYS */;
/*!40000 ALTER TABLE `prestamos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `usuario_id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `direccion` varchar(150) DEFAULT NULL,
  `fecha_registro` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`usuario_id`),
  UNIQUE KEY `nombre` (`nombre`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'Carlos Mendoza','carlos.mendoza@email.com','3101234567','Calle 45 #12-34','2026-05-28 05:59:08'),(2,'Ana María Gómez','ana.gomez@email.com','3159876543','Carrera 7 #72-10','2026-05-28 05:59:08'),(3,'Juan Fernando Reyes','juan.reyes@email.com','3004567890','Avenida Suba #115-40','2026-05-28 05:59:08'),(4,'Luisa Fernanda Ortiz','luisa.ortiz@email.com','3203334455','Calle 100 #15-22','2026-05-28 05:59:08'),(5,'Diego Alejandro Polanco','diego.polanco@email.com','3112223344','Diagonal 45 #26-80','2026-05-28 05:59:08'),(6,'Sofia Valentina Silva','sofia.silva@email.com','3187776655','Transversal 23 #97-11','2026-05-28 05:59:08'),(7,'Andrés Felipe Castro','andres.castro@email.com','3124445566','Calle 80 #68-30','2026-05-28 05:59:08'),(8,'Camila Andrea Rojas','camila.rojas@email.com','3165554433','Carrera 15 #53-05','2026-05-28 05:59:08'),(9,'Mateo Sebastián Ríos','mateo.rios@email.com','3016667788','Calle 26 #33-12','2026-05-28 05:59:08'),(10,'Valentina Isabel Peña','valentina.pena@email.com','3049998877','Carrera 50 #80-45','2026-05-28 05:59:08'),(11,'Santiago José Delgado','santiago.delgado@email.com','3138889900','Calle 134 #45-60','2026-05-28 05:59:08'),(12,'Mariana Lucía Torres','mariana.torres@email.com','3211112233','Carrera 9 #140-15','2026-05-28 05:59:08'),(13,'Nicolás Eduardo Marín','nicolas.marin@email.com','3172228899','Calle 63 #24-50','2026-05-28 05:59:08'),(14,'Daniela Paz Benítez','daniela.benitez@email.com','3104449911','Carrera 19 #85-32','2026-05-28 05:59:08'),(15,'Sebastian Rey Suárez','sebastian.suarez@email.com','3057771122','Avenida Américas #65-90','2026-05-28 05:59:08'),(16,'Gabriela Inés Morales','gabriela.morales@email.com','3145552288','Calle 53 #13-25','2026-05-28 05:59:08'),(17,'Alejandro Vargas Ruiz','alejandro.vargas@email.com','3193330044','Carrera 30 #45-10','2026-05-28 05:59:08'),(18,'Paula Jimena Herrera','paula.herrera@email.com','3028884411','Calle 72 #50-12','2026-05-28 05:59:08'),(19,'Ricardo León Zapata','ricardo.zapata@email.com','3116669922','Avenida Boyacá #127-04','2026-05-28 05:59:08'),(20,'Elena Patricia Fuentes','elena.fuentes@email.com','3154443300','Calle 147 #19-45','2026-05-28 05:59:08');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-28  1:09:14
