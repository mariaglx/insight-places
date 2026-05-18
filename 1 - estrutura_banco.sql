-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: insight_places
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `alugueis`
--

DROP TABLE IF EXISTS `alugueis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alugueis` (
  `aluguel_id` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `cliente_id` varchar(255) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `hospedagem_id` varchar(255) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `data_inicio` date DEFAULT NULL,
  `data_fim` date DEFAULT NULL,
  `preco_total` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`aluguel_id`),
  KEY `cliente_id` (`cliente_id`),
  KEY `hospedagem_id` (`hospedagem_id`),
  CONSTRAINT `alugueis_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`cliente_id`),
  CONSTRAINT `alugueis_ibfk_2` FOREIGN KEY (`hospedagem_id`) REFERENCES `hospedagens` (`hospedagem_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `avaliacoes`
--

DROP TABLE IF EXISTS `avaliacoes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `avaliacoes` (
  `avaliacao_id` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `cliente_id` varchar(255) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `hospedagem_id` varchar(255) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `nota` int DEFAULT NULL,
  `comentario` text COLLATE utf8mb3_unicode_ci,
  PRIMARY KEY (`avaliacao_id`),
  KEY `cliente_id` (`cliente_id`),
  KEY `hospedagem_id` (`hospedagem_id`),
  CONSTRAINT `avaliacoes_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`cliente_id`),
  CONSTRAINT `avaliacoes_ibfk_2` FOREIGN KEY (`hospedagem_id`) REFERENCES `hospedagens` (`hospedagem_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `cliente_id` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `nome` varchar(255) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `cpf` varchar(14) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `contato` varchar(255) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`cliente_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `enderecos`
--

DROP TABLE IF EXISTS `enderecos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `enderecos` (
  `endereco_id` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `rua` varchar(255) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `numero` int DEFAULT NULL,
  `bairro` varchar(255) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `cidade` varchar(255) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `estado` varchar(2) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `cep` varchar(10) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`endereco_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hospedagens`
--

DROP TABLE IF EXISTS `hospedagens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hospedagens` (
  `hospedagem_id` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `tipo` varchar(50) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `endereco_id` varchar(255) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `proprietario_id` varchar(255) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`hospedagem_id`),
  KEY `endereco_id` (`endereco_id`),
  KEY `proprietario_id` (`proprietario_id`),
  CONSTRAINT `hospedagens_ibfk_1` FOREIGN KEY (`endereco_id`) REFERENCES `enderecos` (`endereco_id`),
  CONSTRAINT `hospedagens_ibfk_2` FOREIGN KEY (`proprietario_id`) REFERENCES `proprietarios` (`proprietario_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `proprietarios`
--

DROP TABLE IF EXISTS `proprietarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proprietarios` (
  `proprietario_id` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `nome` varchar(255) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `cpf_cnpj` varchar(20) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `contato` varchar(255) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`proprietario_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed
