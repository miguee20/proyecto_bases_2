/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.6.2-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: fragancia
-- ------------------------------------------------------
-- Server version	11.6.2-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `bitacora`
--

DROP TABLE IF EXISTS `bitacora`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `bitacora` (
  `id_bitacora` int(11) NOT NULL AUTO_INCREMENT,
  `fecha_hora` datetime DEFAULT current_timestamp(),
  `tipo_operacion` varchar(20) NOT NULL,
  `tabla_afectada` varchar(50) NOT NULL,
  `id_registro_afectado` int(11) DEFAULT NULL,
  `datos_anteriores` text DEFAULT NULL,
  `datos_nuevos` text DEFAULT NULL,
  `usuario` varchar(100) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  PRIMARY KEY (`id_bitacora`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bitacora`
--

LOCK TABLES `bitacora` WRITE;
/*!40000 ALTER TABLE `bitacora` DISABLE KEYS */;
INSERT INTO `bitacora` VALUES
(1,'2025-08-23 22:27:56','BACKUP','sistema',NULL,NULL,NULL,'Sistema','Restauración exitosa: C:\\Users\\migue\\OneDrive\\Escritorio\\proyecto_bases_localhost\\proyecto_bases\\backups\\backup-completo-2025-08-24T04-08-07-555Z.sql'),
(2,'2025-08-24 17:01:02','BACKUP','sistema',NULL,NULL,NULL,'Sistema','Backup completo exitoso: backup-completo-2025-08-24T23-01-01-974Z.sql'),
(4,'2025-08-24 21:22:32','BACKUP','sistema',NULL,NULL,NULL,'Sistema','Backup completo exitoso: backup-completo-2025-08-25T03-22-32-212Z.sql'),
(5,'2025-08-28 12:23:30','BACKUP','sistema',NULL,NULL,NULL,'Sistema','Backup incremental exitoso: backup-incremental-2025-08-28T18-23-30-576Z.sql');
/*!40000 ALTER TABLE `bitacora` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bitacora_transacciones_ventas`
--

DROP TABLE IF EXISTS `bitacora_transacciones_ventas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `bitacora_transacciones_ventas` (
  `id_bitacora_venta` int(11) NOT NULL AUTO_INCREMENT,
  `fecha_hora` datetime DEFAULT current_timestamp(),
  `tipo_operacion` varchar(20) NOT NULL,
  `id_venta` int(11) DEFAULT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `descripcion` text NOT NULL,
  `estado` varchar(20) NOT NULL,
  `detalles` text DEFAULT NULL,
  PRIMARY KEY (`id_bitacora_venta`)
) ENGINE=InnoDB AUTO_INCREMENT=60 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bitacora_transacciones_ventas`
--

LOCK TABLES `bitacora_transacciones_ventas` WRITE;
/*!40000 ALTER TABLE `bitacora_transacciones_ventas` DISABLE KEYS */;
INSERT INTO `bitacora_transacciones_ventas` VALUES
(11,'2025-08-24 19:28:48','BEGIN',NULL,NULL,'Inicio de transacción de venta','en_proceso','{\"id_cliente\":\"6\",\"productos\":[{\"id_producto\":1,\"cantidad\":1,\"precio_unitario\":180}],\"total\":180}'),
(12,'2025-08-24 19:28:48','INSERT',25,NULL,'Encabezado de venta #25 creado','en_proceso',NULL),
(13,'2025-08-24 19:28:48','INSERT_DETALLE',25,NULL,'Producto 1 agregado a venta #25','en_proceso','{\"id_producto\":1,\"cantidad\":1,\"precio\":180}'),
(14,'2025-08-24 19:28:48','COMMIT',25,NULL,'Venta #25 procesada exitosamente - TRANSACCIÓN COMPLETADA','completada','{\"total\":180,\"cantidad_productos\":1}'),
(15,'2025-08-24 19:47:50','BEGIN',NULL,NULL,'Inicio de transacción de venta','en_proceso','{\"id_cliente\":\"6\",\"productos\":[{\"id_producto\":1,\"cantidad\":1,\"precio_unitario\":180}],\"total\":180}'),
(16,'2025-08-24 19:59:39','BEGIN',NULL,NULL,'Inicio de transacción de venta','en_proceso','{\"id_cliente\":\"6\",\"productos\":[{\"id_producto\":1,\"cantidad\":1,\"precio_unitario\":180}],\"total\":180}'),
(17,'2025-08-24 19:59:39','INSERT',26,NULL,'Encabezado de venta #26 creado','en_proceso',NULL),
(18,'2025-08-24 19:59:39','INSERT_DETALLE',26,NULL,'Producto 1 agregado a venta #26','en_proceso','{\"id_producto\":1,\"cantidad\":1,\"precio\":180}'),
(19,'2025-08-24 19:59:39','COMMIT',26,NULL,'Venta #26 procesada exitosamente - TRANSACCIÓN COMPLETADA','completada','{\"total\":180,\"cantidad_productos\":1}'),
(20,'2025-08-24 20:07:04','BEGIN',NULL,NULL,'Inicio de transacción de venta','en_proceso','{\"id_cliente\":\"1\",\"productos\":[{\"id_producto\":17,\"cantidad\":11,\"precio_unitario\":123}],\"total\":1353}'),
(21,'2025-08-24 20:07:04','INSERT',27,NULL,'Encabezado de venta #27 creado','en_proceso',NULL),
(22,'2025-08-24 20:07:04','INSERT_DETALLE',27,NULL,'Producto 17 agregado a venta #27','en_proceso','{\"id_producto\":17,\"cantidad\":11,\"precio\":123}'),
(23,'2025-08-24 20:07:04','COMMIT',27,NULL,'Venta #27 procesada exitosamente - TRANSACCIÓN COMPLETADA','completada','{\"total\":1353,\"cantidad_productos\":1}'),
(24,'2025-08-24 20:16:14','BEGIN',NULL,NULL,'Inicio de transacción de venta','en_proceso','{\"id_cliente\":\"6\",\"productos\":[{\"id_producto\":26,\"cantidad\":2,\"precio_unitario\":500}],\"total\":1000}'),
(25,'2025-08-24 20:16:14','INSERT',28,NULL,'Encabezado de venta #28 creado','en_proceso',NULL),
(26,'2025-08-24 20:16:14','INSERT_DETALLE',28,NULL,'Producto 26 agregado a venta #28','en_proceso','{\"id_producto\":26,\"cantidad\":2,\"precio\":500}'),
(27,'2025-08-24 20:16:14','COMMIT',28,NULL,'Venta #28 procesada exitosamente - TRANSACCIÓN COMPLETADA','completada','{\"total\":1000,\"cantidad_productos\":1}'),
(28,'2025-08-24 20:21:10','BEGIN',NULL,NULL,'Inicio de transacción de venta','en_proceso','{\"id_cliente\":\"1\",\"productos\":[{\"id_producto\":1,\"cantidad\":2,\"precio_unitario\":180}],\"total\":360}'),
(29,'2025-08-24 20:21:10','INSERT',29,NULL,'Encabezado de venta #29 creado','en_proceso',NULL),
(30,'2025-08-24 20:21:10','INSERT_DETALLE',29,NULL,'Producto 1 agregado a venta #29','en_proceso','{\"id_producto\":1,\"cantidad\":2,\"precio\":180}'),
(31,'2025-08-24 20:21:10','COMMIT',29,NULL,'Venta #29 procesada exitosamente - TRANSACCIÓN COMPLETADA','completada','{\"total\":360,\"cantidad_productos\":1}'),
(32,'2025-08-24 20:23:21','BEGIN',NULL,NULL,'Inicio de transacción de venta','en_proceso','{\"id_cliente\":\"1\",\"productos\":[{\"id_producto\":1,\"cantidad\":1,\"precio_unitario\":180}],\"total\":180}'),
(33,'2025-08-24 20:23:21','INSERT',30,NULL,'Encabezado de venta #30 creado','en_proceso',NULL),
(34,'2025-08-24 20:23:21','INSERT_DETALLE',30,NULL,'Producto 1 agregado a venta #30','en_proceso','{\"id_producto\":1,\"cantidad\":1,\"precio\":180}'),
(35,'2025-08-24 20:23:21','COMMIT',30,NULL,'Venta #30 procesada exitosamente - TRANSACCIÓN COMPLETADA','completada','{\"total\":180,\"cantidad_productos\":1}'),
(36,'2025-08-24 22:10:44','BEGIN',NULL,NULL,'Inicio de transacción de venta','en_proceso','{\"id_cliente\":\"3\",\"productos\":[{\"id_producto\":1,\"cantidad\":1,\"precio_unitario\":180}],\"total\":180}'),
(37,'2025-08-24 22:10:44','INSERT',31,NULL,'Encabezado de venta #31 creado','en_proceso',NULL),
(38,'2025-08-24 22:10:44','INSERT_DETALLE',31,NULL,'Producto 1 agregado a venta #31','en_proceso','{\"id_producto\":1,\"cantidad\":1,\"precio\":180}'),
(39,'2025-08-24 22:10:44','COMMIT',31,NULL,'Venta #31 procesada exitosamente - TRANSACCIÓN COMPLETADA','completada','{\"total\":180,\"cantidad_productos\":1}'),
(40,'2025-08-25 08:53:40','BEGIN',NULL,NULL,'Inicio de transacción de venta','en_proceso','{\"id_cliente\":\"1\",\"productos\":[{\"id_producto\":1,\"cantidad\":2,\"precio_unitario\":180}],\"total\":360}'),
(41,'2025-08-25 08:53:40','INSERT',32,NULL,'Encabezado de venta #32 creado','en_proceso',NULL),
(42,'2025-08-25 08:53:40','INSERT_DETALLE',32,NULL,'Producto 1 agregado a venta #32','en_proceso','{\"id_producto\":1,\"cantidad\":2,\"precio\":180}'),
(43,'2025-08-25 08:53:40','COMMIT',32,NULL,'Venta #32 procesada exitosamente - TRANSACCIÓN COMPLETADA','completada','{\"total\":360,\"cantidad_productos\":1}'),
(45,'2025-08-25 08:58:44','ROLLBACK',NULL,NULL,'Error en transacción de venta: Out of range value for column \'total\' at row 1 - TRANSACCIÓN CANCELADA','fallo','{\"error\":\"Out of range value for column \'total\' at row 1\"}'),
(46,'2025-08-27 11:39:06','BEGIN',NULL,NULL,'Inicio de transacción de venta','en_proceso','{\"id_cliente\":\"6\",\"productos\":[{\"id_producto\":19,\"cantidad\":1,\"precio_unitario\":123}],\"total\":123}'),
(47,'2025-08-27 11:39:06','INSERT',33,NULL,'Encabezado de venta #33 creado','en_proceso',NULL),
(48,'2025-08-27 11:39:06','INSERT_DETALLE',33,NULL,'Producto 19 agregado a venta #33','en_proceso','{\"id_producto\":19,\"cantidad\":1,\"precio\":123}'),
(49,'2025-08-27 11:39:06','COMMIT',33,NULL,'Venta #33 procesada exitosamente - TRANSACCIÓN COMPLETADA','completada','{\"total\":123,\"cantidad_productos\":1}'),
(50,'2025-08-28 13:05:18','BEGIN',NULL,NULL,'Inicio de transacción de venta','en_proceso','{\"id_cliente\":\"6\",\"productos\":[{\"id_producto\":1,\"cantidad\":1,\"precio_unitario\":180}],\"total\":180}'),
(51,'2025-08-28 13:05:18','INSERT',34,NULL,'Encabezado de venta #34 creado','en_proceso',NULL),
(52,'2025-08-28 13:05:18','INSERT_DETALLE',34,NULL,'Producto 1 agregado a venta #34','en_proceso','{\"id_producto\":1,\"cantidad\":1,\"precio\":180}'),
(53,'2025-08-28 13:05:18','COMMIT',34,NULL,'Venta #34 procesada exitosamente - TRANSACCIÓN COMPLETADA','completada','{\"total\":180,\"cantidad_productos\":1}'),
(55,'2025-08-28 13:05:55','ROLLBACK',NULL,NULL,'Error en transacción de venta: Out of range value for column \'total\' at row 1 - TRANSACCIÓN CANCELADA','fallo','{\"error\":\"Out of range value for column \'total\' at row 1\"}'),
(56,'2025-08-28 13:08:19','BEGIN',NULL,NULL,'Inicio de transacción de venta','en_proceso','{\"id_cliente\":\"6\",\"productos\":[{\"id_producto\":17,\"cantidad\":1,\"precio_unitario\":123}],\"total\":123}'),
(57,'2025-08-28 13:08:19','INSERT',35,NULL,'Encabezado de venta #35 creado','en_proceso',NULL),
(58,'2025-08-28 13:08:19','INSERT_DETALLE',35,NULL,'Producto 17 agregado a venta #35','en_proceso','{\"id_producto\":17,\"cantidad\":1,\"precio\":123}'),
(59,'2025-08-28 13:08:19','COMMIT',35,NULL,'Venta #35 procesada exitosamente - TRANSACCIÓN COMPLETADA','completada','{\"total\":123,\"cantidad_productos\":1}');
/*!40000 ALTER TABLE `bitacora_transacciones_ventas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria_producto`
--

DROP TABLE IF EXISTS `categoria_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `categoria_producto` (
  `id_categoria` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria_producto`
--

LOCK TABLES `categoria_producto` WRITE;
/*!40000 ALTER TABLE `categoria_producto` DISABLE KEYS */;
INSERT INTO `categoria_producto` VALUES
(1,'Fragancias'),
(2,'Cosméticos');
/*!40000 ALTER TABLE `categoria_producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cliente` (
  `id_cliente` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `nit` varchar(10) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `nit` (`nit`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES
(1,'Juan','Pérez','1234567890','123456789','juan@correo.com','Avenida pruebaaa'),
(3,'asdashjdhjagsd','oadlaosdlaosdl','1236128763','123123123','prueba@asdasd','asdasd'),
(4,'pruebaaaa','asdasd','213123','123123','123123@sdad','asdasd'),
(5,'Miguel','Salguero','0000000','121312312','migue@correo','ciudad'),
(6,'PRUEBA','CLIENTE','1010101010','0101010101','prueba@correo.com','por ahi por su casa');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `compra`
--

DROP TABLE IF EXISTS `compra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `compra` (
  `id_compra` int(11) NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `producto` varchar(100) NOT NULL,
  `proveedor` varchar(100) NOT NULL,
  `cantidad` int(11) NOT NULL,
  PRIMARY KEY (`id_compra`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `compra`
--

LOCK TABLES `compra` WRITE;
/*!40000 ALTER TABLE `compra` DISABLE KEYS */;
INSERT INTO `compra` VALUES
(3,'2025-05-05','asdasd','213',213),
(4,'2025-05-24','a','a',55),
(5,'2025-08-24','COMPRA PRUEBA','aaaaa',13),
(6,'2025-08-24','q','q',1);
/*!40000 ALTER TABLE `compra` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comprobante`
--

DROP TABLE IF EXISTS `comprobante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `comprobante` (
  `id_comprobante` int(11) NOT NULL AUTO_INCREMENT,
  `tipo` enum('Factura','Recibo') NOT NULL,
  `fecha` date NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `id_venta` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_comprobante`),
  KEY `id_venta` (`id_venta`),
  CONSTRAINT `comprobante_ibfk_1` FOREIGN KEY (`id_venta`) REFERENCES `venta` (`id_venta`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comprobante`
--

LOCK TABLES `comprobante` WRITE;
/*!40000 ALTER TABLE `comprobante` DISABLE KEYS */;
/*!40000 ALTER TABLE `comprobante` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_compra`
--

DROP TABLE IF EXISTS `detalle_compra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `detalle_compra` (
  `id_detalle_compra` int(11) NOT NULL AUTO_INCREMENT,
  `id_compra` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_detalle_compra`),
  KEY `id_compra` (`id_compra`),
  KEY `id_producto` (`id_producto`),
  CONSTRAINT `detalle_compra_ibfk_1` FOREIGN KEY (`id_compra`) REFERENCES `compra` (`id_compra`),
  CONSTRAINT `detalle_compra_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_compra`
--

LOCK TABLES `detalle_compra` WRITE;
/*!40000 ALTER TABLE `detalle_compra` DISABLE KEYS */;
/*!40000 ALTER TABLE `detalle_compra` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_venta`
--

DROP TABLE IF EXISTS `detalle_venta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `detalle_venta` (
  `id_detalle_venta` int(11) NOT NULL AUTO_INCREMENT,
  `id_venta` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `cantidad_devuelta` int(11) DEFAULT 0,
  PRIMARY KEY (`id_detalle_venta`),
  KEY `id_producto` (`id_producto`),
  KEY `detalle_venta_ibfk_1` (`id_venta`),
  CONSTRAINT `detalle_venta_ibfk_1` FOREIGN KEY (`id_venta`) REFERENCES `venta` (`id_venta`) ON DELETE CASCADE,
  CONSTRAINT `detalle_venta_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_venta`
--

LOCK TABLES `detalle_venta` WRITE;
/*!40000 ALTER TABLE `detalle_venta` DISABLE KEYS */;
INSERT INTO `detalle_venta` VALUES
(4,18,1,1,180.00,180.00,0),
(5,19,6,132,213.00,28116.00,0),
(7,24,6,1,213.00,213.00,0),
(8,25,1,1,180.00,180.00,0),
(9,26,1,1,180.00,180.00,0),
(10,27,17,11,123.00,1353.00,0),
(11,28,26,2,500.00,1000.00,0),
(12,29,1,2,180.00,360.00,0),
(14,31,1,1,180.00,180.00,0),
(15,32,1,2,180.00,360.00,0),
(16,33,19,1,123.00,123.00,0),
(17,34,1,1,180.00,180.00,0),
(18,35,17,1,123.00,123.00,0);
/*!40000 ALTER TABLE `detalle_venta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empleado`
--

DROP TABLE IF EXISTS `empleado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `empleado` (
  `id_empleado` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `dpi` varchar(13) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `id_sucursal` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_empleado`),
  UNIQUE KEY `dpi` (`dpi`),
  KEY `id_sucursal` (`id_sucursal`),
  CONSTRAINT `empleado_ibfk_1` FOREIGN KEY (`id_sucursal`) REFERENCES `sucursal` (`id_sucursal`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empleado`
--

LOCK TABLES `empleado` WRITE;
/*!40000 ALTER TABLE `empleado` DISABLE KEYS */;
INSERT INTO `empleado` VALUES
(1,'Juan Manuel','Sandoval','1234567890123','3000-0000','carlos@correo.com',1),
(2,'Maria','Ramirez','9876543210987','4000-0000','maria@correo.com',2),
(3,'Miguel','Salguero','4567890123456','5000-1234','miguel@correo.com',1);
/*!40000 ALTER TABLE `empleado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `historial_stock`
--

DROP TABLE IF EXISTS `historial_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `historial_stock` (
  `id_stock` int(11) NOT NULL AUTO_INCREMENT,
  `id_producto` int(11) DEFAULT NULL,
  `fecha` datetime NOT NULL DEFAULT current_timestamp(),
  `tipo_movimiento` varchar(50) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `id_compra` int(11) DEFAULT NULL,
  `id_venta` int(11) DEFAULT NULL,
  `id_empleado` int(11) DEFAULT NULL,
  `id_sucursal` int(11) DEFAULT NULL,
  `observaciones` text DEFAULT NULL,
  PRIMARY KEY (`id_stock`),
  KEY `id_producto` (`id_producto`),
  KEY `id_compra` (`id_compra`),
  KEY `id_venta` (`id_venta`),
  KEY `id_empleado` (`id_empleado`),
  KEY `id_sucursal` (`id_sucursal`),
  CONSTRAINT `historial_stock_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`),
  CONSTRAINT `historial_stock_ibfk_2` FOREIGN KEY (`id_compra`) REFERENCES `compra` (`id_compra`),
  CONSTRAINT `historial_stock_ibfk_3` FOREIGN KEY (`id_venta`) REFERENCES `venta` (`id_venta`),
  CONSTRAINT `historial_stock_ibfk_4` FOREIGN KEY (`id_empleado`) REFERENCES `empleado` (`id_empleado`),
  CONSTRAINT `historial_stock_ibfk_5` FOREIGN KEY (`id_sucursal`) REFERENCES `sucursal` (`id_sucursal`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historial_stock`
--

LOCK TABLES `historial_stock` WRITE;
/*!40000 ALTER TABLE `historial_stock` DISABLE KEYS */;
INSERT INTO `historial_stock` VALUES
(1,20,'2025-05-20 00:00:00','Entrada',10,NULL,NULL,NULL,NULL,'Registro inicial del producto'),
(2,20,'2025-05-20 00:00:00','Entrada',5,NULL,NULL,NULL,NULL,'Modificación manual del stock'),
(3,21,'2025-05-20 00:00:00','Entrada',0,NULL,NULL,NULL,NULL,'Registro inicial del producto'),
(4,22,'2025-05-20 00:00:00','Entrada',55,NULL,NULL,NULL,NULL,'Registro inicial del producto'),
(5,22,'2025-05-20 00:00:00','Entrada',2,NULL,NULL,NULL,NULL,'Modificación manual del stock'),
(6,22,'2025-05-21 00:00:00','Entrada',33,NULL,NULL,NULL,NULL,'Modificación manual del stock'),
(7,20,'2025-05-21 00:00:00','Entrada',15,NULL,NULL,NULL,NULL,'Modificación manual del stock'),
(8,20,'2025-05-21 00:00:00','Salida',-29,NULL,NULL,NULL,NULL,'Modificación manual del stock'),
(9,23,'2025-05-21 00:00:00','Entrada',20,NULL,NULL,NULL,NULL,'Registro inicial del producto'),
(10,23,'2025-05-21 00:00:00','Entrada',20,NULL,NULL,NULL,NULL,'Modificación manual del stock'),
(11,23,'2025-05-22 00:00:00','Entrada',9960,NULL,NULL,NULL,NULL,'Modificación manual del stock'),
(12,21,'2025-05-23 00:00:00','Entrada',44,NULL,NULL,NULL,NULL,'Modificación manual del stock'),
(13,24,'2025-05-23 00:00:00','Entrada',561651,NULL,NULL,NULL,NULL,'Registro inicial del producto'),
(14,24,'2025-05-23 00:00:00','Salida',-561601,NULL,NULL,NULL,NULL,'Modificación manual del stock'),
(15,22,'2025-05-23 00:00:00','Salida',-80,NULL,NULL,NULL,NULL,'Modificación manual del stock'),
(16,25,'2025-05-23 02:35:32','Entrada',10,NULL,NULL,NULL,NULL,'Registro inicial del producto'),
(17,25,'2025-05-23 02:36:39','Salida',-5,NULL,NULL,NULL,NULL,'Modificación manual del stock'),
(18,23,'2025-05-23 11:32:10','Salida',-1000,NULL,NULL,NULL,NULL,'Modificación manual del stock'),
(19,25,'2025-05-23 12:36:54','Entrada',5,NULL,NULL,NULL,NULL,'Modificación manual del stock'),
(20,26,'2025-08-22 11:04:16','Entrada',10,NULL,NULL,NULL,NULL,'Registro inicial del producto'),
(21,6,'2025-08-23 20:59:13','Entrada',2,NULL,NULL,NULL,NULL,'Modificación manual del stock'),
(22,1,'2025-08-24 17:23:50','Salida',-1,NULL,NULL,NULL,NULL,'Modificación manual del stock'),
(23,1,'2025-08-24 00:00:00','Salida',1,NULL,NULL,NULL,NULL,'Venta'),
(24,19,'2025-08-24 17:28:33','Salida',-11,NULL,NULL,NULL,NULL,'Modificación manual del stock'),
(25,19,'2025-08-24 00:00:00','Salida',11,NULL,NULL,NULL,NULL,'Venta'),
(26,1,'2025-08-24 19:11:50','Salida',-1,NULL,NULL,NULL,NULL,'Modificación manual del stock'),
(27,6,'2025-08-24 19:14:07','Salida',-1,NULL,NULL,NULL,NULL,'Modificación manual del stock'),
(28,1,'2025-08-24 20:23:21','VENTA_REGISTRADA',1,NULL,NULL,NULL,NULL,'Venta #30 (registro sin afectar stock)'),
(29,1,'2025-08-24 22:10:44','VENTA_REGISTRADA',1,NULL,NULL,NULL,NULL,'Venta #31 (registro sin afectar stock)'),
(30,1,'2025-08-25 08:53:40','VENTA_REGISTRADA',2,NULL,NULL,NULL,NULL,'Venta #32 (registro sin afectar stock)'),
(31,6,'2025-08-25 12:07:00','Entrada',26,NULL,NULL,NULL,NULL,'Modificación manual del stock'),
(32,19,'2025-08-27 11:39:06','VENTA_REGISTRADA',1,NULL,NULL,NULL,NULL,'Venta #33 (registro sin afectar stock)'),
(33,1,'2025-08-28 13:05:18','VENTA_REGISTRADA',1,NULL,NULL,NULL,NULL,'Venta #34 (registro sin afectar stock)'),
(34,17,'2025-08-28 13:08:19','VENTA_REGISTRADA',1,NULL,NULL,NULL,NULL,'Venta #35 (registro sin afectar stock)');
/*!40000 ALTER TABLE `historial_stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `metodo_pago`
--

DROP TABLE IF EXISTS `metodo_pago`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `metodo_pago` (
  `id_metodo_pago` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_metodo_pago`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `metodo_pago`
--

LOCK TABLES `metodo_pago` WRITE;
/*!40000 ALTER TABLE `metodo_pago` DISABLE KEYS */;
INSERT INTO `metodo_pago` VALUES
(1,'Tarjeta de Crédito','Método de pago mediante tarjeta de crédito'),
(2,'Efectivo','Método de pago en efectivo'),
(3,'Transferencia','Método de pago mediante transferencia bancaria');
/*!40000 ALTER TABLE `metodo_pago` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `producto` (
  `id_producto` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL,
  `id_categoria` int(11) DEFAULT NULL,
  `id_proveedor` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_producto`),
  KEY `id_categoria` (`id_categoria`),
  KEY `id_proveedor` (`id_proveedor`),
  CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categoria_producto` (`id_categoria`),
  CONSTRAINT `producto_ibfk_2` FOREIGN KEY (`id_proveedor`) REFERENCES `proveedor` (`id_proveedor`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES
(1,'PRUEBAAAAAAA','Aroma intenso y duradero',180.00,210,NULL,NULL),
(6,'producto prueba','asd',213.00,150,NULL,NULL),
(17,'a','a',123.00,1,NULL,NULL),
(19,'PRUEBA','AAA',123.00,112,NULL,NULL),
(20,'Prueba Trigger','Producto para probar trigger',99.00,1,NULL,NULL),
(21,'a','as',554654.00,44,NULL,NULL),
(22,'PRUEBA 2 TRIGGER','hola',555.00,10,NULL,NULL),
(23,'Colonia One  Million ','perfume',250.00,9000,NULL,NULL),
(24,'A','A',10.00,50,NULL,NULL),
(25,'PRUEBA TRIGGER','esto es una prueba del trigger para ver si jala',10.00,10,NULL,NULL),
(26,'212','1.2 litros',500.00,10,NULL,NULL);
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER tr_insert_historial_stock
AFTER INSERT ON producto
FOR EACH ROW
BEGIN
  INSERT INTO historial_stock (
    id_producto,
    cantidad,
    fecha,
    tipo_movimiento,
    observaciones
  )
  VALUES (
    NEW.id_producto,
    NEW.stock,
    NOW(),
    'Entrada',
    'Registro inicial del producto'
  );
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
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER tr_update_historial_stock
AFTER UPDATE ON producto
FOR EACH ROW
BEGIN
  IF OLD.stock <> NEW.stock THEN
    INSERT INTO historial_stock (
      id_producto,
      cantidad,
      fecha,
      tipo_movimiento,
      observaciones
    )
    VALUES (
      NEW.id_producto,
      NEW.stock - OLD.stock,
      NOW(),
      IF(NEW.stock > OLD.stock, 'Entrada', 'Salida'),
      'Modificación manual del stock'
    );
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `proveedor`
--

DROP TABLE IF EXISTS `proveedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `proveedor` (
  `id_proveedor` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `contacto` varchar(100) DEFAULT NULL,
  `direccion` text NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_proveedor`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedor`
--

LOCK TABLES `proveedor` WRITE;
/*!40000 ALTER TABLE `proveedor` DISABLE KEYS */;
INSERT INTO `proveedor` VALUES
(15,'prove','Miguel','Zona 100','55555555','proveedora@correo.com'),
(19,'ññ','ñ','Calle 5, Zona 4','ññ','proveedora@correo.com'),
(20,'ññ','ñ','Calle 5, Zona 4','ññ','proveedora@correo.com'),
(21,'Proveedor prueba','1','Zona 100','123','asd@aq'),
(22,'qwer','qwer','qwe','1111','proveedora@correo.com');
/*!40000 ALTER TABLE `proveedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol`
--

DROP TABLE IF EXISTS `rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rol` (
  `id_rol` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol`
--

LOCK TABLES `rol` WRITE;
/*!40000 ALTER TABLE `rol` DISABLE KEYS */;
INSERT INTO `rol` VALUES
(1,'admin'),
(2,'vendedor');
/*!40000 ALTER TABLE `rol` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sucursal`
--

DROP TABLE IF EXISTS `sucursal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sucursal` (
  `id_sucursal` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `direccion` text NOT NULL,
  `telefono` varchar(20) NOT NULL,
  PRIMARY KEY (`id_sucursal`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sucursal`
--

LOCK TABLES `sucursal` WRITE;
/*!40000 ALTER TABLE `sucursal` DISABLE KEYS */;
INSERT INTO `sucursal` VALUES
(1,'Sucursal Centro','Av. Reforma, Zona 9, Ciudad','2222-2222'),
(2,'Sucursal Norte','Zona 18, Ciudad','2333-3333');
/*!40000 ALTER TABLE `sucursal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `usuario` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_usuario` varchar(50) NOT NULL,
  `contraseña` varchar(255) NOT NULL,
  `id_rol` int(11) DEFAULT NULL,
  `id_empleado` int(11) DEFAULT NULL,
  `estado` enum('activo','inactivo') NOT NULL DEFAULT 'activo',
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `nombre_usuario` (`nombre_usuario`),
  KEY `id_rol` (`id_rol`),
  KEY `id_empleado` (`id_empleado`),
  CONSTRAINT `usuario_ibfk_1` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`),
  CONSTRAINT `usuario_ibfk_2` FOREIGN KEY (`id_empleado`) REFERENCES `empleado` (`id_empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES
(1,'admin','$2b$10$86wtlPwxtB0giVOPrVKWNunA9POKnpK/74xd0M6RIp57qpf8oqY7W',1,1,'activo'),
(4,'PRUEBAVENTA','$2b$10$Ak/.vr3o/VhcOEEH6Bw6Yu/PwtH/QlwjfjYNSEFkCEskQBoEfmDrm',2,1,'activo'),
(7,'miguel','$2b$10$abYsu6gAuWNEZgI8ocae9.BWKj3ZBlywscLHgw03RpnXn2MTg3CeS',2,3,'activo');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `venta`
--

DROP TABLE IF EXISTS `venta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `venta` (
  `id_venta` int(11) NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `id_cliente` int(11) DEFAULT NULL,
  `id_empleado` int(11) DEFAULT NULL,
  `id_sucursal` int(11) DEFAULT NULL,
  `id_metodo_pago` int(11) DEFAULT NULL,
  `estado` varchar(50) DEFAULT 'completada',
  `id_producto` int(11) DEFAULT NULL,
  `cantidad` int(11) DEFAULT NULL,
  `precio_unitario` decimal(10,2) DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  `cantidad_devuelta` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_venta`),
  KEY `id_empleado` (`id_empleado`),
  KEY `id_sucursal` (`id_sucursal`),
  KEY `id_metodo_pago` (`id_metodo_pago`),
  KEY `venta_ibfk_1` (`id_cliente`),
  KEY `venta_ibfk_5` (`id_producto`),
  CONSTRAINT `venta_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`) ON DELETE CASCADE,
  CONSTRAINT `venta_ibfk_2` FOREIGN KEY (`id_empleado`) REFERENCES `empleado` (`id_empleado`),
  CONSTRAINT `venta_ibfk_3` FOREIGN KEY (`id_sucursal`) REFERENCES `sucursal` (`id_sucursal`),
  CONSTRAINT `venta_ibfk_4` FOREIGN KEY (`id_metodo_pago`) REFERENCES `metodo_pago` (`id_metodo_pago`),
  CONSTRAINT `venta_ibfk_5` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venta`
--

LOCK TABLES `venta` WRITE;
/*!40000 ALTER TABLE `venta` DISABLE KEYS */;
INSERT INTO `venta` VALUES
(7,'2025-02-01',8000.00,1,1,1,1,'completada',NULL,NULL,NULL,NULL,NULL),
(9,'2025-04-02',1000.00,1,1,1,1,'completada',NULL,NULL,NULL,NULL,NULL),
(11,'2025-04-02',500.00,1,1,1,1,'completada',NULL,NULL,NULL,NULL,NULL),
(13,'2025-05-23',1065.00,5,1,1,1,'completada',6,5,213.00,1065.00,0),
(14,'2025-05-23',861.00,5,1,1,1,'completada',17,7,123.00,861.00,0),
(15,'2025-05-23',861.00,5,1,1,1,'completada',19,7,123.00,861.00,0),
(16,'2025-05-23',123.00,1,1,1,1,'completada',17,1,123.00,123.00,0),
(17,'2025-05-23',123.00,1,1,1,1,'completada',17,1,123.00,123.00,0),
(18,'2025-08-23',180.00,1,1,1,1,'completada',NULL,NULL,NULL,NULL,NULL),
(19,'2025-08-23',28116.00,1,1,1,1,'completada',NULL,NULL,NULL,NULL,NULL),
(20,'2025-08-23',180000.00,1,1,1,1,'completada',1,1000,180.00,180000.00,0),
(21,'2025-08-24',180.00,1,1,1,1,'completada',1,1,180.00,180.00,0),
(24,'2025-08-24',213.00,6,1,1,1,'completada',NULL,NULL,NULL,NULL,NULL),
(25,'2025-08-24',180.00,6,1,1,1,'completada',NULL,NULL,NULL,NULL,NULL),
(26,'2025-08-24',180.00,6,1,1,1,'completada',NULL,NULL,NULL,NULL,NULL),
(27,'2025-08-24',1353.00,1,1,1,1,'completada',NULL,NULL,NULL,NULL,NULL),
(28,'2025-08-24',1000.00,6,1,1,1,'completada',NULL,NULL,NULL,NULL,NULL),
(29,'2025-08-24',360.00,1,1,1,1,'completada',NULL,NULL,NULL,NULL,NULL),
(31,'2025-08-24',180.00,3,1,1,1,'completada',NULL,NULL,NULL,NULL,NULL),
(32,'2025-08-25',360.00,1,1,1,1,'completada',NULL,NULL,NULL,NULL,NULL),
(33,'2025-08-27',123.00,6,1,1,1,'completada',NULL,NULL,NULL,NULL,NULL),
(34,'2025-08-28',180.00,6,1,1,1,'completada',NULL,NULL,NULL,NULL,NULL),
(35,'2025-08-28',123.00,6,1,1,1,'completada',NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `venta` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2025-08-28 13:16:45
