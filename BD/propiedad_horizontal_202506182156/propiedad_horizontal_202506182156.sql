-- --------------------------------------------------------
-- Host:                         192.168.1.50
-- Versión del servidor:         10.11.13-MariaDB-0ubuntu0.24.04.1 - Ubuntu 24.04
-- SO del servidor:              debian-linux-gnu
-- HeidiSQL Versión:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para propiedad_horizontal
CREATE DATABASE IF NOT EXISTS `propiedad_horizontal` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `propiedad_horizontal`;

-- Volcando estructura para tabla propiedad_horizontal.archivos
CREATE TABLE IF NOT EXISTS `archivos` (
  `id_archivo` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) DEFAULT NULL,
  `tipo` varchar(100) DEFAULT NULL,
  `archivo` longblob DEFAULT NULL,
  `fecha_creacion` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_archivo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla propiedad_horizontal.archivos: ~0 rows (aproximadamente)

-- Volcando estructura para tabla propiedad_horizontal.canal_recepcion
CREATE TABLE IF NOT EXISTS `canal_recepcion` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla propiedad_horizontal.canal_recepcion: ~4 rows (aproximadamente)
REPLACE INTO `canal_recepcion` (`id`, `nombre`) VALUES
	(1, 'PAGINA WEB'),
	(2, 'CELULAR'),
	(3, 'WHATSAPP'),
	(4, 'CORREO ELECTRONICO');

-- Volcando estructura para tabla propiedad_horizontal.documentos
CREATE TABLE IF NOT EXISTS `documentos` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) DEFAULT NULL,
  `tipo` varchar(100) DEFAULT NULL,
  `archivo` longblob DEFAULT NULL,
  `fecha_creacion` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla propiedad_horizontal.documentos: ~0 rows (aproximadamente)

-- Volcando estructura para tabla propiedad_horizontal.estado_pqrsf
CREATE TABLE IF NOT EXISTS `estado_pqrsf` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla propiedad_horizontal.estado_pqrsf: ~3 rows (aproximadamente)
REPLACE INTO `estado_pqrsf` (`id`, `nombre`) VALUES
	(1, 'ABIERTO'),
	(2, 'EN PROCESO'),
	(3, 'CERRADO');

-- Volcando estructura para tabla propiedad_horizontal.medio_respuesta
CREATE TABLE IF NOT EXISTS `medio_respuesta` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla propiedad_horizontal.medio_respuesta: ~4 rows (aproximadamente)
REPLACE INTO `medio_respuesta` (`id`, `nombre`) VALUES
	(1, 'PAGINA WEB'),
	(2, 'CELULAR'),
	(3, 'MENSAJE DE TEXTO (SMS)'),
	(4, 'CORREO ELECTRONICO');

-- Volcando estructura para tabla propiedad_horizontal.permisos
CREATE TABLE IF NOT EXISTS `permisos` (
  `id_permiso` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `activo` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id_permiso`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla propiedad_horizontal.permisos: ~0 rows (aproximadamente)

-- Volcando estructura para tabla propiedad_horizontal.pqrsf
CREATE TABLE IF NOT EXISTS `pqrsf` (
  `id_pqrsf` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) DEFAULT NULL,
  `id_tipo_pqrsf` int(11) DEFAULT NULL,
  `asunto` varchar(255) DEFAULT NULL,
  `descripcion` text NOT NULL,
  `fecha_evento` datetime DEFAULT NULL,
  `ubicacion_evento` varchar(255) DEFAULT NULL,
  `numero_radicado` varchar(50) NOT NULL,
  `id_canal_recepcion` int(11) NOT NULL,
  `id_estado` int(11) NOT NULL,
  `usuario_asignado` int(11) DEFAULT NULL,
  `fecha_radicacion` datetime DEFAULT current_timestamp(),
  `fecha_limite_respuesta` date DEFAULT NULL,
  `fecha_respuesta_entregada` datetime DEFAULT NULL,
  `id_medio_respuesta` int(11) DEFAULT NULL,
  `respuesta` text DEFAULT NULL,
  `consentimiento_datos_personales` tinyint(1) DEFAULT 0,
  `evidencia_adjunto` text DEFAULT NULL,
  `observaciones_internas` text DEFAULT NULL,
  `creado_por` int(11) DEFAULT NULL,
  `actualizado_por` int(11) DEFAULT NULL,
  `fecha_creacion` datetime DEFAULT current_timestamp(),
  `fecha_actualizacion` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_pqrsf`),
  UNIQUE KEY `numero_radicado` (`numero_radicado`),
  KEY `id_usuario` (`id_usuario`),
  KEY `id_tipo_pqrsf` (`id_tipo_pqrsf`),
  KEY `id_canal_recepcion` (`id_canal_recepcion`),
  KEY `id_estado` (`id_estado`),
  KEY `id_medio_respuesta` (`id_medio_respuesta`),
  KEY `actualizado_por` (`actualizado_por`),
  CONSTRAINT `pqrsf_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  CONSTRAINT `pqrsf_ibfk_2` FOREIGN KEY (`id_tipo_pqrsf`) REFERENCES `tipo_pqrsf` (`id`),
  CONSTRAINT `pqrsf_ibfk_3` FOREIGN KEY (`id_canal_recepcion`) REFERENCES `canal_recepcion` (`id`),
  CONSTRAINT `pqrsf_ibfk_4` FOREIGN KEY (`id_estado`) REFERENCES `estado_pqrsf` (`id`),
  CONSTRAINT `pqrsf_ibfk_5` FOREIGN KEY (`id_medio_respuesta`) REFERENCES `medio_respuesta` (`id`),
  CONSTRAINT `pqrsf_ibfk_6` FOREIGN KEY (`actualizado_por`) REFERENCES `usuarios` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla propiedad_horizontal.pqrsf: ~3 rows (aproximadamente)
REPLACE INTO `pqrsf` (`id_pqrsf`, `id_usuario`, `id_tipo_pqrsf`, `asunto`, `descripcion`, `fecha_evento`, `ubicacion_evento`, `numero_radicado`, `id_canal_recepcion`, `id_estado`, `usuario_asignado`, `fecha_radicacion`, `fecha_limite_respuesta`, `fecha_respuesta_entregada`, `id_medio_respuesta`, `respuesta`, `consentimiento_datos_personales`, `evidencia_adjunto`, `observaciones_internas`, `creado_por`, `actualizado_por`, `fecha_creacion`, `fecha_actualizacion`) VALUES
	(5, 1, 2, 'Solicitud de mantenimiento urgente', 'Hay una filtración de agua considerable en el techo del área común del primer piso, cerca de los ascensores.', '2025-05-30 10:00:00', 'Primer piso, área común cerca a los ascensores, Torre B', 'RAD-2025-0530-001', 1, 1, NULL, '2025-05-30 14:30:00', '2025-06-09', NULL, NULL, NULL, 1, 'SI', 'Requiere atención prioritaria. Posible afectación a la estructura.', NULL, NULL, '2025-05-30 14:30:00', '2025-05-31 16:21:57'),
	(6, 2, 2, 'Solicitud de paz y salvo', 'Solicto el favor de obtener un paz y salvo.', '2025-05-30 10:00:00', 'Bogotá', 'RAD-2025-0601-002', 1, 1, NULL, '2025-06-01 05:44:00', '2025-06-09', NULL, NULL, NULL, 1, 'SI', 'Proceso de compa y venta de apartamento.', NULL, NULL, '2025-05-30 14:30:00', '2025-05-31 16:21:57'),
	(8, 2, 1, 'mala atención guarda de seguridad', 'Solicto el favor de obtener respuesta de la mala atención de guarda que se encuentra en parqueadero', '2025-05-30 05:00:00', 'Bogotá', 'RAD-2025-0601-003', 1, 1, NULL, '2025-06-01 00:44:00', '2025-06-08', NULL, 1, 'Según lo visto en cámaras de seguridad el guarda no agredió al residente', 1, 'SI', 'Corrección, es un tema de seguridad.', NULL, NULL, '2025-05-30 09:30:00', '2025-05-31 18:53:42');

-- Volcando estructura para tabla propiedad_horizontal.pqrsf_archivos
CREATE TABLE IF NOT EXISTS `pqrsf_archivos` (
  `id_pqrsf` int(11) NOT NULL,
  `id_archivo` bigint(20) NOT NULL,
  PRIMARY KEY (`id_pqrsf`,`id_archivo`),
  KEY `id_archivo` (`id_archivo`),
  CONSTRAINT `pqrsf_archivos_ibfk_1` FOREIGN KEY (`id_pqrsf`) REFERENCES `pqrsf` (`id_pqrsf`),
  CONSTRAINT `pqrsf_archivos_ibfk_2` FOREIGN KEY (`id_archivo`) REFERENCES `archivos` (`id_archivo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla propiedad_horizontal.pqrsf_archivos: ~0 rows (aproximadamente)

-- Volcando estructura para tabla propiedad_horizontal.roles
CREATE TABLE IF NOT EXISTS `roles` (
  `id_rol` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `activo` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id_rol`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla propiedad_horizontal.roles: ~0 rows (aproximadamente)

-- Volcando estructura para tabla propiedad_horizontal.roles_permisos
CREATE TABLE IF NOT EXISTS `roles_permisos` (
  `id_rol` int(11) NOT NULL,
  `id_permiso` int(11) NOT NULL,
  PRIMARY KEY (`id_rol`,`id_permiso`),
  KEY `id_permiso` (`id_permiso`),
  CONSTRAINT `roles_permisos_ibfk_1` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`),
  CONSTRAINT `roles_permisos_ibfk_2` FOREIGN KEY (`id_permiso`) REFERENCES `permisos` (`id_permiso`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla propiedad_horizontal.roles_permisos: ~0 rows (aproximadamente)

-- Volcando estructura para tabla propiedad_horizontal.tipo_documento
CREATE TABLE IF NOT EXISTS `tipo_documento` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla propiedad_horizontal.tipo_documento: ~3 rows (aproximadamente)
REPLACE INTO `tipo_documento` (`id`, `nombre`) VALUES
	(1, 'CEDULA CIUDADANIA'),
	(2, 'CEDULA EXTRANJERIA'),
	(3, 'NIT');

-- Volcando estructura para tabla propiedad_horizontal.tipo_pqrsf
CREATE TABLE IF NOT EXISTS `tipo_pqrsf` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla propiedad_horizontal.tipo_pqrsf: ~5 rows (aproximadamente)
REPLACE INTO `tipo_pqrsf` (`id`, `nombre`) VALUES
	(1, 'PETICION'),
	(2, 'QUEJA'),
	(3, 'RECLAMO'),
	(4, 'SOLICITUD'),
	(5, 'FELICITACION');

-- Volcando estructura para tabla propiedad_horizontal.usuarios
CREATE TABLE IF NOT EXISTS `usuarios` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `tipo_documento` int(11) NOT NULL,
  `numero_documento` varchar(50) NOT NULL,
  `email` varchar(255) NOT NULL,
  `celular` varchar(50) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `reintentos` int(11) NOT NULL DEFAULT 0,
  `activo` tinyint(1) DEFAULT 0,
  `fecha_creacion` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `uq_documento` (`numero_documento`),
  UNIQUE KEY `uq_username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla propiedad_horizontal.usuarios: ~25 rows (aproximadamente)
REPLACE INTO `usuarios` (`id_usuario`, `username`, `nombre`, `tipo_documento`, `numero_documento`, `email`, `celular`, `password`, `reintentos`, `activo`, `fecha_creacion`) VALUES
	(1, 'juan123', 'juan fernando burgos', 1, '123456789', 'juan@example.com', '31111111111', 'nuevo secreto', 0, 1, '2025-05-15 00:00:00'),
	(2, 'maria123', 'maria gonzalez', 1, '123456780', 'mariag@example.com', '31111111112', 'secreto', 0, 1, '2025-05-30 00:00:00'),
	(5, 'bautistaj', 'jose luis bautista beltran', 1, '79984790', 'joseluisbautista_2005@yahoo.com', '3192338287', 'servidor', 0, 1, '2025-06-06 00:00:00'),
	(7, 'bautistaj2', 'jose luisbautista beltran', 1, '79984791', 'joseluisbautista_2005@yahoo.com', '3192338287', 'servidor', 0, 1, '2025-06-07 14:58:20'),
	(8, 'bautistaj3', 'jose luis bautista beltran', 1, '79984793', 'joseluisbautista_2005@yahoo.com', '3192338287', 'servidor', 0, 1, '2025-06-07 15:18:08'),
	(9, 'bautistaj4', 'jose luis bautista beltran', 1, '79984794', 'joseluisbautista_2005@yahoo.com', '3192338287', 'servidor', 0, 1, '2025-06-12 03:05:14'),
	(10, 'angelica', 'maria angelica urrego', 1, '1026269450', 'angelikurrego90@gmail.com', '3192160357', 'angie.1026', 0, 1, '2025-06-12 03:09:15'),
	(13, 'bautistaj5', 'jose luis bautista beltran', 1, '79984795', 'joseluisbautista_2005@yahoo.com', '3192338287', 'servidor', 0, 1, '2025-06-13 00:45:56'),
	(15, 'maria000', 'maria gonzalez', 1, '123456000', 'joseluisbautista_2005@yahoo.com', '31111111112', 'secreto', 0, 1, '2025-05-30 14:00:00'),
	(16, 'bautistaj6', 'jose luis bautista beltran', 1, '79984706', 'joseluisbautista_2005@yahoo.com', '3192338287', 'servidor', 0, 1, '2025-06-13 01:36:58'),
	(18, 'bautistaj7', 'jose luis bautista beltran', 1, '79984707', 'joseluisbautista_2005@yahoo.com', '3192338287', 'servidor', 0, 1, '2025-06-13 01:41:25'),
	(20, 'bautistaj8', 'jose luis bautista beltran', 1, '79984708', 'joseluisbautista_2005@yahoo.com', '3192338287', 'servidor', 0, 1, '2025-06-13 01:42:43'),
	(21, 'bautistaj10', 'jose luis bautista beltran', 1, '79984710', 'joseluisbautista_2005@yahoo.com', '3192338287', 'servidor', 0, 1, '2025-06-13 01:46:13'),
	(23, 'bautistaj12', 'jose luis bautista beltran', 1, '79984712', 'joseluisbautista_2005@yahoo.com', '3192338287', '3192338287', 0, 1, '2025-06-13 07:26:38'),
	(25, 'bautistaj13', 'jose luis bautista beltran', 1, '79984713', 'joseluisbautista_2005@yahoo.com', '3192338287', 'servidor', 0, 1, '2025-06-14 11:57:51'),
	(26, 'bautistaj14', 'jose luis bautista beltran', 1, '79984714', 'joseluisbautista_2005@yahoo.com', '3192338287', 'servidor', 0, 1, '2025-06-14 11:59:26'),
	(27, 'bautistaj15', 'jose luis bautista beltran', 1, '79984715', 'joseluisbautista_2005@yahoo.com', '3192338287', 'seguro', 0, 1, '2025-06-14 18:53:47'),
	(28, 'bautistaj16', 'jose luis bautista beltran', 1, '79984716', 'joseluisbautista_2005@yahoo.com', '3192338287', 'servidor', 0, 1, '2025-06-14 19:01:21'),
	(29, 'bautistaj17', 'jose luis bautista beltran', 1, '79984717', 'joseluisbautista_2005@yahoo.com', '3192338287', 'seguro', 0, 1, '2025-06-14 19:08:01'),
	(30, 'bautistaj18', 'jose luis bautista beltran', 1, '79984718', 'joseluisbautista_2005@yahoo.com', '3192338287', 'seguro', 0, 1, '2025-06-14 19:11:44'),
	(31, 'bautistaj19', 'jose luis bautista beltran', 1, '79984719', 'joseluisbautista_2005@yahoo.com', '3192338287', 'seguro', 0, 1, '2025-06-14 19:13:02'),
	(33, 'bautistaj20', 'jose luis bautista beltran', 1, '79984720', 'joseluisbautista_2005@yahoo.com', '3192338287', 'seguro', 0, 1, '2025-06-14 19:16:08'),
	(34, 'bautistaj21', 'jose luis bautista beltran', 1, '79984721', 'joseluisbautista_2005@yahoo.com', '3192338287', '$2a$12$2obUu7/caCfBRH8RpsLHmOpptvdecGJM1au3DRmWSlQwuXc6we0Bu', 0, 1, '2025-06-15 06:31:24'),
	(35, 'bautistaj22', 'jose luis bautista beltran', 1, '79984722', 'joseluisbautista_2005@yahoo.com', '3192338287', '$2a$12$D0zAhS/WsaFH7JIGG7U.SuX8ZK.ILmvyl802R48DoJtm6jUHiXjdO', 0, 1, '2025-06-15 06:36:27'),
	(37, 'bautistaj23', 'jose luis bautista beltran', 1, '79984723', 'joseluisbautista_2005@yahoo.com', '3192338287', '$2a$12$cZ/lanljK/EDLJmQkJuMCe1umJ6.jnP2hBXOWossrFf/ZGnGDaWta', 0, 1, '2025-06-15 06:37:44');

-- Volcando estructura para tabla propiedad_horizontal.usuarios_roles
CREATE TABLE IF NOT EXISTS `usuarios_roles` (
  `id_usuario` int(11) NOT NULL,
  `id_rol` int(11) NOT NULL,
  PRIMARY KEY (`id_usuario`,`id_rol`),
  KEY `id_rol` (`id_rol`),
  CONSTRAINT `usuarios_roles_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  CONSTRAINT `usuarios_roles_ibfk_2` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla propiedad_horizontal.usuarios_roles: ~0 rows (aproximadamente)

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
