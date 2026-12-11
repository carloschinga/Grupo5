CREATE DATABASE  IF NOT EXISTS `citas_medicas` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `citas_medicas`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: citas_medicas
-- ------------------------------------------------------
-- Server version	26.7.0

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
-- GTID state at the beginning of the backup 
--
--
-- Table structure for table `actividad`
--

DROP TABLE IF EXISTS `actividad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `actividad` (
  `id_actividad` bigint NOT NULL AUTO_INCREMENT,
  `tipo` varchar(30) NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `fecha` datetime NOT NULL,
  `usuario` varchar(100) DEFAULT NULL,
  `rol` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id_actividad`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `actividad`
--

LOCK TABLES `actividad` WRITE;
/*!40000 ALTER TABLE `actividad` DISABLE KEYS */;
INSERT INTO `actividad` VALUES (1,'MEDICO','Nuevo médico registrado: Dr. Carlos Ramos','2026-10-04 23:16:38','admin','ADMIN'),(2,'ESPECIALIDAD','Nueva especialidad registrada: Cardiología','2026-10-04 23:16:38','admin','ADMIN'),(3,'CITA','Nueva cita médica registrada','2026-10-04 23:16:38','paciente01','PACIENTE'),(4,'PAGO','Pago registrado para una cita médica','2026-10-04 23:16:38','secretaria','SECRETARIA'),(5,'MEDICO','Médico eliminado: Dr. Carlos Ruiz','2026-10-05 01:41:46',NULL,NULL),(6,'MEDICO','Nuevo médico registrado: Dr. Ricardo Nuñez','2026-10-05 01:42:42',NULL,NULL),(7,'ESPECIALIDAD','Nueva especialidad registrada: Dermatología','2026-10-05 01:51:34',NULL,NULL),(8,'PACIENTE','Nuevo paciente registrado: Julian Suarez','2026-10-05 01:54:25',NULL,NULL),(9,'CITA','Nueva cita reservada para Julian Suarez con Dr. Juan Perez','2026-10-05 01:58:41',NULL,NULL),(10,'PAGO','Pago registrado para la cita #3 por S/ 60.00','2026-10-05 01:59:15',NULL,NULL),(11,'CITA','Nueva cita reservada para Pedro Ramirez con Dr. Juan Perez','2026-10-05 02:36:14',NULL,NULL),(12,'MEDICO','Nuevo médico registrado: Dr Roberto Echenique','2026-10-05 02:38:33',NULL,NULL),(13,'ESPECIALIDAD','Nueva especialidad registrada: Dermatología','2026-10-05 02:39:04',NULL,NULL),(14,'CITA','Nueva cita reservada para Ana Torres con Dr. Juan Perez','2026-10-05 02:55:17',NULL,NULL),(15,'ESPECIALIDAD','Nueva especialidad registrada: Oftamologia','2026-10-05 02:55:46',NULL,NULL),(16,'ESPECIALIDAD','Especialidad desactivada: Cardiologia','2026-10-05 03:12:02',NULL,NULL),(17,'ESPECIALIDAD','Especialidad desactivada: Pediatria','2026-10-05 03:12:05',NULL,NULL),(18,'ESPECIALIDAD','Nueva especialidad registrada: Neurología','2026-10-05 03:13:33',NULL,NULL),(19,'MEDICO','Nuevo médico registrado: Dr Alan Espejo','2026-10-05 03:14:25',NULL,NULL),(20,'CITA','Nueva cita reservada para Alex Romero con Dr Alan Espejo','2026-10-05 03:16:10',NULL,NULL),(21,'CITA','Nueva cita reservada para Alex Romero con Dr. Pedro Jimenez','2026-10-05 03:16:24',NULL,NULL),(22,'CITA','Nueva cita reservada para Pedro Ramirez con Dr Alan Espejo','2026-10-05 03:19:53',NULL,NULL),(23,'CITA','Nueva cita reservada para Ana Torres con Dr Alan Espejo','2026-10-05 03:23:23',NULL,NULL),(24,'CITA','Nueva cita reservada para Ana Torres con Dr. Juan Perez','2026-10-05 03:24:39',NULL,NULL),(25,'CITA','Nueva cita reservada para Pedro Ramirez con Dr Roberto Echenique','2026-10-05 03:26:05',NULL,NULL),(26,'CITA','Nueva cita reservada para Ana Torres con Dr Alan Espejo','2026-10-05 03:51:59',NULL,NULL),(27,'CITA','Nueva cita reservada para Pedro Ramirez con Dr Alan Espejo','2026-10-05 03:53:00',NULL,NULL),(28,'CITA','Nueva cita reservada para Ana Torres con Dr. Juan Perez','2026-10-05 03:59:04',NULL,NULL),(29,'CITA','Nueva cita reservada para Pedro Ramirez con Dr. Pedro Jimenez','2026-10-05 04:02:19',NULL,NULL),(30,'CITA','Nueva cita reservada para Ana Torres con Dr. Pedro Jimenez','2026-10-05 04:08:51',NULL,NULL),(31,'CITA','Nueva cita reservada para Pedro Ramirez con Dr Alan Espejo','2026-10-05 04:09:42',NULL,NULL),(32,'PACIENTE','Nuevo paciente registrado: Pierina Carreño','2026-10-05 04:11:39',NULL,NULL),(33,'PACIENTE','Nuevo paciente registrado: Enrique Trujillo','2026-10-05 04:12:32',NULL,NULL),(34,'USUARIO','Nuevo usuario registrado: enrique','2026-10-05 04:13:40',NULL,NULL),(35,'USUARIO','Nuevo usuario registrado: pierina','2026-10-05 04:13:44',NULL,NULL),(36,'MEDICO','Nuevo médico registrado: Dr Felipe Diaz','2026-10-05 04:15:42',NULL,NULL),(37,'CITA','Nueva cita reservada para Enrique Trujillo con Dr Felipe Diaz','2026-10-05 04:16:58',NULL,NULL),(38,'PAGO','Pago registrado para la cita #19 por S/ 150.00','2026-10-05 11:37:25',NULL,NULL),(39,'CITA','Nueva cita reservada para Ana Torres con Dr Felipe Diaz','2026-10-05 11:37:25',NULL,NULL),(40,'PAGO','Pago registrado para la cita #19 por S/ 100.00','2026-10-05 11:43:49',NULL,NULL);
/*!40000 ALTER TABLE `actividad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cita`
--

DROP TABLE IF EXISTS `cita`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cita` (
  `id_cita` bigint NOT NULL AUTO_INCREMENT,
  `id_horario` bigint NOT NULL,
  `id_paciente` bigint NOT NULL,
  `fecha_registro` datetime DEFAULT CURRENT_TIMESTAMP,
  `estado` varchar(20) DEFAULT 'CONFIRMADA',
  `monto_total` decimal(10,2) NOT NULL DEFAULT '0.00',
  `monto_pagado` decimal(10,2) NOT NULL DEFAULT '0.00',
  `saldo` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id_cita`),
  UNIQUE KEY `id_horario` (`id_horario`),
  UNIQUE KEY `uk_cita_horario` (`id_horario`),
  KEY `id_paciente` (`id_paciente`),
  CONSTRAINT `cita_ibfk_1` FOREIGN KEY (`id_horario`) REFERENCES `horario` (`id_horario`),
  CONSTRAINT `cita_ibfk_2` FOREIGN KEY (`id_paciente`) REFERENCES `paciente` (`id_paciente`)
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cita`
--

LOCK TABLES `cita` WRITE;
/*!40000 ALTER TABLE `cita` DISABLE KEYS */;
INSERT INTO `cita` VALUES (1,1,1,'2026-09-26 00:17:54','CONFIRMADA',0.00,0.00,0.00),(2,5,2,'2026-09-26 01:11:08','CONFIRMADA',0.00,0.00,0.00),(3,16,4,'2026-10-05 01:58:41','SEPARADA',100.00,60.00,40.00),(4,165,1,'2026-10-05 02:36:14','PENDIENTE_PAGO',100.00,0.00,100.00),(5,40,2,'2026-10-05 02:55:17','PENDIENTE_PAGO',100.00,0.00,100.00),(6,816,3,'2026-10-05 03:16:10','PENDIENTE_PAGO',250.00,0.00,250.00),(7,426,3,'2026-10-05 03:16:24','PENDIENTE_PAGO',200.00,0.00,200.00),(8,817,1,'2026-10-05 03:19:53','PENDIENTE_PAGO',250.00,0.00,250.00),(9,814,2,'2026-10-05 03:23:23','PENDIENTE_PAGO',250.00,0.00,250.00),(10,14,2,'2026-10-05 03:24:39','PENDIENTE_PAGO',100.00,0.00,100.00),(11,666,1,'2026-10-05 03:26:05','PENDIENTE_PAGO',150.00,0.00,150.00),(12,812,2,'2026-10-05 03:51:59','PENDIENTE_PAGO',250.00,0.00,250.00),(13,821,1,'2026-10-05 03:53:00','PENDIENTE_PAGO',250.00,0.00,250.00),(14,20,2,'2026-10-05 03:59:04','PENDIENTE_PAGO',100.00,0.00,100.00),(15,416,1,'2026-10-05 04:02:19','PENDIENTE_PAGO',200.00,0.00,200.00),(16,446,2,'2026-10-05 04:08:51','PENDIENTE_PAGO',200.00,0.00,200.00),(17,809,1,'2026-10-05 04:09:42','PENDIENTE_PAGO',250.00,0.00,250.00),(18,834,6,'2026-10-05 04:16:58','PENDIENTE_PAGO',250.00,0.00,250.00),(19,828,2,'2026-10-05 11:37:25','CONFIRMADA',250.00,250.00,0.00);
/*!40000 ALTER TABLE `cita` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `disponibilidad_medico`
--

DROP TABLE IF EXISTS `disponibilidad_medico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `disponibilidad_medico` (
  `id_disponibilidad` bigint NOT NULL AUTO_INCREMENT,
  `id_medico` bigint NOT NULL,
  `dia_semana` varchar(15) NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_disponibilidad`),
  UNIQUE KEY `uk_disponibilidad_medico` (`id_medico`,`dia_semana`,`hora_inicio`,`hora_fin`),
  CONSTRAINT `fk_disponibilidad_medico` FOREIGN KEY (`id_medico`) REFERENCES `medico` (`id_medico`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `disponibilidad_medico`
--

LOCK TABLES `disponibilidad_medico` WRITE;
/*!40000 ALTER TABLE `disponibilidad_medico` DISABLE KEYS */;
INSERT INTO `disponibilidad_medico` VALUES (1,1,'LUNES','08:00:00','12:00:00',1),(2,1,'MIERCOLES','15:00:00','18:00:00',1),(3,1,'VIERNES','08:00:00','12:00:00',1),(4,5,'SABADO','10:00:00','10:40:00',1),(5,5,'SABADO','13:00:00','13:30:00',1);
/*!40000 ALTER TABLE `disponibilidad_medico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `especialidad`
--

DROP TABLE IF EXISTS `especialidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `especialidad` (
  `id_especialidad` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `estado` tinyint(1) DEFAULT '1',
  `tiempo_atencion_minutos` int NOT NULL DEFAULT '30',
  `costo_consulta` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id_especialidad`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `especialidad`
--

LOCK TABLES `especialidad` WRITE;
/*!40000 ALTER TABLE `especialidad` DISABLE KEYS */;
INSERT INTO `especialidad` VALUES (1,'Medicina General',1,30,100.00),(2,'Cardiologia',0,30,0.00),(3,'Pediatria',0,30,0.00),(4,'Oftamologia',1,30,200.00),(5,'Dermatología',1,30,150.00),(6,'Neurología',1,60,250.00);
/*!40000 ALTER TABLE `especialidad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `felicitacion`
--

DROP TABLE IF EXISTS `felicitacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `felicitacion` (
  `id_felicitacion` bigint NOT NULL AUTO_INCREMENT,
  `experiencia` varchar(500) NOT NULL,
  `area` varchar(100) NOT NULL,
  `personal` varchar(120) DEFAULT NULL,
  `paciente` varchar(150) NOT NULL,
  `puntuacion` int NOT NULL,
  `fecha_registro` datetime NOT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_felicitacion`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `felicitacion`
--

LOCK TABLES `felicitacion` WRITE;
/*!40000 ALTER TABLE `felicitacion` DISABLE KEYS */;
INSERT INTO `felicitacion` VALUES (1,'Me ayudó a recuperar la vision. Me devolvió la vida.','Oftamologia','Dr. House','Pedro Ramirez',5,'2026-10-05 01:32:24',1);
/*!40000 ALTER TABLE `felicitacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `horario`
--

DROP TABLE IF EXISTS `horario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `horario` (
  `id_horario` bigint NOT NULL AUTO_INCREMENT,
  `id_medico` bigint NOT NULL,
  `fecha` date NOT NULL,
  `hora` time NOT NULL,
  `estado` varchar(20) DEFAULT 'DISPONIBLE',
  `hora_fin` time DEFAULT NULL,
  `dia_semana` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`id_horario`),
  UNIQUE KEY `id_medico` (`id_medico`,`fecha`,`hora`),
  CONSTRAINT `horario_ibfk_1` FOREIGN KEY (`id_medico`) REFERENCES `medico` (`id_medico`)
) ENGINE=InnoDB AUTO_INCREMENT=873 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `horario`
--

LOCK TABLES `horario` WRITE;
/*!40000 ALTER TABLE `horario` DISABLE KEYS */;
INSERT INTO `horario` VALUES (1,1,'2026-09-30','10:00:00','RESERVADO',NULL,NULL),(2,1,'2026-09-30','11:00:00','DISPONIBLE',NULL,NULL),(3,2,'2026-09-30','10:00:00','DISPONIBLE',NULL,NULL),(4,4,'2026-10-30','12:00:00','DISPONIBLE',NULL,NULL),(5,4,'2026-11-15','09:00:00','RESERVADO',NULL,NULL),(6,1,'2026-10-05','08:00:00','DISPONIBLE','08:30:00','LUNES'),(14,1,'2026-10-07','15:00:00','RESERVADO','15:30:00','MIERCOLES'),(16,1,'2026-10-07','16:00:00','RESERVADO','16:30:00','MIERCOLES'),(20,1,'2026-10-09','08:00:00','RESERVADO','08:30:00','VIERNES'),(28,1,'2026-10-12','08:00:00','DISPONIBLE','08:30:00','LUNES'),(38,1,'2026-10-05','15:00:00','DISPONIBLE','15:30:00','LUNES'),(40,1,'2026-10-05','16:00:00','RESERVADO','16:30:00','LUNES'),(48,1,'2026-10-06','08:00:00','DISPONIBLE','08:30:00','MARTES'),(58,1,'2026-10-06','15:00:00','DISPONIBLE','15:30:00','MARTES'),(68,1,'2026-10-07','08:00:00','DISPONIBLE','08:30:00','MIERCOLES'),(82,1,'2026-10-08','08:00:00','DISPONIBLE','08:30:00','JUEVES'),(92,1,'2026-10-08','15:00:00','DISPONIBLE','15:30:00','JUEVES'),(104,1,'2026-10-09','15:00:00','DISPONIBLE','15:30:00','VIERNES'),(114,1,'2026-10-10','08:00:00','DISPONIBLE','08:30:00','SABADO'),(124,1,'2026-10-10','15:00:00','DISPONIBLE','15:30:00','SABADO'),(134,1,'2026-10-11','08:00:00','DISPONIBLE','08:30:00','DOMINGO'),(144,1,'2026-10-11','15:00:00','DISPONIBLE','15:30:00','DOMINGO'),(156,1,'2026-10-12','15:00:00','DISPONIBLE','15:30:00','LUNES'),(165,1,'2026-10-12','19:30:00','RESERVADO','20:00:00','LUNES'),(166,2,'2026-10-05','08:00:00','DISPONIBLE','08:30:00','LUNES'),(176,2,'2026-10-05','15:00:00','DISPONIBLE','15:30:00','LUNES'),(186,2,'2026-10-06','08:00:00','DISPONIBLE','08:30:00','MARTES'),(196,2,'2026-10-06','15:00:00','DISPONIBLE','15:30:00','MARTES'),(206,2,'2026-10-07','08:00:00','DISPONIBLE','08:30:00','MIERCOLES'),(216,2,'2026-10-07','15:00:00','DISPONIBLE','15:30:00','MIERCOLES'),(226,2,'2026-10-08','08:00:00','DISPONIBLE','08:30:00','JUEVES'),(236,2,'2026-10-08','15:00:00','DISPONIBLE','15:30:00','JUEVES'),(246,2,'2026-10-09','08:00:00','DISPONIBLE','08:30:00','VIERNES'),(256,2,'2026-10-09','15:00:00','DISPONIBLE','15:30:00','VIERNES'),(266,2,'2026-10-10','08:00:00','DISPONIBLE','08:30:00','SABADO'),(276,2,'2026-10-10','15:00:00','DISPONIBLE','15:30:00','SABADO'),(286,2,'2026-10-11','08:00:00','DISPONIBLE','08:30:00','DOMINGO'),(296,2,'2026-10-11','15:00:00','DISPONIBLE','15:30:00','DOMINGO'),(306,2,'2026-10-12','08:00:00','DISPONIBLE','08:30:00','LUNES'),(316,2,'2026-10-12','15:00:00','DISPONIBLE','15:30:00','LUNES'),(326,4,'2026-10-05','08:00:00','DISPONIBLE','08:30:00','LUNES'),(336,4,'2026-10-05','15:00:00','DISPONIBLE','15:30:00','LUNES'),(346,4,'2026-10-06','08:00:00','DISPONIBLE','08:30:00','MARTES'),(356,4,'2026-10-06','15:00:00','DISPONIBLE','15:30:00','MARTES'),(366,4,'2026-10-07','08:00:00','DISPONIBLE','08:30:00','MIERCOLES'),(376,4,'2026-10-07','15:00:00','DISPONIBLE','15:30:00','MIERCOLES'),(386,4,'2026-10-08','08:00:00','DISPONIBLE','08:30:00','JUEVES'),(396,4,'2026-10-08','15:00:00','DISPONIBLE','15:30:00','JUEVES'),(406,4,'2026-10-09','08:00:00','DISPONIBLE','08:30:00','VIERNES'),(416,4,'2026-10-09','15:00:00','RESERVADO','15:30:00','VIERNES'),(426,4,'2026-10-10','08:00:00','RESERVADO','08:30:00','SABADO'),(436,4,'2026-10-10','15:00:00','DISPONIBLE','15:30:00','SABADO'),(446,4,'2026-10-11','08:00:00','RESERVADO','08:30:00','DOMINGO'),(456,4,'2026-10-11','15:00:00','DISPONIBLE','15:30:00','DOMINGO'),(466,4,'2026-10-12','08:00:00','DISPONIBLE','08:30:00','LUNES'),(476,4,'2026-10-12','15:00:00','DISPONIBLE','15:30:00','LUNES'),(486,5,'2026-10-05','08:00:00','DISPONIBLE','08:30:00','LUNES'),(496,5,'2026-10-05','15:00:00','DISPONIBLE','15:30:00','LUNES'),(506,5,'2026-10-06','08:00:00','DISPONIBLE','08:30:00','MARTES'),(516,5,'2026-10-06','15:00:00','DISPONIBLE','15:30:00','MARTES'),(526,5,'2026-10-07','08:00:00','DISPONIBLE','08:30:00','MIERCOLES'),(536,5,'2026-10-07','15:00:00','DISPONIBLE','15:30:00','MIERCOLES'),(546,5,'2026-10-08','08:00:00','DISPONIBLE','08:30:00','JUEVES'),(556,5,'2026-10-08','15:00:00','DISPONIBLE','15:30:00','JUEVES'),(566,5,'2026-10-09','08:00:00','DISPONIBLE','08:30:00','VIERNES'),(576,5,'2026-10-09','15:00:00','DISPONIBLE','15:30:00','VIERNES'),(586,5,'2026-10-10','08:00:00','DISPONIBLE','08:30:00','SABADO'),(596,5,'2026-10-10','15:00:00','DISPONIBLE','15:30:00','SABADO'),(606,5,'2026-10-11','08:00:00','DISPONIBLE','08:30:00','DOMINGO'),(616,5,'2026-10-11','15:00:00','DISPONIBLE','15:30:00','DOMINGO'),(626,5,'2026-10-12','08:00:00','DISPONIBLE','08:30:00','LUNES'),(636,5,'2026-10-12','15:00:00','DISPONIBLE','15:30:00','LUNES'),(646,6,'2026-10-05','08:00:00','DISPONIBLE','08:30:00','LUNES'),(656,6,'2026-10-05','15:00:00','DISPONIBLE','15:30:00','LUNES'),(666,6,'2026-10-06','08:00:00','RESERVADO','08:30:00','MARTES'),(676,6,'2026-10-06','15:00:00','DISPONIBLE','15:30:00','MARTES'),(686,6,'2026-10-07','08:00:00','DISPONIBLE','08:30:00','MIERCOLES'),(696,6,'2026-10-07','15:00:00','DISPONIBLE','15:30:00','MIERCOLES'),(706,6,'2026-10-08','08:00:00','DISPONIBLE','08:30:00','JUEVES'),(716,6,'2026-10-08','15:00:00','DISPONIBLE','15:30:00','JUEVES'),(726,6,'2026-10-09','08:00:00','DISPONIBLE','08:30:00','VIERNES'),(736,6,'2026-10-09','15:00:00','DISPONIBLE','15:30:00','VIERNES'),(746,6,'2026-10-10','08:00:00','DISPONIBLE','08:30:00','SABADO'),(756,6,'2026-10-10','15:00:00','DISPONIBLE','15:30:00','SABADO'),(766,6,'2026-10-11','08:00:00','DISPONIBLE','08:30:00','DOMINGO'),(776,6,'2026-10-11','15:00:00','DISPONIBLE','15:30:00','DOMINGO'),(786,6,'2026-10-12','08:00:00','DISPONIBLE','08:30:00','LUNES'),(796,6,'2026-10-12','15:00:00','DISPONIBLE','15:30:00','LUNES'),(806,7,'2026-10-05','08:00:00','DISPONIBLE','09:00:00','LUNES'),(807,7,'2026-10-05','15:00:00','DISPONIBLE','16:00:00','LUNES'),(808,7,'2026-10-06','08:00:00','DISPONIBLE','09:00:00','MARTES'),(809,7,'2026-10-06','15:00:00','RESERVADO','16:00:00','MARTES'),(810,7,'2026-10-07','08:00:00','DISPONIBLE','09:00:00','MIERCOLES'),(811,7,'2026-10-07','15:00:00','DISPONIBLE','16:00:00','MIERCOLES'),(812,7,'2026-10-08','08:00:00','RESERVADO','09:00:00','JUEVES'),(813,7,'2026-10-08','15:00:00','DISPONIBLE','16:00:00','JUEVES'),(814,7,'2026-10-09','08:00:00','RESERVADO','09:00:00','VIERNES'),(815,7,'2026-10-09','15:00:00','DISPONIBLE','16:00:00','VIERNES'),(816,7,'2026-10-10','08:00:00','RESERVADO','09:00:00','SABADO'),(817,7,'2026-10-10','15:00:00','RESERVADO','16:00:00','SABADO'),(818,7,'2026-10-11','08:00:00','DISPONIBLE','09:00:00','DOMINGO'),(819,7,'2026-10-11','15:00:00','DISPONIBLE','16:00:00','DOMINGO'),(820,7,'2026-10-12','08:00:00','DISPONIBLE','09:00:00','LUNES'),(821,7,'2026-10-12','15:00:00','RESERVADO','16:00:00','LUNES'),(822,8,'2026-10-05','08:00:00','DISPONIBLE','09:00:00','LUNES'),(823,8,'2026-10-05','15:00:00','DISPONIBLE','16:00:00','LUNES'),(824,8,'2026-10-06','08:00:00','DISPONIBLE','09:00:00','MARTES'),(825,8,'2026-10-06','15:00:00','DISPONIBLE','16:00:00','MARTES'),(826,8,'2026-10-07','08:00:00','DISPONIBLE','09:00:00','MIERCOLES'),(827,8,'2026-10-07','15:00:00','DISPONIBLE','16:00:00','MIERCOLES'),(828,8,'2026-10-08','08:00:00','RESERVADO','09:00:00','JUEVES'),(829,8,'2026-10-08','15:00:00','DISPONIBLE','16:00:00','JUEVES'),(830,8,'2026-10-09','08:00:00','DISPONIBLE','09:00:00','VIERNES'),(831,8,'2026-10-09','15:00:00','DISPONIBLE','16:00:00','VIERNES'),(832,8,'2026-10-10','08:00:00','DISPONIBLE','09:00:00','SABADO'),(833,8,'2026-10-10','15:00:00','DISPONIBLE','16:00:00','SABADO'),(834,8,'2026-10-11','08:00:00','RESERVADO','09:00:00','DOMINGO'),(835,8,'2026-10-11','15:00:00','DISPONIBLE','16:00:00','DOMINGO'),(836,8,'2026-10-12','08:00:00','DISPONIBLE','09:00:00','LUNES'),(837,8,'2026-10-12','15:00:00','DISPONIBLE','16:00:00','LUNES');
/*!40000 ALTER TABLE `horario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medico`
--

DROP TABLE IF EXISTS `medico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medico` (
  `id_medico` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `cmp` varchar(20) DEFAULT NULL,
  `id_especialidad` bigint DEFAULT NULL,
  `estado` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_medico`),
  KEY `id_especialidad` (`id_especialidad`),
  CONSTRAINT `medico_ibfk_1` FOREIGN KEY (`id_especialidad`) REFERENCES `especialidad` (`id_especialidad`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medico`
--

LOCK TABLES `medico` WRITE;
/*!40000 ALTER TABLE `medico` DISABLE KEYS */;
INSERT INTO `medico` VALUES (1,'Dr. Juan Perez','CMP001',1,1),(2,'Dra. Maria Lopez','CMP002',2,1),(4,'Dr. Pedro Jimenez','CMP004',4,1),(5,'Dr. Ricardo Nuñez','555',3,1),(6,'Dr Roberto Echenique','333',5,1),(7,'Dr Alan Espejo','353',6,1),(8,'Dr Felipe Diaz','545',6,1);
/*!40000 ALTER TABLE `medico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `paciente`
--

DROP TABLE IF EXISTS `paciente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `paciente` (
  `id_paciente` bigint NOT NULL AUTO_INCREMENT,
  `dni` varchar(8) DEFAULT NULL,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_paciente`),
  UNIQUE KEY `dni` (`dni`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `paciente`
--


LOCK TABLES `paciente` WRITE;
/*!40000 ALTER TABLE `paciente` DISABLE KEYS */;

INSERT INTO `paciente`
(`id_paciente`, `dni`, `nombre`, `telefono`, `correo`)
VALUES
    (1,'12345678','Pedro Ramirez','999111222','pedro@gmail.com'),
    (2,'87654321','Ana Torres','999333444','ana@gmail.com'),
    (3,'34211492','Alex Romero','981435720','alex@gmail.com'),
    (4,'63249122','Julian Suarez','9842453421','jualianS@gmail.com'),
    (5,'23415234','Pierina Carreño','9927835235','pierinaC@gmai.com'),
    (6,'29378528','Enrique Trujillo','98232344','EnriqueT@gmail.com');

/*!40000 ALTER TABLE `paciente` ENABLE KEYS */;
UNLOCK TABLES;


--
-- Table structure for table `politica_clinica`
--

DROP TABLE IF EXISTS `politica_clinica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `politica_clinica` (
  `id_politica` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `dias_anticipacion` int NOT NULL DEFAULT '7',
  `hora_inicio_manana` time NOT NULL,
  `hora_fin_manana` time NOT NULL,
  `hora_inicio_tarde` time NOT NULL,
  `hora_fin_tarde` time NOT NULL,
  `porcentaje_pago_minimo` decimal(5,2) NOT NULL DEFAULT '60.00',
  `horas_limite_cancelacion` int NOT NULL DEFAULT '24',
  `estado` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_politica`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `politica_clinica`
--

LOCK TABLES `politica_clinica` WRITE;
/*!40000 ALTER TABLE `politica_clinica` DISABLE KEYS */;
INSERT INTO `politica_clinica` VALUES (1,'Política general de citas',7,'08:00:00','13:00:00','15:00:00','20:00:00',60.00,24,1);
/*!40000 ALTER TABLE `politica_clinica` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recibo`
--

DROP TABLE IF EXISTS `recibo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recibo` (
  `id_recibo` bigint NOT NULL AUTO_INCREMENT,
  `id_cita` bigint NOT NULL,
  `fecha_emision` datetime NOT NULL,
  `monto_total` decimal(8,2) NOT NULL,
  `monto_pagado` decimal(8,2) NOT NULL,
  `saldo` decimal(8,2) NOT NULL,
  `porcentaje_pagado` decimal(5,2) NOT NULL,
  `metodo_pago` varchar(30) DEFAULT NULL,
  `numero_operacion` varchar(3) NOT NULL,
  `estado` varchar(20) NOT NULL,
  PRIMARY KEY (`id_recibo`),
  UNIQUE KEY `id_cita` (`id_cita`),
  CONSTRAINT `fk_recibo_cita` FOREIGN KEY (`id_cita`) REFERENCES `cita` (`id_cita`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recibo`
--

LOCK TABLES `recibo` WRITE;
/*!40000 ALTER TABLE `recibo` DISABLE KEYS */;
INSERT INTO `recibo` VALUES (1,3,'2026-10-05 01:59:15',100.00,60.00,40.00,60.00,'YAPE','OP-','PARCIAL'),(2,19,'2026-10-05 11:43:49',250.00,250.00,0.00,100.00,'EFECTIVO','334','PAGADO');
/*!40000 ALTER TABLE `recibo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id_usuario` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `rol` varchar(20) DEFAULT NULL,
  `estado` tinyint(1) DEFAULT '1',
  `id_paciente` bigint DEFAULT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `username` (`username`),
  KEY `fk_usuario_paciente` (`id_paciente`),
  CONSTRAINT `fk_usuario_paciente` FOREIGN KEY (`id_paciente`) REFERENCES `paciente` (`id_paciente`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'admin','4321','Administrador','ADMIN',1,NULL),(2,'pedro123','pedrito','Pedro Ramirez','PACIENTE',1,1),(3,'ana2026','anita','Ana Torres','PACIENTE',1,2),(4,'secretaria1','1234','Secretaria Principal','SECRETARIA',1,NULL),(5,'albert','albert123','Albert','SECRETARIA',1,NULL),(6,'enrique','enrique123','Enrique Trujillo','PACIENTE',1,6),(7,'pierina','pierina123','Pierina Carreño','PACIENTE',1,5);
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-03 20:25:21
