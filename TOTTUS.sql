-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: tottus
-- ------------------------------------------------------
-- Server version	9.6.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '2d6eab8e-06cc-11f1-bd16-40c2ba2b5963:1-153';

--
-- Table structure for table `atributo_producto`
--

DROP TABLE IF EXISTS `atributo_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `atributo_producto` (
  `id_atributo` int NOT NULL AUTO_INCREMENT,
  `id_producto` int NOT NULL,
  `nombre_atributo` varchar(50) DEFAULT NULL,
  `valor_atributo` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_atributo`),
  KEY `id_producto` (`id_producto`),
  CONSTRAINT `atributo_producto_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `atributo_producto`
--

LOCK TABLES `atributo_producto` WRITE;
/*!40000 ALTER TABLE `atributo_producto` DISABLE KEYS */;
INSERT INTO `atributo_producto` VALUES (1,1,'tipo_leche','entera'),(2,1,'presentacion','caja'),(3,2,'tipo_leche','entera'),(4,2,'presentacion','tetra'),(5,3,'talla','M'),(6,3,'color','negro'),(7,3,'material','algodón'),(8,4,'talla','42'),(9,4,'color','negro');
/*!40000 ALTER TABLE `atributo_producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `boleta`
--

DROP TABLE IF EXISTS `boleta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `boleta` (
  `id_boleta` int NOT NULL AUTO_INCREMENT,
  `id_comprobante` int NOT NULL,
  `serie` varchar(10) NOT NULL,
  `correlativo` varchar(20) NOT NULL,
  `ruc_receptor` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_boleta`),
  UNIQUE KEY `id_comprobante` (`id_comprobante`),
  CONSTRAINT `boleta_ibfk_1` FOREIGN KEY (`id_comprobante`) REFERENCES `comprobante` (`id_comprobante`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `boleta`
--

LOCK TABLES `boleta` WRITE;
/*!40000 ALTER TABLE `boleta` DISABLE KEYS */;
INSERT INTO `boleta` VALUES (1,1,'B001','00000001',NULL),(2,3,'B001','00000002',NULL),(3,4,'B001','00000003',NULL),(4,5,'B001','00000004',NULL);
/*!40000 ALTER TABLE `boleta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria`
--

DROP TABLE IF EXISTS `categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria` (
  `id_categoria` int NOT NULL AUTO_INCREMENT,
  `nombre_categoria` varchar(50) NOT NULL,
  `tipo_almacenamiento` enum('refrigerado','ambiente','congelado') DEFAULT 'ambiente',
  `area` varchar(50) DEFAULT NULL,
  `descripcion_categoria` text,
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria`
--

LOCK TABLES `categoria` WRITE;
/*!40000 ALTER TABLE `categoria` DISABLE KEYS */;
INSERT INTO `categoria` VALUES (1,'lacteos','refrigerado','A1','Productos lácteos en general'),(2,'bebidas','ambiente','B2','Gaseosas, jugos, aguas'),(3,'abarrotes','ambiente','C3','Arroz, azúcar, conservas'),(4,'limpieza','ambiente','D4','Productos de limpieza del hogar'),(5,'carnes','refrigerado','E5','Carnes rojas y blancas'),(6,'ropa','ambiente','F6','Prendas de vestir'),(7,'electronica','ambiente','G7','Electrodomésticos y electrónicos');
/*!40000 ALTER TABLE `categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `tipo_documento` enum('DNI','RUC','CE') NOT NULL,
  `num_documento` varchar(20) NOT NULL,
  `nombres` varchar(100) DEFAULT NULL,
  `apellidos` varchar(100) DEFAULT NULL,
  `razon_social` varchar(200) DEFAULT NULL,
  `direccion_fiscal` varchar(200) DEFAULT NULL,
  `telefono` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `num_documento` (`num_documento`),
  UNIQUE KEY `telefono` (`telefono`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,'DNI','78965412','José','Carlos',NULL,'Av. Siempre Viva 123','985478548','j.carlos@gmail.com'),(2,'RUC','78965412444444',NULL,NULL,'Empresa JC SAC','Av. Principal 456','975478548','j.marcos@gmail.com'),(3,'DNI','78965413','María','Carlos',NULL,'Calle Los Pinos 789','955478548','m.carlos@gmail.com'),(4,'CE','7896541278','Kevin','Carlos',NULL,'Pasaje Las Flores 321','935478548','k.carlos@gmail.com'),(5,'DNI','78965415','Pedro','Carlos',NULL,'Jr. Los Álamos 654','925478548','p.carlos@gmail.com');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comprobante`
--

DROP TABLE IF EXISTS `comprobante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comprobante` (
  `id_comprobante` int NOT NULL AUTO_INCREMENT,
  `fecha_emision` datetime NOT NULL,
  `id_tienda` int NOT NULL,
  `id_cliente` int NOT NULL,
  `nro_transaccion` varchar(50) DEFAULT NULL,
  `monto_total` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_comprobante`),
  UNIQUE KEY `nro_transaccion` (`nro_transaccion`),
  KEY `id_tienda` (`id_tienda`),
  KEY `id_cliente` (`id_cliente`),
  CONSTRAINT `comprobante_ibfk_1` FOREIGN KEY (`id_tienda`) REFERENCES `tienda` (`id_tienda`),
  CONSTRAINT `comprobante_ibfk_2` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comprobante`
--

LOCK TABLES `comprobante` WRITE;
/*!40000 ALTER TABLE `comprobante` DISABLE KEYS */;
INSERT INTO `comprobante` VALUES (1,'2026-05-19 14:30:15',1,1,'TRX001',4.20),(2,'2026-05-19 14:30:16',2,2,'TRX002',50.99),(3,'2026-05-19 14:30:17',3,3,'TRX003',5.30),(4,'2026-05-19 14:30:18',4,4,'TRX004',150.99),(5,'2026-05-19 14:30:19',5,5,'TRX005',15.00);
/*!40000 ALTER TABLE `comprobante` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_comprobante`
--

DROP TABLE IF EXISTS `detalle_comprobante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_comprobante` (
  `id_detalle` int NOT NULL AUTO_INCREMENT,
  `id_comprobante` int NOT NULL,
  `id_producto` int NOT NULL,
  `cantidad` int NOT NULL,
  `fecha_hora` datetime DEFAULT CURRENT_TIMESTAMP,
  `precio_unitario_venta` decimal(10,2) NOT NULL,
  `descuento_aplicado` decimal(10,2) DEFAULT '0.00',
  `importe_total_linea` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_detalle`),
  KEY `id_comprobante` (`id_comprobante`),
  KEY `id_producto` (`id_producto`),
  CONSTRAINT `detalle_comprobante_ibfk_1` FOREIGN KEY (`id_comprobante`) REFERENCES `comprobante` (`id_comprobante`),
  CONSTRAINT `detalle_comprobante_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`),
  CONSTRAINT `detalle_comprobante_chk_1` CHECK ((`cantidad` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_comprobante`
--

LOCK TABLES `detalle_comprobante` WRITE;
/*!40000 ALTER TABLE `detalle_comprobante` DISABLE KEYS */;
INSERT INTO `detalle_comprobante` VALUES (1,1,1,1,'2026-05-22 18:34:48',4.20,0.00,4.20),(2,2,3,1,'2026-05-22 18:34:48',50.99,0.00,50.99),(3,3,2,1,'2026-05-22 18:34:48',5.30,0.00,5.30),(4,4,4,1,'2026-05-22 18:34:48',150.99,0.00,150.99),(5,5,5,2,'2026-05-22 18:34:48',7.50,0.00,15.00);
/*!40000 ALTER TABLE `detalle_comprobante` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `factura`
--

DROP TABLE IF EXISTS `factura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factura` (
  `id_factura` int NOT NULL AUTO_INCREMENT,
  `id_comprobante` int NOT NULL,
  `serie` varchar(10) NOT NULL,
  `correlativo` varchar(20) NOT NULL,
  `ruc_receptor` varchar(20) NOT NULL,
  PRIMARY KEY (`id_factura`),
  UNIQUE KEY `id_comprobante` (`id_comprobante`),
  CONSTRAINT `factura_ibfk_1` FOREIGN KEY (`id_comprobante`) REFERENCES `comprobante` (`id_comprobante`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factura`
--

LOCK TABLES `factura` WRITE;
/*!40000 ALTER TABLE `factura` DISABLE KEYS */;
INSERT INTO `factura` VALUES (1,2,'F001','00000001','78965412444444');
/*!40000 ALTER TABLE `factura` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `id_producto` int NOT NULL AUTO_INCREMENT,
  `codigo_barras` varchar(50) DEFAULT NULL,
  `nombre_producto` varchar(100) NOT NULL,
  `descripcion_larga` text,
  `marca` varchar(50) DEFAULT NULL,
  `modelo` varchar(50) DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock_disponible` int DEFAULT '0',
  `unidad_medida` varchar(20) DEFAULT 'unidad',
  `url_imagen` varchar(255) DEFAULT NULL,
  `activo` tinyint(1) DEFAULT '1',
  `id_categoria` int DEFAULT NULL,
  PRIMARY KEY (`id_producto`),
  UNIQUE KEY `codigo_barras` (`codigo_barras`),
  KEY `id_categoria` (`id_categoria`),
  CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES (1,'789123456001','Leche Gloria','Leche UHT entera 1L','Gloria','UHT',4.20,50,'unidad',NULL,1,1),(2,'789123456002','Leche Gloria Tetra','Leche Tetra Pak 1L','Gloria','TETRA',5.30,100,'unidad',NULL,1,1),(3,'789123456003','Polo Adidas','Polo manga larga deportivo','Adidas','manga larga',50.99,100,'unidad',NULL,1,6),(4,'789123456004','Zapato Bata','Zapato casual Bestir','Bata','bestir',150.99,100,'par',NULL,1,6),(5,'789123456005','Coca Cola','Gaseosa 3L','Coca Cola','original',7.50,150,'unidad',NULL,1,2);
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tienda`
--

DROP TABLE IF EXISTS `tienda`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tienda` (
  `id_tienda` int NOT NULL AUTO_INCREMENT,
  `num_tienda` varchar(10) NOT NULL,
  `nombre_tienda` varchar(100) NOT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `fecha_apertura` date DEFAULT NULL,
  PRIMARY KEY (`id_tienda`),
  UNIQUE KEY `num_tienda` (`num_tienda`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tienda`
--

LOCK TABLES `tienda` WRITE;
/*!40000 ALTER TABLE `tienda` DISABLE KEYS */;
INSERT INTO `tienda` VALUES (1,'T001','Tottus Puruchuco','Carretera Central Km 2','2020-01-15'),(2,'T002','Tottus La Marina','Av. José Pardo 12','2019-06-20'),(3,'T003','Tottus Pucallpa','Jr. José Carlos 12','2021-03-10'),(4,'T004','Tottus Huancayo','Av. Carlos Mariategui','2018-11-05'),(5,'T005','Tottus La Molina','Av. José Alves 12','2022-02-28');
/*!40000 ALTER TABLE `tienda` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-22 18:45:13
