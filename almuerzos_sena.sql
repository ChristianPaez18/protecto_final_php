-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 01-12-2026 a las 17:03:04
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `almuerzos_sena`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `fichas_reserva`
--

CREATE TABLE `fichas_reserva` (
  `id_ficha` int(11) NOT NULL,
  `numero_ficha` int(11) NOT NULL COMMENT 'Consecutivo diario: 1, 2, ... 34 (#034)',
  `codigo_qr` varchar(100) NOT NULL COMMENT 'Token único para lectura QR en entrega',
  `id_usuario` int(11) NOT NULL,
  `id_jornada` int(11) NOT NULL,
  `estado_ficha` enum('pendiente_pago','pagada','entregada','expirada','cancelada') NOT NULL DEFAULT 'pendiente_pago',
  `fecha_reserva` datetime DEFAULT current_timestamp(),
  `fecha_expiracion_pago` datetime NOT NULL COMMENT 'Tiempo límite antes de pasar a Expirada',
  `fecha_entrega` datetime DEFAULT NULL COMMENT 'Momento en que el admin escanea y entrega',
  `entregado_por` int(11) DEFAULT NULL COMMENT 'ID del admin que validó la entrega'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `fichas_reserva`
--

INSERT INTO `fichas_reserva` (`id_ficha`, `numero_ficha`, `codigo_qr`, `id_usuario`, `id_jornada`, `estado_ficha`, `fecha_reserva`, `fecha_expiracion_pago`, `fecha_entrega`, `entregado_por`) VALUES
(1, 34, 'SENA-ALM-2026-034-CRISTIAN', 2, 1, 'expirada', '2026-11-26 10:27:15', '2026-11-26 10:57:15', NULL, NULL),
(2, 35, 'SENA-ALM-2026-035-U4', 4, 1, 'expirada', '2026-11-26 20:28:45', '2026-11-26 20:29:44', NULL, NULL),
(3, 36, 'SENA-ALM-2026-036-U3', 3, 1, 'entregada', '2026-11-26 21:43:16', '2026-11-26 22:13:16', '2026-11-26 21:50:00', 1),
(4, 37, 'SENA-ALM-2026-037-U5', 5, 1, 'entregada', '2026-11-26 22:02:37', '2026-11-26 22:32:37', '2026-11-26 22:05:12', 1),
(5, 1, 'SENA-ALM-2026-001-U3', 3, 2, 'expirada', '2026-11-27 09:24:26', '2026-11-27 09:54:26', NULL, NULL),
(11, 1, 'SENA-ALM-2026-J3-001-U3', 3, 3, 'entregada', '2026-12-01 08:18:26', '2026-12-01 08:48:26', '2026-12-01 08:24:44', 1),
(12, 2, 'SENA-ALM-2026-J3-002-U2', 2, 3, 'entregada', '2026-12-01 08:32:57', '2026-12-01 09:02:57', '2026-12-01 08:33:26', 1),
(13, 3, 'SENA-ALM-2026-J3-003-U5', 5, 3, 'entregada', '2026-12-01 08:34:15', '2026-12-01 09:04:15', '2026-12-01 08:34:39', 1),
(14, 4, 'SENA-ALM-2026-J3-004-U4', 4, 3, 'entregada', '2026-12-01 09:03:31', '2026-12-01 09:33:31', '2026-12-01 09:05:20', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `jornadas_almuerzo`
--

CREATE TABLE `jornadas_almuerzo` (
  `id_jornada` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `cupos_totales` int(11) NOT NULL DEFAULT 100,
  `cupos_ocupados` int(11) NOT NULL DEFAULT 0,
  `valor_almuerzo` decimal(10,2) NOT NULL DEFAULT 2000.00,
  `hora_apertura` time NOT NULL DEFAULT '08:00:00',
  `hora_cierre` time NOT NULL DEFAULT '11:30:00',
  `menu_descripcion` text NOT NULL COMMENT 'Ej: Sopa de verduras, arroz blanco, pechuga a la plancha, ensalada y jugo',
  `menu_imagen` varchar(255) DEFAULT NULL COMMENT 'Ruta de la foto del menú del día',
  `estado` enum('abierta','cerrada','agotada') NOT NULL DEFAULT 'abierta',
  `creado_por` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `jornadas_almuerzo`
--

INSERT INTO `jornadas_almuerzo` (`id_jornada`, `fecha`, `cupos_totales`, `cupos_ocupados`, `valor_almuerzo`, `hora_apertura`, `hora_cierre`, `menu_descripcion`, `menu_imagen`, `estado`, `creado_por`) VALUES
(1, '2026-11-26', 100, 2, 2000.00, '08:00:00', '11:30:00', 'Sopa de pasta, arroz blanco, carne asada, tajada de maduro, ensalada fresca y jugo de guayaba.', NULL, 'abierta', 1),
(2, '2026-11-27', 100, 0, 2000.00, '08:00:00', '11:30:00', 'Sopa del día, arroz blanco, proteína, principio, ensalada y jugo natural.', NULL, 'abierta', 1),
(3, '2026-12-01', 60, 4, 2000.00, '08:00:00', '09:00:00', 'Sopa del día, arroz blanco, proteína, principio, ensalada y jugo natural.', NULL, 'abierta', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pagos`
--

CREATE TABLE `pagos` (
  `id_pago` int(11) NOT NULL,
  `id_ficha` int(11) NOT NULL,
  `metodo_pago` enum('efectivo_caja','en_linea') NOT NULL,
  `monto` decimal(10,2) NOT NULL DEFAULT 2000.00,
  `referencia_transaccion` varchar(100) DEFAULT NULL COMMENT 'Comprobante si es pago en línea',
  `estado_pago` enum('pendiente','completado','rechazado') NOT NULL DEFAULT 'pendiente',
  `fecha_pago` datetime DEFAULT current_timestamp(),
  `recibido_por` int(11) DEFAULT NULL COMMENT 'Admin que recibió efectivo en caja (Null si fue en línea)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `pagos`
--

INSERT INTO `pagos` (`id_pago`, `id_ficha`, `metodo_pago`, `monto`, `referencia_transaccion`, `estado_pago`, `fecha_pago`, `recibido_por`) VALUES
(1, 1, 'efectivo_caja', 2000.00, NULL, 'rechazado', '2026-11-26 10:27:15', NULL),
(2, 2, 'efectivo_caja', 2000.00, NULL, 'rechazado', '2026-11-26 20:28:45', NULL),
(3, 3, 'en_linea', 2000.00, 'PSE-9ADD72', 'completado', '2026-11-26 21:43:21', NULL),
(4, 4, 'efectivo_caja', 2000.00, NULL, 'completado', '2026-11-26 22:05:06', 1),
(5, 5, 'efectivo_caja', 2000.00, NULL, 'rechazado', '2026-11-27 09:24:26', NULL),
(6, 11, 'efectivo_caja', 2000.00, NULL, 'completado', '2026-12-01 08:23:33', 1),
(7, 12, 'en_linea', 2000.00, 'PSE-9A5EB8', 'completado', '2026-12-01 08:32:57', NULL),
(8, 13, 'en_linea', 2000.00, 'PSE-731ED7', 'completado', '2026-12-01 08:34:15', NULL),
(9, 14, 'en_linea', 2000.00, 'PSE-3378CE', 'completado', '2026-12-01 09:03:31', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `documento` varchar(20) NOT NULL,
  `nombres` varchar(80) NOT NULL,
  `apellidos` varchar(80) NOT NULL,
  `correo` varchar(120) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `ficha_formacion` varchar(20) DEFAULT NULL COMMENT 'Ej: 3535013 (Null si es Admin)',
  `password_hash` varchar(255) NOT NULL,
  `rol` enum('aprendiz','admin') NOT NULL DEFAULT 'aprendiz',
  `codigo_recuperacion` varchar(10) DEFAULT NULL COMMENT 'Para pantalla Restablecer Clave',
  `expiracion_codigo` datetime DEFAULT NULL,
  `estado` enum('activo','inactivo') NOT NULL DEFAULT 'activo',
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `documento`, `nombres`, `apellidos`, `correo`, `telefono`, `ficha_formacion`, `password_hash`, `rol`, `codigo_recuperacion`, `expiracion_codigo`, `estado`, `fecha_registro`) VALUES
(1, '1000000001', 'Administrador', 'Bienestar SENA', 'admin.almuerzos@sena.edu.co', '3001234567', NULL, '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin', NULL, NULL, 'activo', '2026-11-26 15:27:15'),
(2, '1098765432', 'Cristian José', 'Páez Guío', 'cristian.paez@soy.sena.edu.co', '3109876543', '3535013', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'aprendiz', '519565', '2026-11-26 11:20:33', 'activo', '2026-11-26 15:27:15'),
(3, '1099216250', 'christian', 'paez', 'cristianpaez@gmail.com', '3123765751', '3535013', '$2y$10$Hr0sO0GyaRbRTT60W.tY8uIKMNz9PwaF5xqJ.vvHGRqlx0BvI.Uye', 'aprendiz', NULL, NULL, 'activo', '2026-11-26 15:41:04'),
(4, '1099887766', 'angelika', 'martiez', 'angelikamartinez@gmail.com', '3223445264', '3535013', '$2y$10$DuRB6gR./x9MWt/IY.cu9.4ja8BtJ41qHd83UAA9mIcFwMnWbFAiS', 'aprendiz', NULL, NULL, 'activo', '2026-11-27 01:25:45'),
(5, '79966424', 'jose alfredo', 'paez espitia', 'alfredopaez@gmail.com', '3045769510', '3535013', '$2y$10$zjo6qxn4fHxoh.FEaAt7euANqNWwDYIDOYAneDNcBP38gNWxNh4c6', 'aprendiz', NULL, NULL, 'activo', '2026-11-27 03:01:31');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `fichas_reserva`
--
ALTER TABLE `fichas_reserva`
  ADD PRIMARY KEY (`id_ficha`),
  ADD UNIQUE KEY `codigo_qr` (`codigo_qr`),
  ADD UNIQUE KEY `uk_usuario_jornada` (`id_usuario`,`id_jornada`),
  ADD UNIQUE KEY `uk_numero_jornada` (`numero_ficha`,`id_jornada`),
  ADD KEY `fk_ficha_jornada` (`id_jornada`),
  ADD KEY `fk_ficha_admin_entrega` (`entregado_por`);

--
-- Indices de la tabla `jornadas_almuerzo`
--
ALTER TABLE `jornadas_almuerzo`
  ADD PRIMARY KEY (`id_jornada`),
  ADD UNIQUE KEY `fecha` (`fecha`),
  ADD KEY `fk_jornada_admin` (`creado_por`);

--
-- Indices de la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD PRIMARY KEY (`id_pago`),
  ADD UNIQUE KEY `id_ficha` (`id_ficha`),
  ADD KEY `fk_pago_admin` (`recibido_por`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `documento` (`documento`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `fichas_reserva`
--
ALTER TABLE `fichas_reserva`
  MODIFY `id_ficha` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `jornadas_almuerzo`
--
ALTER TABLE `jornadas_almuerzo`
  MODIFY `id_jornada` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `pagos`
--
ALTER TABLE `pagos`
  MODIFY `id_pago` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `fichas_reserva`
--
ALTER TABLE `fichas_reserva`
  ADD CONSTRAINT `fk_ficha_admin_entrega` FOREIGN KEY (`entregado_por`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `fk_ficha_jornada` FOREIGN KEY (`id_jornada`) REFERENCES `jornadas_almuerzo` (`id_jornada`),
  ADD CONSTRAINT `fk_ficha_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `jornadas_almuerzo`
--
ALTER TABLE `jornadas_almuerzo`
  ADD CONSTRAINT `fk_jornada_admin` FOREIGN KEY (`creado_por`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD CONSTRAINT `fk_pago_admin` FOREIGN KEY (`recibido_por`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `fk_pago_ficha` FOREIGN KEY (`id_ficha`) REFERENCES `fichas_reserva` (`id_ficha`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
