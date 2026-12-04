-- SWGP-ECOLIMP: estructura completa
-- Fuente: main @ 220af7173979ed0f726b3dfd7ee0b37fae3a227a
-- MySQL 8.4.3; solo estructura; 46 tablas; sin datos ni cuentas.
-- Importar exclusivamente en una base NUEVA y VACIA seleccionada por el cliente.
-- No contiene CREATE DATABASE, USE ni DROP TABLE. No ejecutar luego migrate sobre este esquema sin establecer una linea base.


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorias` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `codigo` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categorias_nombre_unique` (`nombre`),
  UNIQUE KEY `categorias_codigo_unique` (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `correo` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mercado` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `puesto_referencia` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `distrito` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `version` bigint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `clientes_documento_unique` (`documento`),
  KEY `clientes_estado_nombre_index` (`estado`,`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `insumos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `codigo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `categoria` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unidad_medida` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cantidad_actual` decimal(14,3) NOT NULL DEFAULT '0.000',
  `stock_minimo` decimal(14,3) NOT NULL DEFAULT '10.000',
  `estado` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `insumos_codigo_unique` (`codigo`),
  KEY `insumos_categoria_estado_index` (`categoria`,`estado`),
  CONSTRAINT `insumos_saldo_no_negativo` CHECK ((`cantidad_actual` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permisos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `es_sistema` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permisos_nombre_unique` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `es_sistema` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_nombre_unique` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `codigo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `categoria_id` bigint unsigned NOT NULL,
  `nombre` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `marca` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `imagen_referencia` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `version` bigint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `productos_codigo_unique` (`codigo`),
  KEY `productos_categoria_id_foreign` (`categoria_id`),
  KEY `productos_nombre_index` (`nombre`),
  KEY `productos_marca_index` (`marca`),
  KEY `productos_estado_index` (`estado`),
  CONSTRAINT `productos_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol_permiso` (
  `rol_id` bigint unsigned NOT NULL,
  `permiso_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  UNIQUE KEY `rol_permiso_rol_id_permiso_id_unique` (`rol_id`,`permiso_id`),
  KEY `rol_permiso_permiso_id_foreign` (`permiso_id`),
  CONSTRAINT `rol_permiso_permiso_id_foreign` FOREIGN KEY (`permiso_id`) REFERENCES `permisos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `rol_permiso_rol_id_foreign` FOREIGN KEY (`rol_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `debe_cambiar_password` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_role_id_foreign` (`role_id`),
  CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auditoria` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `usuario_id` bigint unsigned NOT NULL,
  `accion` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `entidad` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `entidad_id` bigint unsigned NOT NULL,
  `detalle` json NOT NULL,
  `ip` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL,
  PRIMARY KEY (`id`),
  KEY `auditoria_usuario_id_foreign` (`usuario_id`),
  KEY `auditoria_entidad_entidad_id_index` (`entidad`,`entidad_id`),
  KEY `auditoria_accion_index` (`accion`),
  KEY `auditoria_created_at_index` (`created_at`),
  CONSTRAINT `auditoria_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `cliente_id` bigint unsigned NOT NULL,
  `usuario_id` bigint unsigned NOT NULL,
  `fecha_pedido` date NOT NULL,
  `fecha_entrega` date NOT NULL,
  `condicion_pago` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'contado',
  `estado` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'registrado',
  `total` decimal(12,2) NOT NULL DEFAULT '0.00',
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  `cliente_nombre` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cliente_documento` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cliente_telefono` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cliente_mercado` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cliente_puesto_referencia` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cliente_distrito` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cliente_direccion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `procesado_por_id` bigint unsigned DEFAULT NULL,
  `procesado_en` timestamp NULL DEFAULT NULL,
  `preparacion_iniciada_por_id` bigint unsigned DEFAULT NULL,
  `preparacion_iniciada_en` timestamp NULL DEFAULT NULL,
  `preparacion_finalizada_por_id` bigint unsigned DEFAULT NULL,
  `preparacion_finalizada_en` timestamp NULL DEFAULT NULL,
  `despachado_por_id` bigint unsigned DEFAULT NULL,
  `despachado_en` timestamp NULL DEFAULT NULL,
  `observacion_despacho` text COLLATE utf8mb4_unicode_ci,
  `entregado_por_id` bigint unsigned DEFAULT NULL,
  `entregado_en` timestamp NULL DEFAULT NULL,
  `observacion_entrega` text COLLATE utf8mb4_unicode_ci,
  `version` bigint unsigned NOT NULL DEFAULT '0',
  `modelo_comercial` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pedidos_cliente_id_foreign` (`cliente_id`),
  KEY `pedidos_usuario_id_foreign` (`usuario_id`),
  KEY `pedidos_estado_fecha_entrega_index` (`estado`,`fecha_entrega`),
  KEY `pedidos_procesado_por_id_hist` (`procesado_por_id`),
  KEY `pedidos_preparacion_iniciada_por_id_hist` (`preparacion_iniciada_por_id`),
  KEY `pedidos_preparacion_finalizada_por_id_hist` (`preparacion_finalizada_por_id`),
  KEY `pedidos_despachado_por_id_hist` (`despachado_por_id`),
  KEY `pedidos_entregado_por_id_hist` (`entregado_por_id`),
  CONSTRAINT `pedidos_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `pedidos_despachado_por_id_hist` FOREIGN KEY (`despachado_por_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `pedidos_entregado_por_id_hist` FOREIGN KEY (`entregado_por_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `pedidos_preparacion_finalizada_por_id_hist` FOREIGN KEY (`preparacion_finalizada_por_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `pedidos_preparacion_iniciada_por_id_hist` FOREIGN KEY (`preparacion_iniciada_por_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `pedidos_procesado_por_id_hist` FOREIGN KEY (`procesado_por_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `pedidos_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `solicitudes_idempotentes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `usuario_id` bigint unsigned NOT NULL,
  `token` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `huella` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `operacion` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `redireccion` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `solicitudes_idempotentes_usuario_id_token_unique` (`usuario_id`,`token`),
  CONSTRAINT `solicitudes_idempotentes_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `variantes_producto` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `producto_id` bigint unsigned NOT NULL,
  `tipo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `variantes_producto_producto_id_tipo_valor_unique` (`producto_id`,`tipo`,`valor`),
  KEY `variantes_producto_estado_index` (`estado`),
  CONSTRAINT `variantes_producto_producto_id_hist` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incidencias_entrega` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `pedido_id` bigint unsigned NOT NULL,
  `version` int unsigned NOT NULL DEFAULT '0',
  `estado_revision` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pendiente',
  `resolucion` text COLLATE utf8mb4_unicode_ci,
  `resuelto_por_id` bigint unsigned DEFAULT NULL,
  `resuelto_en` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `incidencias_entrega_pedido_id_unique` (`pedido_id`),
  KEY `incidencias_entrega_resuelto_por_id_foreign` (`resuelto_por_id`),
  CONSTRAINT `incidencias_entrega_pedido_id_foreign` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `incidencias_entrega_resuelto_por_id_foreign` FOREIGN KEY (`resuelto_por_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_estados_historial` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `pedido_id` bigint unsigned NOT NULL,
  `usuario_id` bigint unsigned NOT NULL,
  `estado_anterior` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado_nuevo` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `motivo` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `pedido_estados_historial_usuario_id_foreign` (`usuario_id`),
  KEY `pedido_estados_historial_pedido_id_created_at_index` (`pedido_id`,`created_at`),
  CONSTRAINT `pedido_estados_historial_pedido_id_hist` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `pedido_estados_historial_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_versiones` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `pedido_id` bigint unsigned NOT NULL,
  `usuario_id` bigint unsigned NOT NULL,
  `numero` int unsigned NOT NULL,
  `motivo` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `datos` json NOT NULL,
  `created_at` timestamp NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pedido_versiones_pedido_id_numero_unique` (`pedido_id`,`numero`),
  UNIQUE KEY `version_pedido_identidad_unica` (`id`,`pedido_id`),
  KEY `pedido_versiones_usuario_id_foreign` (`usuario_id`),
  CONSTRAINT `pedido_versiones_pedido_id_foreign` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `pedido_versiones_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `pedido_versiones_inmutable_update` BEFORE UPDATE ON `pedido_versiones` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La versión histórica del pedido es inmutable' */;;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `pedido_versiones_inmutable_delete` BEFORE DELETE ON `pedido_versiones` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La versión histórica del pedido es inmutable' */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `presentaciones_producto` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `producto_id` bigint unsigned NOT NULL,
  `variante_producto_id` bigint unsigned DEFAULT NULL,
  `codigo_sku` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_envase` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contenido` decimal(10,2) NOT NULL,
  `unidad_medida` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_empaque` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unidades_por_empaque` int unsigned DEFAULT NULL,
  `venta_por_unidad` tinyint(1) NOT NULL DEFAULT '1',
  `venta_por_empaque` tinyint(1) NOT NULL DEFAULT '0',
  `precio_unitario` decimal(10,2) DEFAULT NULL,
  `precio_empaque` decimal(10,2) DEFAULT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `presentaciones_producto_codigo_sku_unique` (`codigo_sku`),
  KEY `presentaciones_producto_producto_id_estado_index` (`producto_id`,`estado`),
  KEY `presentaciones_producto_variante_producto_id_index` (`variante_producto_id`),
  CONSTRAINT `presentaciones_producto_producto_id_hist` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `presentaciones_producto_variante_producto_id_hist` FOREIGN KEY (`variante_producto_id`) REFERENCES `variantes_producto` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `configuraciones_envasado` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `presentacion_producto_id` bigint unsigned NOT NULL,
  `nombre` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT '1',
  `version` bigint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `configuracion_presentacion_nombre_unico` (`presentacion_producto_id`,`nombre`),
  CONSTRAINT `configuraciones_envasado_presentacion_producto_id_foreign` FOREIGN KEY (`presentacion_producto_id`) REFERENCES `presentaciones_producto` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `entregas_pedido` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `incidencia_id` bigint unsigned NOT NULL,
  `usuario_id` bigint unsigned NOT NULL,
  `tipo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'resultado',
  `ocurrido_en` timestamp NOT NULL,
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `entregas_pedido_incidencia_id_foreign` (`incidencia_id`),
  KEY `entregas_pedido_usuario_id_foreign` (`usuario_id`),
  CONSTRAINT `entregas_pedido_incidencia_id_foreign` FOREIGN KEY (`incidencia_id`) REFERENCES `incidencias_entrega` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `entregas_pedido_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incidencia_entrega_eventos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `incidencia_id` bigint unsigned NOT NULL,
  `usuario_id` bigint unsigned NOT NULL,
  `tipo` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `motivo` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `datos` json NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `incidencia_entrega_eventos_usuario_id_foreign` (`usuario_id`),
  KEY `incidencia_entrega_eventos_incidencia_id_tipo_index` (`incidencia_id`,`tipo`),
  CONSTRAINT `incidencia_entrega_eventos_incidencia_id_foreign` FOREIGN KEY (`incidencia_id`) REFERENCES `incidencias_entrega` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `incidencia_entrega_eventos_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventarios` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `presentacion_producto_id` bigint unsigned NOT NULL,
  `cantidad_actual` int unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `stock_minimo` int unsigned NOT NULL DEFAULT '10',
  PRIMARY KEY (`id`),
  UNIQUE KEY `inventarios_presentacion_producto_id_unique` (`presentacion_producto_id`),
  CONSTRAINT `inventarios_presentacion_producto_id_foreign` FOREIGN KEY (`presentacion_producto_id`) REFERENCES `presentaciones_producto` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `inventarios_saldo_no_negativo` CHECK ((`cantidad_actual` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_agrupaciones` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `pedido_version_id` bigint unsigned NOT NULL,
  `pedido_id` bigint unsigned NOT NULL,
  `numero` int unsigned NOT NULL,
  `capacidad` int unsigned NOT NULL,
  `identidad` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pedido_agrupaciones_pedido_version_id_numero_unique` (`pedido_version_id`,`numero`),
  UNIQUE KEY `version_agrupacion_identidad_unica` (`pedido_version_id`,`identidad`),
  UNIQUE KEY `agrupacion_pedido_identidad_unica` (`id`,`pedido_id`,`identidad`),
  KEY `pedido_agrupaciones_pedido_id_foreign` (`pedido_id`),
  KEY `agrupacion_version_pedido_fk` (`pedido_version_id`,`pedido_id`),
  CONSTRAINT `agrupacion_version_pedido_fk` FOREIGN KEY (`pedido_version_id`, `pedido_id`) REFERENCES `pedido_versiones` (`id`, `pedido_id`) ON DELETE RESTRICT,
  CONSTRAINT `pedido_agrupaciones_pedido_id_foreign` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `pedido_agrupaciones_pedido_version_id_foreign` FOREIGN KEY (`pedido_version_id`) REFERENCES `pedido_versiones` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `pedido_agrupaciones_inmutable_update` BEFORE UPDATE ON `pedido_agrupaciones` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La versión histórica del pedido es inmutable' */;;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `pedido_agrupaciones_inmutable_delete` BEFORE DELETE ON `pedido_agrupaciones` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La versión histórica del pedido es inmutable' */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_despachos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `pedido_id` bigint unsigned NOT NULL,
  `usuario_id` bigint unsigned NOT NULL,
  `version_comercial` int unsigned NOT NULL,
  `operacion` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `huella` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `distribucion` json NOT NULL,
  `motivo` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `despacho_pedido_identidad_unica` (`id`,`pedido_id`),
  UNIQUE KEY `pedido_despachos_operacion_unique` (`operacion`),
  KEY `pedido_despachos_usuario_id_foreign` (`usuario_id`),
  KEY `despacho_version_comercial_fk` (`pedido_id`,`version_comercial`),
  CONSTRAINT `despacho_version_comercial_fk` FOREIGN KEY (`pedido_id`, `version_comercial`) REFERENCES `pedido_versiones` (`pedido_id`, `numero`) ON DELETE RESTRICT,
  CONSTRAINT `pedido_despachos_pedido_id_foreign` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `pedido_despachos_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `pedido_despachos_inmutable_update` BEFORE UPDATE ON `pedido_despachos` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El hecho físico registrado es inmutable' */;;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `pedido_despachos_inmutable_delete` BEFORE DELETE ON `pedido_despachos` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El hecho físico registrado es inmutable' */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_detalles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `pedido_id` bigint unsigned NOT NULL,
  `presentacion_producto_id` bigint unsigned DEFAULT NULL,
  `codigo_sku` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion_producto` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `modalidad` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cantidad` int unsigned NOT NULL,
  `precio_unitario` decimal(12,2) NOT NULL,
  `importe` decimal(12,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `unidades_por_empaque` int unsigned DEFAULT NULL,
  `tipo_linea` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'normal',
  `retirado_en` timestamp NULL DEFAULT NULL,
  `cantidad_espera` int unsigned NOT NULL DEFAULT '0',
  `cantidad_fisica_ajustada` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pedido_detalles_pedido_id_hist` (`pedido_id`),
  KEY `pedido_detalles_presentacion_producto_id_hist` (`presentacion_producto_id`),
  CONSTRAINT `pedido_detalles_pedido_id_hist` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `pedido_detalles_presentacion_producto_id_hist` FOREIGN KEY (`presentacion_producto_id`) REFERENCES `presentaciones_producto` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `detalle_fisico_unidades_inmutable_update` BEFORE UPDATE ON `pedido_detalles` FOR EACH ROW BEGIN IF EXISTS (SELECT 1 FROM pedido_despacho_lineas WHERE detalle_fisico_id = OLD.id) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El detalle despachado es inmutable'; END IF; END */;;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `detalle_fisico_unidades_inmutable_delete` BEFORE DELETE ON `pedido_detalles` FOR EACH ROW BEGIN IF EXISTS (SELECT 1 FROM pedido_despacho_lineas WHERE detalle_fisico_id = OLD.id) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El detalle despachado es inmutable'; END IF; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `retornos_pedido` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `incidencia_id` bigint unsigned NOT NULL,
  `usuario_id` bigint unsigned NOT NULL,
  `ocurrido_en` timestamp NOT NULL,
  `observaciones` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `retornos_pedido_incidencia_id_foreign` (`incidencia_id`),
  KEY `retornos_pedido_usuario_id_foreign` (`usuario_id`),
  CONSTRAINT `retornos_pedido_incidencia_id_foreign` FOREIGN KEY (`incidencia_id`) REFERENCES `incidencias_entrega` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `retornos_pedido_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `envasados` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `numero` char(26) COLLATE utf8mb4_unicode_ci NOT NULL,
  `presentacion_producto_id` bigint unsigned NOT NULL,
  `configuracion_envasado_id` bigint unsigned DEFAULT NULL,
  `pedido_id` bigint unsigned DEFAULT NULL,
  `usuario_id` bigint unsigned NOT NULL,
  `cantidad` int unsigned NOT NULL,
  `unidades_revertidas` int unsigned NOT NULL DEFAULT '0',
  `estado` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'registrado',
  `presentacion_historica` json NOT NULL,
  `configuracion_nombre` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `envasados_numero_unique` (`numero`),
  KEY `envasados_presentacion_producto_id_foreign` (`presentacion_producto_id`),
  KEY `envasados_configuracion_envasado_id_foreign` (`configuracion_envasado_id`),
  KEY `envasados_usuario_id_foreign` (`usuario_id`),
  KEY `envasados_pedido_id_presentacion_producto_id_index` (`pedido_id`,`presentacion_producto_id`),
  CONSTRAINT `envasados_configuracion_envasado_id_foreign` FOREIGN KEY (`configuracion_envasado_id`) REFERENCES `configuraciones_envasado` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `envasados_pedido_id_foreign` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `envasados_presentacion_producto_id_foreign` FOREIGN KEY (`presentacion_producto_id`) REFERENCES `presentaciones_producto` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `envasados_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `materiales_envasado` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `configuracion_envasado_id` bigint unsigned NOT NULL,
  `insumo_id` bigint unsigned NOT NULL,
  `funcion` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `base_consumo` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unidad',
  `unidades_por_empaque` smallint unsigned NOT NULL DEFAULT '0',
  `tipo_empaque` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad_por_unidad` decimal(14,3) NOT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `configuracion_insumo_unico` (`configuracion_envasado_id`,`insumo_id`),
  KEY `materiales_envasado_insumo_id_foreign` (`insumo_id`),
  CONSTRAINT `materiales_envasado_configuracion_envasado_id_foreign` FOREIGN KEY (`configuracion_envasado_id`) REFERENCES `configuraciones_envasado` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `materiales_envasado_insumo_id_foreign` FOREIGN KEY (`insumo_id`) REFERENCES `insumos` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movimientos_inventario` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `presentacion_producto_id` bigint unsigned DEFAULT NULL,
  `insumo_id` bigint unsigned DEFAULT NULL,
  `usuario_id` bigint unsigned NOT NULL,
  `tipo` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cantidad` decimal(14,3) NOT NULL,
  `stock_anterior` decimal(14,3) NOT NULL,
  `stock_nuevo` decimal(14,3) NOT NULL,
  `motivo` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `pedido_id` bigint unsigned DEFAULT NULL,
  `origen_tipo` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `origen_id` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `despacho_unidades_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `movimientos_pedido_sku_unico` (`pedido_id`,`presentacion_producto_id`),
  UNIQUE KEY `movimientos_origen_producto_unico` (`origen_tipo`,`origen_id`,`presentacion_producto_id`),
  UNIQUE KEY `movimientos_origen_insumo_unico` (`origen_tipo`,`origen_id`,`insumo_id`),
  UNIQUE KEY `movimientos_despacho_unidades_sku_unico` (`despacho_unidades_id`,`presentacion_producto_id`),
  KEY `movimientos_inventario_usuario_id_foreign` (`usuario_id`),
  KEY `movimientos_inventario_presentacion_producto_id_created_at_index` (`presentacion_producto_id`,`created_at`),
  KEY `movimientos_inventario_insumo_id_created_at_index` (`insumo_id`,`created_at`),
  KEY `movimientos_inventario_tipo_created_at_index` (`tipo`,`created_at`),
  CONSTRAINT `movimientos_inventario_despacho_unidades_id_foreign` FOREIGN KEY (`despacho_unidades_id`) REFERENCES `pedido_despachos` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `movimientos_inventario_insumo_id_foreign` FOREIGN KEY (`insumo_id`) REFERENCES `insumos` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `movimientos_inventario_pedido_id_foreign` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `movimientos_inventario_presentacion_producto_id_foreign` FOREIGN KEY (`presentacion_producto_id`) REFERENCES `presentaciones_producto` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `movimientos_inventario_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `movimiento_despacho_unidades_valido` CHECK ((((`despacho_unidades_id` is null) or ((`origen_tipo` is not null) and (`origen_id` is not null) and (`origen_tipo` = _utf8mb4'despacho_unidades') and (cast(`origen_id` as char charset binary) = cast(cast(`despacho_unidades_id` as char charset utf8mb4) as char charset binary)) and (`pedido_id` is null) and (`presentacion_producto_id` is not null) and (`insumo_id` is null) and (`tipo` = _utf8mb4'salida') and (`cantidad` > 0) and (`cantidad` = floor(`cantidad`)) and ((`stock_anterior` - `stock_nuevo`) = `cantidad`))) and ((`origen_tipo` is null) or (`origen_tipo` <> _utf8mb4'despacho_unidades') or (`despacho_unidades_id` is not null)))),
  CONSTRAINT `movimientos_origen_valido` CHECK (((((`presentacion_producto_id` is not null) and (`insumo_id` is null)) or ((`presentacion_producto_id` is null) and (`insumo_id` is not null))) and (((`origen_tipo` is null) and (`origen_id` is null)) or ((`origen_tipo` is not null) and (`origen_id` is not null) and (`origen_tipo` <> _utf8mb4'') and (`origen_id` <> _utf8mb4''))) and ((`pedido_id` is null) or ((`tipo` = _utf8mb4'salida') and (`presentacion_producto_id` is not null) and (`origen_tipo` is not null) and (`origen_tipo` = _utf8mb4'despacho') and (cast(`origen_id` as char charset binary) = cast(`pedido_id` as char charset binary)))) and ((`origen_tipo` is null) or (`origen_tipo` <> _utf8mb4'despacho') or (`pedido_id` is not null))))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `movimientos_exigir_origen` BEFORE INSERT ON `movimientos_inventario` FOR EACH ROW BEGIN IF NEW.origen_tipo IS NULL OR NEW.origen_id IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Los movimientos nuevos requieren una operacion de origen'; END IF; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_agrupacion_detalles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `agrupacion_id` bigint unsigned NOT NULL,
  `pedido_detalle_id` bigint unsigned NOT NULL,
  `cantidad` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `agrupacion_detalle_unico` (`agrupacion_id`,`pedido_detalle_id`),
  KEY `pedido_agrupacion_detalles_pedido_detalle_id_foreign` (`pedido_detalle_id`),
  CONSTRAINT `pedido_agrupacion_detalles_agrupacion_id_foreign` FOREIGN KEY (`agrupacion_id`) REFERENCES `pedido_agrupaciones` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `pedido_agrupacion_detalles_pedido_detalle_id_foreign` FOREIGN KEY (`pedido_detalle_id`) REFERENCES `pedido_detalles` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `agrupacion_detalle_coherente` BEFORE INSERT ON `pedido_agrupacion_detalles` FOR EACH ROW BEGIN IF NOT (NEW.cantidad > 0 AND EXISTS (SELECT 1 FROM pedido_agrupaciones g JOIN pedido_detalles d ON d.pedido_id = g.pedido_id WHERE g.id = NEW.agrupacion_id AND d.id = NEW.pedido_detalle_id AND d.modalidad = 'unidad' AND d.tipo_linea = 'normal' AND d.retirado_en IS NULL)) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El componente no pertenece al pedido o no es una cantidad física válida'; END IF; END */;;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `pedido_agrupacion_detalles_inmutable_update` BEFORE UPDATE ON `pedido_agrupacion_detalles` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La versión histórica del pedido es inmutable' */;;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `pedido_agrupacion_detalles_inmutable_delete` BEFORE DELETE ON `pedido_agrupacion_detalles` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La versión histórica del pedido es inmutable' */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_despacho_agrupaciones` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `despacho_id` bigint unsigned NOT NULL,
  `pedido_id` bigint unsigned NOT NULL,
  `pedido_agrupacion_id` bigint unsigned NOT NULL,
  `identidad` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pedido_paquete_despachado_unico` (`pedido_id`,`identidad`),
  KEY `paquete_despacho_pedido_fk` (`despacho_id`,`pedido_id`),
  KEY `paquete_despacho_agrupacion_fk` (`pedido_agrupacion_id`,`pedido_id`,`identidad`),
  CONSTRAINT `paquete_despacho_agrupacion_fk` FOREIGN KEY (`pedido_agrupacion_id`, `pedido_id`, `identidad`) REFERENCES `pedido_agrupaciones` (`id`, `pedido_id`, `identidad`) ON DELETE RESTRICT,
  CONSTRAINT `paquete_despacho_pedido_fk` FOREIGN KEY (`despacho_id`, `pedido_id`) REFERENCES `pedido_despachos` (`id`, `pedido_id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `paquete_despacho_version_coherente` BEFORE INSERT ON `pedido_despacho_agrupaciones` FOR EACH ROW BEGIN IF NOT (EXISTS (SELECT 1 FROM pedido_despachos s JOIN pedido_agrupaciones g ON g.pedido_id = s.pedido_id JOIN pedido_versiones v ON v.id = g.pedido_version_id WHERE s.id = NEW.despacho_id AND g.id = NEW.pedido_agrupacion_id AND s.version_comercial = v.numero)) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El paquete no corresponde a la versión de la salida'; END IF; END */;;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `pedido_despacho_agrupaciones_inmutable_update` BEFORE UPDATE ON `pedido_despacho_agrupaciones` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El hecho físico registrado es inmutable' */;;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `pedido_despacho_agrupaciones_inmutable_delete` BEFORE DELETE ON `pedido_despacho_agrupaciones` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El hecho físico registrado es inmutable' */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_despacho_lineas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `despacho_id` bigint unsigned NOT NULL,
  `detalle_comercial_id` bigint unsigned NOT NULL,
  `detalle_fisico_id` bigint unsigned NOT NULL,
  `presentacion_producto_id` bigint unsigned NOT NULL,
  `cantidad` int unsigned NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pedido_despacho_lineas_despacho_id_detalle_comercial_id_unique` (`despacho_id`,`detalle_comercial_id`),
  UNIQUE KEY `pedido_despacho_lineas_detalle_fisico_id_unique` (`detalle_fisico_id`),
  KEY `pedido_despacho_lineas_detalle_comercial_id_foreign` (`detalle_comercial_id`),
  KEY `pedido_despacho_lineas_presentacion_producto_id_foreign` (`presentacion_producto_id`),
  CONSTRAINT `pedido_despacho_lineas_despacho_id_foreign` FOREIGN KEY (`despacho_id`) REFERENCES `pedido_despachos` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `pedido_despacho_lineas_detalle_comercial_id_foreign` FOREIGN KEY (`detalle_comercial_id`) REFERENCES `pedido_detalles` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `pedido_despacho_lineas_detalle_fisico_id_foreign` FOREIGN KEY (`detalle_fisico_id`) REFERENCES `pedido_detalles` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `pedido_despacho_lineas_presentacion_producto_id_foreign` FOREIGN KEY (`presentacion_producto_id`) REFERENCES `presentaciones_producto` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `despacho_linea_coherente` BEFORE INSERT ON `pedido_despacho_lineas` FOR EACH ROW BEGIN IF NOT (NEW.cantidad > 0 AND NEW.precio_unitario > 0 AND EXISTS (SELECT 1 FROM pedido_despachos s JOIN pedidos p ON p.id = s.pedido_id JOIN pedido_detalles d ON d.pedido_id = s.pedido_id JOIN pedido_detalles f ON f.pedido_id = s.pedido_id WHERE s.id = NEW.despacho_id AND p.modelo_comercial = 'unidades' AND d.id = NEW.detalle_comercial_id AND f.id = NEW.detalle_fisico_id AND d.modalidad = 'unidad' AND f.modalidad = 'unidad' AND f.retirado_en IS NOT NULL AND d.presentacion_producto_id = NEW.presentacion_producto_id AND f.presentacion_producto_id = NEW.presentacion_producto_id AND f.cantidad = NEW.cantidad AND f.precio_unitario = NEW.precio_unitario)) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La línea física no corresponde al pedido o SKU del despacho'; END IF; END */;;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `pedido_despacho_lineas_inmutable_update` BEFORE UPDATE ON `pedido_despacho_lineas` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El hecho físico registrado es inmutable' */;;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `pedido_despacho_lineas_inmutable_delete` BEFORE DELETE ON `pedido_despacho_lineas` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El hecho físico registrado es inmutable' */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_preparaciones` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `pedido_id` bigint unsigned NOT NULL,
  `pedido_detalle_id` bigint unsigned NOT NULL,
  `usuario_id` bigint unsigned NOT NULL,
  `version_comercial` int unsigned NOT NULL,
  `cantidad` int unsigned NOT NULL,
  `despachadas_base` int unsigned NOT NULL,
  `incidencia` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `motivo` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL,
  PRIMARY KEY (`id`),
  KEY `pedido_preparaciones_pedido_detalle_id_foreign` (`pedido_detalle_id`),
  KEY `pedido_preparaciones_usuario_id_foreign` (`usuario_id`),
  KEY `pedido_preparaciones_pedido_id_pedido_detalle_id_id_index` (`pedido_id`,`pedido_detalle_id`,`id`),
  KEY `preparacion_version_comercial_fk` (`pedido_id`,`version_comercial`),
  CONSTRAINT `pedido_preparaciones_pedido_detalle_id_foreign` FOREIGN KEY (`pedido_detalle_id`) REFERENCES `pedido_detalles` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `pedido_preparaciones_pedido_id_foreign` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `pedido_preparaciones_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `preparacion_version_comercial_fk` FOREIGN KEY (`pedido_id`, `version_comercial`) REFERENCES `pedido_versiones` (`pedido_id`, `numero`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `pedido_preparaciones_inmutable_update` BEFORE UPDATE ON `pedido_preparaciones` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El hecho físico registrado es inmutable' */;;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `pedido_preparaciones_inmutable_delete` BEFORE DELETE ON `pedido_preparaciones` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El hecho físico registrado es inmutable' */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_referencias_fisicas` (
  `id` bigint unsigned NOT NULL,
  `pedido_detalle_id` bigint unsigned NOT NULL,
  `presentacion_producto_id` bigint unsigned NOT NULL,
  `cantidad` int unsigned NOT NULL,
  `importe_centimos` bigint unsigned NOT NULL,
  `sku` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_paquete` int unsigned NOT NULL,
  `created_at` timestamp NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `referencia_fisica_linea_unica` (`id`,`pedido_detalle_id`),
  KEY `pedido_referencias_fisicas_pedido_detalle_id_foreign` (`pedido_detalle_id`),
  KEY `pedido_referencias_fisicas_presentacion_producto_id_foreign` (`presentacion_producto_id`),
  CONSTRAINT `pedido_referencias_fisicas_pedido_detalle_id_foreign` FOREIGN KEY (`pedido_detalle_id`) REFERENCES `pedido_detalles` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `pedido_referencias_fisicas_presentacion_producto_id_foreign` FOREIGN KEY (`presentacion_producto_id`) REFERENCES `presentaciones_producto` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `referencia_fisica_inmutable_update` BEFORE UPDATE ON `pedido_referencias_fisicas` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La referencia fisica historica es inmutable' */;;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `referencia_fisica_inmutable_delete` BEFORE DELETE ON `pedido_referencias_fisicas` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La referencia fisica historica es inmutable' */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `entrega_pedido_detalles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `entrega_id` bigint unsigned NOT NULL,
  `pedido_detalle_id` bigint unsigned NOT NULL,
  `aceptadas` bigint NOT NULL,
  `rechazadas` bigint NOT NULL,
  `motivo` text COLLATE utf8mb4_unicode_ci,
  `despacho_componente_id` bigint unsigned DEFAULT NULL,
  `referencia_fisica` bigint unsigned GENERATED ALWAYS AS (coalesce(`despacho_componente_id`,0)) VIRTUAL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `entrega_id_fisica_unica` (`entrega_id`,`pedido_detalle_id`,`referencia_fisica`),
  KEY `entrega_pedido_detalles_pedido_detalle_id_foreign` (`pedido_detalle_id`),
  KEY `entrega_id_referencia_fk` (`despacho_componente_id`,`pedido_detalle_id`),
  CONSTRAINT `entrega_id_referencia_fk` FOREIGN KEY (`despacho_componente_id`, `pedido_detalle_id`) REFERENCES `pedido_referencias_fisicas` (`id`, `pedido_detalle_id`) ON DELETE RESTRICT,
  CONSTRAINT `entrega_pedido_detalles_entrega_id_foreign` FOREIGN KEY (`entrega_id`) REFERENCES `entregas_pedido` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `entrega_pedido_detalles_pedido_detalle_id_foreign` FOREIGN KEY (`pedido_detalle_id`) REFERENCES `pedido_detalles` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `entrega_id_referencia_insert` BEFORE INSERT ON `entrega_pedido_detalles` FOR EACH ROW BEGIN IF NOT (EXISTS (SELECT 1 FROM pedido_detalles d WHERE d.id = NEW.pedido_detalle_id AND ((NEW.despacho_componente_id IS NULL AND (d.presentacion_producto_id IS NOT NULL OR d.tipo_linea IS NULL OR d.tipo_linea = 'normal')) OR EXISTS (SELECT 1 FROM pedido_referencias_fisicas r WHERE r.id = NEW.despacho_componente_id AND r.pedido_detalle_id = d.id)))) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Referencia fisica ajena o ausente'; END IF; END */;;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `entrega_id_referencia_update` BEFORE UPDATE ON `entrega_pedido_detalles` FOR EACH ROW BEGIN IF NOT (EXISTS (SELECT 1 FROM pedido_detalles d WHERE d.id = NEW.pedido_detalle_id AND ((NEW.despacho_componente_id IS NULL AND (d.presentacion_producto_id IS NOT NULL OR d.tipo_linea IS NULL OR d.tipo_linea = 'normal')) OR EXISTS (SELECT 1 FROM pedido_referencias_fisicas r WHERE r.id = NEW.despacho_componente_id AND r.pedido_detalle_id = d.id)))) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Referencia fisica ajena o ausente'; END IF; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `envasado_consumos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `envasado_id` bigint unsigned NOT NULL,
  `insumo_id` bigint unsigned NOT NULL,
  `nombre` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unidad_medida` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `funcion` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cantidad_por_unidad` decimal(14,3) NOT NULL,
  `cantidad` decimal(14,3) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `envasado_consumos_envasado_id_insumo_id_unique` (`envasado_id`,`insumo_id`),
  KEY `envasado_consumos_insumo_id_foreign` (`insumo_id`),
  CONSTRAINT `envasado_consumos_envasado_id_foreign` FOREIGN KEY (`envasado_id`) REFERENCES `envasados` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `envasado_consumos_insumo_id_foreign` FOREIGN KEY (`insumo_id`) REFERENCES `insumos` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `envasado_correcciones` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `envasado_id` bigint unsigned NOT NULL,
  `usuario_id` bigint unsigned NOT NULL,
  `clasificacion` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cantidad` int unsigned NOT NULL,
  `motivo` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `envasado_correcciones_envasado_id_foreign` (`envasado_id`),
  KEY `envasado_correcciones_usuario_id_foreign` (`usuario_id`),
  CONSTRAINT `envasado_correcciones_envasado_id_foreign` FOREIGN KEY (`envasado_id`) REFERENCES `envasados` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `envasado_correcciones_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `envasado_reportes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `envasado_id` bigint unsigned NOT NULL,
  `usuario_id` bigint unsigned NOT NULL,
  `motivo` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `envasado_reportes_envasado_id_foreign` (`envasado_id`),
  KEY `envasado_reportes_usuario_id_foreign` (`usuario_id`),
  CONSTRAINT `envasado_reportes_envasado_id_foreign` FOREIGN KEY (`envasado_id`) REFERENCES `envasados` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `envasado_reportes_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `retorno_pedido_detalles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `retorno_id` bigint unsigned NOT NULL,
  `pedido_detalle_id` bigint unsigned NOT NULL,
  `aptas` bigint unsigned NOT NULL DEFAULT '0',
  `danadas` bigint unsigned NOT NULL DEFAULT '0',
  `en_revision` bigint unsigned NOT NULL DEFAULT '0',
  `no_recuperadas` bigint unsigned NOT NULL DEFAULT '0',
  `revisadas_aptas` bigint unsigned NOT NULL DEFAULT '0',
  `revisadas_danadas` bigint unsigned NOT NULL DEFAULT '0',
  `reincorporadas` bigint unsigned NOT NULL DEFAULT '0',
  `despacho_componente_id` bigint unsigned DEFAULT NULL,
  `referencia_fisica` bigint unsigned GENERATED ALWAYS AS (coalesce(`despacho_componente_id`,0)) VIRTUAL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `retorno_id_fisica_unica` (`retorno_id`,`pedido_detalle_id`,`referencia_fisica`),
  KEY `retorno_pedido_detalles_pedido_detalle_id_foreign` (`pedido_detalle_id`),
  KEY `retorno_id_referencia_fk` (`despacho_componente_id`,`pedido_detalle_id`),
  CONSTRAINT `retorno_id_referencia_fk` FOREIGN KEY (`despacho_componente_id`, `pedido_detalle_id`) REFERENCES `pedido_referencias_fisicas` (`id`, `pedido_detalle_id`) ON DELETE RESTRICT,
  CONSTRAINT `retorno_pedido_detalles_pedido_detalle_id_foreign` FOREIGN KEY (`pedido_detalle_id`) REFERENCES `pedido_detalles` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `retorno_pedido_detalles_retorno_id_foreign` FOREIGN KEY (`retorno_id`) REFERENCES `retornos_pedido` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `retorno_cantidades_validas` CHECK (((`aptas` >= 0) and (`danadas` >= 0) and (`en_revision` >= 0) and (`no_recuperadas` >= 0) and (`revisadas_aptas` >= 0) and (`revisadas_danadas` >= 0) and (`reincorporadas` >= 0) and (`reincorporadas` <= (`aptas` + `revisadas_aptas`)) and ((`revisadas_aptas` + `revisadas_danadas`) <= `en_revision`)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `retorno_id_referencia_insert` BEFORE INSERT ON `retorno_pedido_detalles` FOR EACH ROW BEGIN IF NOT (EXISTS (SELECT 1 FROM pedido_detalles d WHERE d.id = NEW.pedido_detalle_id AND ((NEW.despacho_componente_id IS NULL AND (d.presentacion_producto_id IS NOT NULL OR d.tipo_linea IS NULL OR d.tipo_linea = 'normal')) OR EXISTS (SELECT 1 FROM pedido_referencias_fisicas r WHERE r.id = NEW.despacho_componente_id AND r.pedido_detalle_id = d.id)))) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Referencia fisica ajena o ausente'; END IF; END */;;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/  /*!50003 TRIGGER `retorno_id_referencia_update` BEFORE UPDATE ON `retorno_pedido_detalles` FOR EACH ROW BEGIN IF NOT (EXISTS (SELECT 1 FROM pedido_detalles d WHERE d.id = NEW.pedido_detalle_id AND ((NEW.despacho_componente_id IS NULL AND (d.presentacion_producto_id IS NOT NULL OR d.tipo_linea IS NULL OR d.tipo_linea = 'normal')) OR EXISTS (SELECT 1 FROM pedido_referencias_fisicas r WHERE r.id = NEW.despacho_componente_id AND r.pedido_detalle_id = d.id)))) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Referencia fisica ajena o ausente'; END IF; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `envasado_correccion_materiales` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `envasado_correccion_id` bigint unsigned NOT NULL,
  `envasado_consumo_id` bigint unsigned NOT NULL,
  `cantidad_afectada` decimal(14,3) NOT NULL,
  `cantidad_devuelta` decimal(14,3) NOT NULL,
  `cantidad_perdida` decimal(14,3) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `correccion_consumo_unico` (`envasado_correccion_id`,`envasado_consumo_id`),
  KEY `envasado_correccion_materiales_envasado_consumo_id_foreign` (`envasado_consumo_id`),
  CONSTRAINT `envasado_correccion_materiales_envasado_consumo_id_foreign` FOREIGN KEY (`envasado_consumo_id`) REFERENCES `envasado_consumos` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `envasado_correccion_materiales_envasado_correccion_id_foreign` FOREIGN KEY (`envasado_correccion_id`) REFERENCES `envasado_correcciones` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
