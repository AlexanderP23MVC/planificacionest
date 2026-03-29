-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 11-02-2026 a las 19:29:48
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
-- Base de datos: `planificacionest`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `archivo`
--

CREATE TABLE `archivo` (
  `id` int(100) NOT NULL,
  `actuaciones` varchar(500) NOT NULL,
  `expedientes` varchar(500) NOT NULL,
  `primera_semana` varchar(100) NOT NULL,
  `segunda_semana` varchar(100) NOT NULL,
  `tercera_semana` varchar(100) NOT NULL,
  `cuarta_semana` varchar(100) NOT NULL,
  `quinta_semana` varchar(100) NOT NULL,
  `mes` varchar(100) NOT NULL,
  `codigo_operacion` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `archivo`
--

INSERT INTO `archivo` (`id`, `actuaciones`, `expedientes`, `primera_semana`, `segunda_semana`, `tercera_semana`, `cuarta_semana`, `quinta_semana`, `mes`, `codigo_operacion`) VALUES
(1, 'Los Llanos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93672a76661.19333365'),
(2, 'Asuntos Disciplinarios', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93672a76661.19333365'),
(3, 'Inspección y Vigilancia', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93672a76661.19333365'),
(4, 'Denuncia', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93672a76661.19333365'),
(5, 'Jefatura del Despacho', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93672a76661.19333365'),
(6, 'Coordinación General', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93672a76661.19333365'),
(7, 'Los Llanos', '', '555', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f936d5d54cc7.81374324'),
(8, 'Asuntos Disciplinarios', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f936d5d54cc7.81374324'),
(9, 'Inspección y Vigilancia', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f936d5d54cc7.81374324'),
(10, 'Denuncia', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f936d5d54cc7.81374324'),
(11, 'Jefatura del Despacho', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f936d5d54cc7.81374324'),
(12, 'Coordinación General', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f936d5d54cc7.81374324'),
(13, 'Los Llanos', '', '555', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93752862f37.68629936'),
(14, 'Asuntos Disciplinarios', '', '55555', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93752862f37.68629936'),
(15, 'Inspección y Vigilancia', '', '888', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93752862f37.68629936'),
(16, 'Denuncia', '', '555', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93752862f37.68629936'),
(17, 'Jefatura del Despacho', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93752862f37.68629936'),
(18, 'Coordinación General', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93752862f37.68629936'),
(19, 'Capital', '', '12', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93c28e4b980.70431916'),
(20, 'Central', '', '13', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93c28e4b980.70431916'),
(21, 'Occidental', '', '15', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93c28e4b980.70431916'),
(22, 'Oriental', '', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93c28e4b980.70431916'),
(23, 'Sur', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93c28e4b980.70431916'),
(24, 'Los Andes', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93c28e4b980.70431916'),
(25, 'Los Llanos', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93c28e4b980.70431916'),
(26, 'Asuntos Disciplinarios', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93c28e4b980.70431916'),
(27, 'Inspección y Vigilancia', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93c28e4b980.70431916'),
(28, 'Denuncia', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93c28e4b980.70431916'),
(29, 'Jefatura del Despacho', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93c28e4b980.70431916'),
(30, 'Coordinación General', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_68f93c28e4b980.70431916'),
(31, 'Capital', '', '14', '17', '17', '2', '7', 'SEPTIEMBRE', 'archivo_68fb8cc3c0e563.30106656'),
(32, 'Central', '', '17', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8cc3c0e563.30106656'),
(33, 'Occidental', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8cc3c0e563.30106656'),
(34, 'Oriental', '', '17', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8cc3c0e563.30106656'),
(35, 'Sur', '', '4', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8cc3c0e563.30106656'),
(36, 'Los Andes', '', '4', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8cc3c0e563.30106656'),
(37, 'Los Llanos', '', '4', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8cc3c0e563.30106656'),
(38, 'Asuntos Disciplinarios', '', '4', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8cc3c0e563.30106656'),
(39, 'Inspección y Vigilancia', '', '2', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8cc3c0e563.30106656'),
(40, 'Denuncia', '', '7', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8cc3c0e563.30106656'),
(41, 'Jefatura del Despacho', '', '7', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8cc3c0e563.30106656'),
(42, 'Coordinación General', '', '7', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8cc3c0e563.30106656'),
(43, 'Capital', '', '14', '17', '17', '2', '7', 'SEPTIEMBRE', 'archivo_68fb8d642c97f5.30663055'),
(44, 'Central', '', '17', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8d642c97f5.30663055'),
(45, 'Occidental', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8d642c97f5.30663055'),
(46, 'Oriental', '', '17', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8d642c97f5.30663055'),
(47, 'Sur', '', '4', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8d642c97f5.30663055'),
(48, 'Los Andes', '', '4', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8d642c97f5.30663055'),
(49, 'Los Llanos', '', '4', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8d642c97f5.30663055'),
(50, 'Asuntos Disciplinarios', '', '4', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8d642c97f5.30663055'),
(51, 'Inspección y Vigilancia', '', '2', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8d642c97f5.30663055'),
(52, 'Denuncia', '', '7', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8d642c97f5.30663055'),
(53, 'Jefatura del Despacho', '', '7', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8d642c97f5.30663055'),
(54, 'Coordinación General', '', '7', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8d642c97f5.30663055'),
(55, 'Capital', '', '14', '17', '17', '2', '7', 'SEPTIEMBRE', 'archivo_68fb8ed4108514.43017122'),
(56, 'Central', '', '17', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8ed4108514.43017122'),
(57, 'Occidental', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8ed4108514.43017122'),
(58, 'Oriental', '', '17', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8ed4108514.43017122'),
(59, 'Sur', '', '4', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8ed4108514.43017122'),
(60, 'Los Andes', '', '4', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8ed4108514.43017122'),
(61, 'Los Llanos', '', '4', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8ed4108514.43017122'),
(62, 'Asuntos Disciplinarios', '', '4', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8ed4108514.43017122'),
(63, 'Inspección y Vigilancia', '', '2', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8ed4108514.43017122'),
(64, 'Denuncia', '', '7', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8ed4108514.43017122'),
(65, 'Jefatura del Despacho', '', '7', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8ed4108514.43017122'),
(66, 'Coordinación General', '', '7', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8ed4108514.43017122'),
(67, 'Capital', '', '14', '17', '17', '2', '7', 'SEPTIEMBRE', 'archivo_68fb8eff4d0868.37306131'),
(68, 'Central', '', '17', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8eff4d0868.37306131'),
(69, 'Occidental', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8eff4d0868.37306131'),
(70, 'Oriental', '', '17', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8eff4d0868.37306131'),
(71, 'Sur', '', '4', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8eff4d0868.37306131'),
(72, 'Los Andes', '', '4', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8eff4d0868.37306131'),
(73, 'Los Llanos', '', '4', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8eff4d0868.37306131'),
(74, 'Asuntos Disciplinarios', '', '4', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8eff4d0868.37306131'),
(75, 'Inspección y Vigilancia', '', '2', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8eff4d0868.37306131'),
(76, 'Denuncia', '', '7', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8eff4d0868.37306131'),
(77, 'Jefatura del Despacho', '', '7', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8eff4d0868.37306131'),
(78, 'Coordinación General', '', '7', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fb8eff4d0868.37306131'),
(79, 'Capital', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba136afca08.60868005'),
(80, 'Central', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba136afca08.60868005'),
(81, 'Occidental', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba136afca08.60868005'),
(82, 'Oriental', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba136afca08.60868005'),
(83, 'Sur', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba136afca08.60868005'),
(84, 'Los Andes', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba136afca08.60868005'),
(85, 'Los Llanos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba136afca08.60868005'),
(86, 'Asuntos Disciplinarios', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba136afca08.60868005'),
(87, 'Inspección y Vigilancia', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba136afca08.60868005'),
(88, 'Denuncia', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba136afca08.60868005'),
(89, 'Jefatura del Despacho', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba136afca08.60868005'),
(90, 'Coordinación General', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba136afca08.60868005'),
(91, 'Capital', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba42fcfe605.50861055'),
(92, 'Central', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba42fcfe605.50861055'),
(93, 'Occidental', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba42fcfe605.50861055'),
(94, 'Oriental', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba42fcfe605.50861055'),
(95, 'Sur', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba42fcfe605.50861055'),
(96, 'Los Andes', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba42fcfe605.50861055'),
(97, 'Los Llanos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba42fcfe605.50861055'),
(98, 'Asuntos Disciplinarios', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba42fcfe605.50861055'),
(99, 'Inspección y Vigilancia', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba42fcfe605.50861055'),
(100, 'Denuncia', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba42fcfe605.50861055'),
(101, 'Jefatura del Despacho', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba42fcfe605.50861055'),
(102, 'Coordinación General', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fba42fcfe605.50861055'),
(103, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5d304371.46703488'),
(104, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5d304371.46703488'),
(105, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5d304371.46703488'),
(106, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5d304371.46703488'),
(107, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5d304371.46703488'),
(108, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5d304371.46703488'),
(109, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5d304371.46703488'),
(110, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5d304371.46703488'),
(111, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5d304371.46703488'),
(112, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5d304371.46703488'),
(113, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5d304371.46703488'),
(114, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5d304371.46703488'),
(115, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5fab6d02.34367360'),
(116, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5fab6d02.34367360'),
(117, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5fab6d02.34367360'),
(118, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5fab6d02.34367360'),
(119, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5fab6d02.34367360'),
(120, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5fab6d02.34367360'),
(121, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5fab6d02.34367360'),
(122, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5fab6d02.34367360'),
(123, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5fab6d02.34367360'),
(124, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5fab6d02.34367360'),
(125, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5fab6d02.34367360'),
(126, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca5fab6d02.34367360'),
(127, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca63a0cb73.98732937'),
(128, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca63a0cb73.98732937'),
(129, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca63a0cb73.98732937'),
(130, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca63a0cb73.98732937'),
(131, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca63a0cb73.98732937'),
(132, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca63a0cb73.98732937'),
(133, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca63a0cb73.98732937'),
(134, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca63a0cb73.98732937'),
(135, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca63a0cb73.98732937'),
(136, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca63a0cb73.98732937'),
(137, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca63a0cb73.98732937'),
(138, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca63a0cb73.98732937'),
(139, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca92914cd8.85757915'),
(140, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca92914cd8.85757915'),
(141, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca92914cd8.85757915'),
(142, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca92914cd8.85757915'),
(143, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca92914cd8.85757915'),
(144, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca92914cd8.85757915'),
(145, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca92914cd8.85757915'),
(146, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca92914cd8.85757915'),
(147, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca92914cd8.85757915'),
(148, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca92914cd8.85757915'),
(149, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca92914cd8.85757915'),
(150, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbca92914cd8.85757915'),
(151, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(152, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(153, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(154, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(155, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(156, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(157, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(158, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(159, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(160, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(161, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(162, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(163, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(164, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(165, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(166, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(167, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(168, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(169, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(170, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(171, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(172, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(173, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(174, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(175, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(176, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(177, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(178, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(179, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(180, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(181, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(182, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(183, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(184, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(185, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(186, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(187, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(188, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(189, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(190, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(191, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(192, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(193, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(194, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(195, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(196, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(197, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(198, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(199, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(200, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(201, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(202, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(203, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(204, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(205, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(206, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(207, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(208, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(209, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(210, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(211, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(212, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(213, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(214, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(215, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(216, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(217, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(218, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(219, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(220, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(221, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(222, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(223, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(224, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(225, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(226, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(227, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(228, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(229, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(230, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(231, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(232, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(233, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(234, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(235, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(236, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(237, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(238, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(239, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(240, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(241, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(242, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(243, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(244, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(245, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(246, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(247, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(248, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(249, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(250, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(251, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(252, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(253, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(254, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(255, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(256, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(257, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(258, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(259, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(260, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(261, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(262, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(263, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(264, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(265, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(266, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(267, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(268, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(269, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(270, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(271, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(272, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(273, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(274, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(275, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(276, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(277, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(278, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(279, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(280, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(281, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(282, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(283, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(284, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(285, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(286, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(287, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(288, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(289, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(290, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(291, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(292, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(293, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(294, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(295, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(296, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(297, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(298, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(299, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(300, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(301, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(302, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(303, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(304, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(305, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(306, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(307, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(308, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(309, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(310, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(311, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(312, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(313, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(314, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(315, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(316, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(317, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(318, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(319, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(320, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(321, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(322, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(323, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(324, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(325, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(326, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(327, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(328, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(329, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(330, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(331, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(332, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(333, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(334, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(335, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(336, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(337, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(338, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(339, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(340, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(341, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(342, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(343, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(344, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(345, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(346, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(347, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(348, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(349, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(350, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(351, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(352, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(353, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(354, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(355, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(356, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(357, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(358, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(359, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(360, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(361, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(362, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(363, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(364, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(365, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(366, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(367, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(368, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(369, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(370, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(371, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(372, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(373, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(374, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(375, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(376, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(377, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(378, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(379, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(380, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(381, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(382, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(383, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(384, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(385, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(386, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(387, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(388, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(389, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(390, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(391, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(392, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(393, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(394, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(395, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(396, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(397, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(398, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(399, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(400, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(401, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(402, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(403, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(404, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(405, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(406, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(407, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(408, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(409, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(410, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(411, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(412, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(413, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(414, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(415, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(416, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(417, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(418, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(419, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(420, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(421, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(422, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(423, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(424, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(425, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(426, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(427, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(428, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(429, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(430, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(431, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(432, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(433, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(434, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(435, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(436, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(437, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(438, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(439, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(440, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(441, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(442, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(443, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(444, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(445, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(446, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(447, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(448, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(449, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(450, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(451, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(452, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(453, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(454, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(455, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(456, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(457, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(458, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(459, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(460, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(461, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(462, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(463, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(464, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(465, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(466, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(467, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(468, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(469, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(470, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(471, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(472, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(473, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(474, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(475, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(476, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(477, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(478, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(479, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(480, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(481, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(482, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(483, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(484, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(485, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(486, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(487, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(488, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(489, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(490, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(491, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(492, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(493, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(494, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217');
INSERT INTO `archivo` (`id`, `actuaciones`, `expedientes`, `primera_semana`, `segunda_semana`, `tercera_semana`, `cuarta_semana`, `quinta_semana`, `mes`, `codigo_operacion`) VALUES
(495, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(496, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(497, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(498, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(499, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(500, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(501, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(502, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(503, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(504, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(505, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(506, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(507, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(508, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(509, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(510, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(511, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(512, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(513, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(514, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(515, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(516, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(517, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(518, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(519, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(520, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(521, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(522, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(523, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(524, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(525, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(526, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(527, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(528, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(529, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(530, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(531, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(532, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(533, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(534, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(535, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(536, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(537, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(538, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(539, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(540, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(541, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(542, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(543, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(544, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(545, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(546, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(547, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(548, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(549, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(550, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(551, 'Sur', 'Préstamo', '14', '14', '14', '14', '14', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(552, 'Los Andes', 'Préstamo', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(553, 'Los Llanos', 'Préstamo', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(554, 'Asuntos Disciplinarios', 'Préstamo', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(555, 'Inspección y Vigilancia', 'Préstamo', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(556, 'Denuncia', 'Préstamo', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(557, 'Jefatura del Despacho', 'Préstamo', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(558, 'Coordinación General', 'Préstamo', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(559, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(560, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(561, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(562, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(563, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(564, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(565, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(566, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(567, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(568, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(569, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(570, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(571, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(572, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(573, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(574, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(575, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(576, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(577, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(578, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(579, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(580, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(581, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(582, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(583, 'Capital', 'Préstamo', '7', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(584, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(585, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(586, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(587, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(588, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(589, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(590, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(591, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(592, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(593, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(594, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(595, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(596, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(597, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(598, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(599, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(600, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(601, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(602, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(603, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(604, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(605, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(606, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(607, 'Capital', 'Préstamo', '1', '1', '1', '1', '1', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(608, 'Central', 'Préstamo', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(609, 'Occidental', 'Préstamo', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(610, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(611, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(612, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(613, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(614, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(615, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(616, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(617, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(618, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(619, 'Capital', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(620, 'Central', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(621, 'Occidental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(622, 'Oriental', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(623, 'Sur', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(624, 'Los Andes', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(625, 'Los Llanos', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(626, 'Asuntos Disciplinarios', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(627, 'Inspección y Vigilancia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(628, 'Denuncia', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(629, 'Jefatura del Despacho', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(630, 'Coordinación General', 'Préstamo', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `archivo2`
--

CREATE TABLE `archivo2` (
  `id` int(100) NOT NULL,
  `actuaciones` varchar(100) NOT NULL,
  `expedientes` varchar(100) NOT NULL,
  `primera_semana` varchar(100) NOT NULL,
  `segunda_semana` varchar(100) NOT NULL,
  `tercera_semana` varchar(100) NOT NULL,
  `cuarta_semana` varchar(100) NOT NULL,
  `quinta_semana` varchar(100) NOT NULL,
  `mes` varchar(100) DEFAULT NULL,
  `codigo_operacion` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `archivo2`
--

INSERT INTO `archivo2` (`id`, `actuaciones`, `expedientes`, `primera_semana`, `segunda_semana`, `tercera_semana`, `cuarta_semana`, `quinta_semana`, `mes`, `codigo_operacion`) VALUES
(1, 'Capital', 'Devolución', '14', '14', '14', '14', '14', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(2, 'Central', 'Devolución', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(3, 'Occidental', 'Devolución', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(4, 'Oriental', 'Devolución', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(5, 'Sur', 'Devolución', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(6, 'Los Andes', 'Devolución', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(7, 'Los Llanos', 'Devolución', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(8, 'Asuntos Disciplinarios', 'Devolución', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(9, 'Inspección y Vigilancia', 'Devolución', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(10, 'Denuncia', 'Devolución', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(11, 'Jefatura del Despacho', 'Devolución', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(12, 'Coordinación General', 'Devolución', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbcd2e3d6860.26346498'),
(13, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(14, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(15, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(16, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(17, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(18, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(19, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(20, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(21, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(22, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(23, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(24, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd30a8afdf0.44711428'),
(25, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(26, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(27, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(28, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(29, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(30, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(31, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(32, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(33, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(34, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(35, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(36, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39bbf9aa6.13179269'),
(37, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(38, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(39, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(40, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(41, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(42, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(43, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(44, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(45, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(46, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(47, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(48, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd39d7fccb3.45428177'),
(49, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(50, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(51, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(52, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(53, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(54, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(55, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(56, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(57, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(58, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(59, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(60, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd3b89160c4.80652300'),
(61, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(62, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(63, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(64, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(65, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(66, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(67, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(68, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(69, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(70, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(71, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(72, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45625bb15.49556794'),
(73, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(74, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(75, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(76, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(77, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(78, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(79, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(80, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(81, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(82, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(83, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(84, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd45c363557.11158362'),
(85, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(86, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(87, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(88, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(89, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(90, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(91, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(92, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(93, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(94, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(95, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(96, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd47bc73ba8.01685292'),
(97, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(98, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(99, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(100, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(101, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(102, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(103, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(104, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(105, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(106, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(107, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(108, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd5f806d704.72824179'),
(109, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(110, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(111, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(112, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(113, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(114, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(115, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(116, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(117, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(118, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(119, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(120, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd618b971c8.91646065'),
(121, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(122, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(123, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(124, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(125, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(126, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(127, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(128, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(129, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(130, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(131, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(132, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(133, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(134, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(135, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(136, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(137, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(138, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(139, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(140, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(141, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(142, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(143, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(144, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(145, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(146, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(147, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(148, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(149, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(150, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(151, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(152, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(153, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(154, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(155, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(156, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(157, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(158, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(159, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(160, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(161, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(162, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(163, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(164, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(165, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(166, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(167, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(168, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(169, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(170, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(171, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(172, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(173, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(174, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(175, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(176, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(177, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(178, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(179, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(180, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(181, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(182, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(183, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(184, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(185, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(186, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(187, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(188, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(189, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(190, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(191, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(192, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(193, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(194, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(195, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(196, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(197, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(198, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(199, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(200, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(201, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(202, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(203, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(204, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(205, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(206, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(207, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(208, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(209, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(210, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(211, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(212, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(213, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(214, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(215, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(216, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(217, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(218, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(219, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(220, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(221, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(222, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(223, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(224, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(225, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(226, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(227, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(228, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(229, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(230, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(231, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(232, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(233, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(234, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(235, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(236, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(237, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(238, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(239, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(240, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(241, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(242, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(243, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(244, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(245, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(246, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(247, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(248, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(249, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(250, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(251, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(252, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(253, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(254, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(255, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(256, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(257, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(258, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(259, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(260, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(261, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(262, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(263, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(264, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(265, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(266, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(267, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(268, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(269, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(270, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(271, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(272, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(273, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(274, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(275, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(276, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(277, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(278, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(279, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(280, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(281, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(282, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(283, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(284, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(285, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(286, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(287, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(288, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(289, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(290, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(291, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(292, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(293, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(294, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(295, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(296, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(297, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(298, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(299, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(300, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(301, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(302, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(303, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(304, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(305, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(306, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(307, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(308, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(309, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(310, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(311, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(312, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(313, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(314, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(315, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(316, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(317, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(318, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(319, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(320, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(321, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(322, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(323, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(324, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(325, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(326, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(327, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(328, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(329, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(330, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(331, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(332, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(333, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(334, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(335, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(336, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(337, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(338, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(339, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(340, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(341, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(342, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(343, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(344, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(345, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(346, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(347, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(348, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(349, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(350, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(351, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(352, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(353, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(354, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(355, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(356, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(357, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(358, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(359, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(360, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(361, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(362, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(363, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(364, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(365, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(366, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(367, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(368, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(369, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(370, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(371, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(372, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(373, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(374, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(375, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(376, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(377, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(378, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(379, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(380, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(381, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(382, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(383, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(384, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(385, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(386, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(387, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(388, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(389, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(390, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(391, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(392, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(393, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(394, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(395, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(396, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(397, 'Capital', 'Devolución', '7', '7', '7', '7', '7', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(398, 'Central', 'Devolución', '7', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(399, 'Occidental', 'Devolución', '7', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(400, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(401, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(402, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(403, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(404, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(405, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(406, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(407, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(408, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(409, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(410, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(411, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(412, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(413, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(414, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(415, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(416, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(417, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(418, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(419, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(420, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(421, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(422, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(423, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(424, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(425, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(426, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(427, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(428, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(429, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(430, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(431, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(432, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(433, 'Capital', 'Devolución', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(434, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(435, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(436, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(437, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(438, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(439, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(440, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(441, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(442, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(443, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(444, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(445, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(446, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(447, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(448, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(449, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(450, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(451, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(452, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(453, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(454, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(455, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(456, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(457, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(458, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(459, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(460, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(461, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(462, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(463, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(464, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(465, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(466, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(467, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(468, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(469, 'Capital', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(470, 'Central', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(471, 'Occidental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(472, 'Oriental', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(473, 'Sur', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(474, 'Los Andes', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(475, 'Los Llanos', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(476, 'Asuntos Disciplinarios', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(477, 'Inspección y Vigilancia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(478, 'Denuncia', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698');
INSERT INTO `archivo2` (`id`, `actuaciones`, `expedientes`, `primera_semana`, `segunda_semana`, `tercera_semana`, `cuarta_semana`, `quinta_semana`, `mes`, `codigo_operacion`) VALUES
(479, 'Jefatura del Despacho', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(480, 'Coordinación General', 'Devolución', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `archivo3`
--

CREATE TABLE `archivo3` (
  `id` int(100) NOT NULL,
  `actuaciones` varchar(100) NOT NULL,
  `expedientes` varchar(100) NOT NULL,
  `primera_semana` varchar(100) NOT NULL,
  `segunda_semana` varchar(100) NOT NULL,
  `tercera_semana` varchar(100) NOT NULL,
  `cuarta_semana` varchar(100) NOT NULL,
  `quinta_semana` varchar(100) NOT NULL,
  `mes` varchar(100) NOT NULL,
  `codigo_operacion` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `archivo3`
--

INSERT INTO `archivo3` (`id`, `actuaciones`, `expedientes`, `primera_semana`, `segunda_semana`, `tercera_semana`, `cuarta_semana`, `quinta_semana`, `mes`, `codigo_operacion`) VALUES
(1, 'Nuevos', '', '1', '1', '1', '1', '1', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(2, 'Con informe final', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(3, 'Digitalizados', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(4, 'En resguardo', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_68fbd6a1e8b925.27932927'),
(5, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(6, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(7, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(8, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903863290b493.31064449'),
(9, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(10, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(11, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(12, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903883ebfeaa3.02607375'),
(13, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(14, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(15, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(16, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388472f5691.03459584'),
(17, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(18, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(19, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(20, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690388534471b0.20451159'),
(21, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(22, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(23, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(24, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038910a77e90.80912288'),
(25, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(26, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(27, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(28, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6903898928c581.12653956'),
(29, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(30, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(31, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(32, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690389b9108ca1.04505603'),
(33, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(34, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(35, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(36, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a1dd15dd5.41803385'),
(37, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(38, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(39, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(40, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038a86b2f890.80877523'),
(41, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(42, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(43, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(44, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038b8509f5d2.15897810'),
(45, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(46, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(47, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(48, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038c2931cf88.60853842'),
(49, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(50, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(51, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(52, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_69038ce4b18760.18715652'),
(53, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(54, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(55, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(56, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c3dd6b17b4.89969536'),
(57, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(58, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(59, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(60, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c40d7cfe79.55201209'),
(61, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(62, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(63, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(64, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c4e6b78a96.90524083'),
(65, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(66, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(67, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(68, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c56b622579.01601423'),
(69, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(70, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(71, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(72, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(73, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(74, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(75, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(76, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(77, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(78, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(79, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(80, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(81, 'Nuevos', '', '14', '1', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(82, 'Con informe final', '', '4', '14', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(83, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(84, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(85, 'Nuevos', '', '2', '2', '2', '2', '2', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(86, 'Con informe final', '', '2', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(87, 'Digitalizados', '', '2', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(88, 'En resguardo', '', '2', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(89, 'Nuevos', '', '3', '3', '3', '3', '3', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(90, 'Con informe final', '', '3', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(91, 'Digitalizados', '', '3', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(92, 'En resguardo', '', '3', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(93, 'Nuevos', '', '4', '4', '4', '4', '4', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(94, 'Con informe final', '', '4', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(95, 'Digitalizados', '', '4', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(96, 'En resguardo', '', '4', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(97, 'Nuevos', '', '1', '1', '1', '1', '1', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(98, 'Con informe final', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(99, 'Digitalizados', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(100, 'En resguardo', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(101, 'Nuevos', '', '1', '1', '1', '1', '1', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(102, 'Con informe final', '', '1', '1', '1', '1', '1', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(103, 'Digitalizados', '', '1', '1', '1', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(104, 'En resguardo', '', '1', '1', '1', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(105, 'Nuevos', '', '14', '1', '4', '1', '4', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(106, 'Con informe final', '', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(107, 'Digitalizados', '', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(108, 'En resguardo', '', '14', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(109, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(110, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(111, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(112, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(113, 'Nuevos', '', '1', '1', '1', '1', '1', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(114, 'Con informe final', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(115, 'Digitalizados', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(116, 'En resguardo', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(117, 'Nuevos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(118, 'Con informe final', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(119, 'Digitalizados', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(120, 'En resguardo', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `archivo4`
--

CREATE TABLE `archivo4` (
  `id` int(100) NOT NULL,
  `actuaciones` varchar(100) NOT NULL,
  `expedientes` varchar(100) NOT NULL,
  `primera_semana` varchar(100) NOT NULL,
  `segunda_semana` varchar(100) NOT NULL,
  `tercera_semana` varchar(100) NOT NULL,
  `cuarta_semana` varchar(100) NOT NULL,
  `quinta_semana` varchar(100) NOT NULL,
  `mes` varchar(100) NOT NULL,
  `codigo_operacion` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `archivo4`
--

INSERT INTO `archivo4` (`id`, `actuaciones`, `expedientes`, `primera_semana`, `segunda_semana`, `tercera_semana`, `cuarta_semana`, `quinta_semana`, `mes`, `codigo_operacion`) VALUES
(1, 'Jueces', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(2, 'Denunciantes', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(3, 'Jueces', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(4, 'Denunciantes', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(5, 'Jueces', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(6, 'Denunciantes', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(7, 'Jueces', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(8, 'Denunciantes', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(9, 'Jueces', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(10, 'Denunciantes', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(11, 'Jueces', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(12, 'Denunciantes', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(13, 'Jueces', 'Externos', '6', '6', '6', '6', '6', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(14, 'Denunciantes', 'Externos', '6', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(15, 'Jueces', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(16, 'Denunciantes', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(17, 'Jueces', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(18, 'Denunciantes', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(19, 'Jueces', 'Externos', '7', '7', '7', '7', '7', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(20, 'Denunciantes', 'Externos', '7', '7', '7', '7', '7', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(21, 'Jueces', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(22, 'Denunciantes', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(23, 'Jueces', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(24, 'Denunciantes', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(25, 'Jueces', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(26, 'Denunciantes', 'Externos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `archivo5`
--

CREATE TABLE `archivo5` (
  `id` int(100) NOT NULL,
  `actuaciones` varchar(100) NOT NULL,
  `expedientes` varchar(100) NOT NULL,
  `primera_semana` varchar(100) NOT NULL,
  `segunda_semana` varchar(100) NOT NULL,
  `tercera_semana` varchar(100) NOT NULL,
  `cuarta_semana` varchar(100) NOT NULL,
  `quinta_semana` varchar(100) NOT NULL,
  `mes` varchar(100) NOT NULL,
  `codigo_operacion` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `archivo5`
--

INSERT INTO `archivo5` (`id`, `actuaciones`, `expedientes`, `primera_semana`, `segunda_semana`, `tercera_semana`, `cuarta_semana`, `quinta_semana`, `mes`, `codigo_operacion`) VALUES
(1, 'Masculino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(2, 'Femenino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(3, 'Masculino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(4, 'Femenino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(5, 'Masculino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(6, 'Femenino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(7, 'Masculino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(8, 'Femenino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(9, 'Masculino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(10, 'Femenino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(11, 'Masculino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(12, 'Femenino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(13, 'Masculino', 'Genero', '1', '1', '1', '1', '1', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(14, 'Femenino', 'Genero', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(15, 'Masculino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(16, 'Femenino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(17, 'Masculino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(18, 'Femenino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(19, 'Masculino', 'Genero', '17', '17', '15', '14', '1', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(20, 'Femenino', 'Genero', '17', '17', '15', '14', '1', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(21, 'Masculino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(22, 'Femenino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(23, 'Masculino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(24, 'Femenino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(25, 'Masculino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(26, 'Femenino', 'Genero', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `archivo6`
--

CREATE TABLE `archivo6` (
  `id` int(100) NOT NULL,
  `actuaciones` varchar(100) NOT NULL,
  `expedientes` varchar(100) NOT NULL,
  `primera_semana` varchar(100) NOT NULL,
  `segunda_semana` varchar(100) NOT NULL,
  `tercera_semana` varchar(100) NOT NULL,
  `cuarta_semana` varchar(100) NOT NULL,
  `quinta_semana` varchar(100) NOT NULL,
  `mes` varchar(100) NOT NULL,
  `codigo_operacion` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `archivo6`
--

INSERT INTO `archivo6` (`id`, `actuaciones`, `expedientes`, `primera_semana`, `segunda_semana`, `tercera_semana`, `cuarta_semana`, `quinta_semana`, `mes`, `codigo_operacion`) VALUES
(1, 'Usuarios internos atendidos', 'Internos', '14', '14', '4', '4', '1', 'SEPTIEMBRE', 'archivo_6904c65a59a859.26857312'),
(2, 'Usuarios internos atendidos', 'Internos', '14', '1', '1', '7', '7', 'SEPTIEMBRE', 'archivo_6904c8e9243739.68251217'),
(3, 'Usuarios internos atendidos', 'Internos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(4, 'Usuarios internos atendidos', 'Internos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(5, 'Usuarios internos atendidos', 'Internos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(6, 'Usuarios internos atendidos', 'Internos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(7, 'Usuarios internos atendidos', 'Internos', '2', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(8, 'Usuarios internos atendidos', 'Internos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(9, 'Usuarios internos atendidos', 'Internos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(10, 'Usuarios internos atendidos', 'Internos', '2', '2', '2', '2', '2', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(11, 'Usuarios internos atendidos', 'Internos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(12, 'Usuarios internos atendidos', 'Internos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(13, 'Usuarios internos atendidos', 'Internos', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `archivo7`
--

CREATE TABLE `archivo7` (
  `id` int(100) NOT NULL,
  `actuaciones` varchar(100) NOT NULL,
  `expedientes` varchar(100) NOT NULL,
  `primera_semana` varchar(100) NOT NULL,
  `segunda_semana` varchar(100) NOT NULL,
  `tercera_semana` varchar(100) NOT NULL,
  `cuarta_semana` varchar(100) NOT NULL,
  `quinta_semana` varchar(100) NOT NULL,
  `mes` varchar(100) NOT NULL,
  `codigo_operacion` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `archivo7`
--

INSERT INTO `archivo7` (`id`, `actuaciones`, `expedientes`, `primera_semana`, `segunda_semana`, `tercera_semana`, `cuarta_semana`, `quinta_semana`, `mes`, `codigo_operacion`) VALUES
(1, 'Solicitud de copias simples', '', '14', '17', '17', '17', '1', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(2, 'Solicitud de copias certificadas', '', '1', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(3, 'Escritos de descargos', '', '4', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(4, 'Diligencias consignadas', '', '1', '1', '4', '1', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(5, 'Desincorporación de documentación administrativa (legajos)', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(6, 'Desincorporación de expedientes', '', '1', '1', '1', '1', '1', 'SEPTIEMBRE', 'archivo_6904c9c442ab08.05081524'),
(7, 'Solicitud de copias simples', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(8, 'Solicitud de copias certificadas', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(9, 'Escritos de descargos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(10, 'Diligencias consignadas', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(11, 'Desincorporación de documentación administrativa (legajos)', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(12, 'Desincorporación de expedientes', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a485c765f75.30343797'),
(13, 'Solicitud de copias simples', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(14, 'Solicitud de copias certificadas', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(15, 'Escritos de descargos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(16, 'Diligencias consignadas', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(17, 'Desincorporación de documentación administrativa (legajos)', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(18, 'Desincorporación de expedientes', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4897654e70.32738064'),
(19, 'Solicitud de copias simples', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(20, 'Solicitud de copias certificadas', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(21, 'Escritos de descargos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(22, 'Diligencias consignadas', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(23, 'Desincorporación de documentación administrativa (legajos)', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(24, 'Desincorporación de expedientes', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4973556876.09252148'),
(25, 'Solicitud de copias simples', '', '3', '3', '3', '3', '3', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(26, 'Solicitud de copias certificadas', '', '3', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(27, 'Escritos de descargos', '', '3', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(28, 'Diligencias consignadas', '', '3', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(29, 'Desincorporación de documentación administrativa (legajos)', '', '3', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(30, 'Desincorporación de expedientes', '', '3', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4c72cb4224.16687239'),
(31, 'Solicitud de copias simples', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(32, 'Solicitud de copias certificadas', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(33, 'Escritos de descargos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(34, 'Diligencias consignadas', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(35, 'Desincorporación de documentación administrativa (legajos)', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(36, 'Desincorporación de expedientes', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4cebc24a41.70771397'),
(37, 'Solicitud de copias simples', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(38, 'Solicitud de copias certificadas', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(39, 'Escritos de descargos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(40, 'Diligencias consignadas', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(41, 'Desincorporación de documentación administrativa (legajos)', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(42, 'Desincorporación de expedientes', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4d1f18ddb6.21182861'),
(43, 'Solicitud de copias simples', '', '11', '1', '1', '1', '1', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(44, 'Solicitud de copias certificadas', '', '11', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(45, 'Escritos de descargos', '', '11', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(46, 'Diligencias consignadas', '', '11', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(47, 'Desincorporación de documentación administrativa (legajos)', '', '11', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(48, 'Desincorporación de expedientes', '', '11', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a4eec2d5955.92858108'),
(49, 'Solicitud de copias simples', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(50, 'Solicitud de copias certificadas', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(51, 'Escritos de descargos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(52, 'Diligencias consignadas', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(53, 'Desincorporación de documentación administrativa (legajos)', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(54, 'Desincorporación de expedientes', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690a5448d341a3.69732538'),
(55, 'Solicitud de copias simples', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(56, 'Solicitud de copias certificadas', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(57, 'Escritos de descargos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(58, 'Diligencias consignadas', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(59, 'Desincorporación de documentación administrativa (legajos)', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(60, 'Desincorporación de expedientes', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b6795d9fcf2.88095445'),
(61, 'Solicitud de copias simples', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(62, 'Solicitud de copias certificadas', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(63, 'Escritos de descargos', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(64, 'Diligencias consignadas', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(65, 'Desincorporación de documentación administrativa (legajos)', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698'),
(66, 'Desincorporación de expedientes', '', '', '', '', '', '', 'SEPTIEMBRE', 'archivo_690b9c2e46fd72.22072698');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asesoria`
--

CREATE TABLE `asesoria` (
  `id` int(100) NOT NULL,
  `actuaciones` varchar(500) NOT NULL,
  `primera_semana` varchar(100) NOT NULL,
  `segunda_semana` varchar(100) NOT NULL,
  `tercera_semana` varchar(100) NOT NULL,
  `cuarta_semana` varchar(100) NOT NULL,
  `quinta_semana` varchar(100) NOT NULL,
  `total` varchar(100) NOT NULL,
  `mes` varchar(100) NOT NULL,
  `fecha` varchar(50) DEFAULT NULL,
  `asunto` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `asesoria`
--

INSERT INTO `asesoria` (`id`, `actuaciones`, `primera_semana`, `segunda_semana`, `tercera_semana`, `cuarta_semana`, `quinta_semana`, `total`, `mes`, `fecha`, `asunto`) VALUES
(1, 'Opinión Jurídica / Dictamen', '7', '8', '4', '4', '0', '23', 'SEPTIEMBRE', NULL, NULL),
(2, 'Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)', '4', '1', '7', '0', '0', '12', 'SEPTIEMBRE', NULL, NULL),
(3, 'Otras Opiniones de carácter Jurídico', '7', '7', '1', '7', '7', '29', 'SEPTIEMBRE', NULL, NULL),
(4, 'Representación a la IGT', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(5, 'Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(6, 'Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(7, 'Revisión de proyectos', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(8, 'Leyes', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(9, 'Reglamentos', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(10, 'Convenios o Contratos', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(11, 'Otros', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(12, 'Recopilación y sistematización', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(13, 'Legislación', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(14, 'Jurisprudencia', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(15, 'Asesorías Jurídicas y Consultas (Informes al Despacho)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(16, 'Revisión de la fundamentación de actos conclusivos (Excepcional)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(17, 'Otras actividades excepcionales (asignadas por el Despacho)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(18, 'Opinión Jurídica / Dictamen', '1', '1', '4', '7', '4', '18', 'SEPTIEMBRE', NULL, NULL),
(19, 'Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(20, 'Otras Opiniones de carácter Jurídico', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(21, 'Representación a la IGT', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(22, 'Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(23, 'Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(24, 'Revisión de proyectos', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(25, 'Leyes', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(26, 'Reglamentos', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(27, 'Convenios o Contratos', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(28, 'Otros', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(29, 'Recopilación y sistematización', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(30, 'Legislación', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(31, 'Jurisprudencia', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(32, 'Asesorías Jurídicas y Consultas (Informes al Despacho)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(33, 'Revisión de la fundamentación de actos conclusivos (Excepcional)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(34, 'Otras actividades excepcionales (asignadas por el Despacho)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(35, 'Opinión Jurídica / Dictamen', '1', '1', '4', '7', '4', '18', 'OCTUBRE', NULL, NULL),
(36, 'Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)', '0', '0', '0', '0', '0', '0', 'OCTUBRE', NULL, NULL),
(37, 'Otras Opiniones de carácter Jurídico', '0', '0', '0', '0', '0', '0', 'OCTUBRE', NULL, NULL),
(38, 'Representación a la IGT', '0', '0', '0', '0', '0', '0', 'OCTUBRE', NULL, NULL),
(39, 'Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)', '0', '0', '0', '0', '0', '0', 'OCTUBRE', NULL, NULL),
(40, 'Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)', '0', '0', '0', '0', '0', '0', 'OCTUBRE', NULL, NULL),
(41, 'Revisión de proyectos', '0', '0', '0', '0', '0', '0', 'OCTUBRE', NULL, NULL),
(42, 'Leyes', '0', '0', '0', '0', '0', '0', 'OCTUBRE', NULL, NULL),
(43, 'Reglamentos', '0', '0', '0', '0', '0', '0', 'OCTUBRE', NULL, NULL),
(44, 'Convenios o Contratos', '0', '0', '0', '0', '0', '0', 'OCTUBRE', NULL, NULL),
(45, 'Otros', '0', '0', '0', '0', '0', '0', 'OCTUBRE', NULL, NULL),
(46, 'Recopilación y sistematización', '0', '0', '0', '0', '0', '0', 'OCTUBRE', NULL, NULL),
(47, 'Legislación', '0', '0', '0', '0', '0', '0', 'OCTUBRE', NULL, NULL),
(48, 'Jurisprudencia', '0', '0', '0', '0', '0', '0', 'OCTUBRE', NULL, NULL),
(49, 'Asesorías Jurídicas y Consultas (Informes al Despacho)', '0', '0', '0', '0', '0', '0', 'OCTUBRE', NULL, NULL),
(50, 'Revisión de la fundamentación de actos conclusivos (Excepcional)', '0', '0', '0', '0', '0', '0', 'OCTUBRE', NULL, NULL),
(51, 'Otras actividades excepcionales (asignadas por el Despacho)', '0', '0', '0', '0', '0', '0', 'OCTUBRE', NULL, NULL),
(52, 'Opinión Jurídica / Dictamen', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(53, 'Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(54, 'Otras Opiniones de carácter Jurídico', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(55, 'Representación a la IGT', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(56, 'Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(57, 'Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(58, 'Revisión de proyectos', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(59, 'Leyes', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(60, 'Reglamentos', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(61, 'Convenios o Contratos', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(62, 'Otros', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(63, 'Recopilación y sistematización', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(64, 'Legislación', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(65, 'Jurisprudencia', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(66, 'Asesorías Jurídicas y Consultas (Informes al Despacho)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(67, 'Revisión de la fundamentación de actos conclusivos (Excepcional)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(68, 'Otras actividades excepcionales (asignadas por el Despacho)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(69, 'Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)', '1', '7', '7', '7', '0', '22', 'NOVIEMBRE', NULL, NULL),
(70, 'Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)', '0', '0', '0', '0', '0', '0', 'NOVIEMBRE', NULL, NULL),
(71, 'Otras Opiniones de carácter Jurídico', '0', '0', '0', '0', '0', '0', 'NOVIEMBRE', NULL, NULL),
(72, 'Representación a la IGT', '0', '0', '0', '0', '0', '0', 'NOVIEMBRE', NULL, NULL),
(73, 'Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)', '0', '0', '0', '0', '0', '0', 'NOVIEMBRE', NULL, NULL),
(74, 'Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)', '0', '0', '0', '0', '0', '0', 'NOVIEMBRE', NULL, NULL),
(75, 'Revisión de proyectos', '0', '0', '0', '0', '0', '0', 'NOVIEMBRE', NULL, NULL),
(76, 'Leyes', '0', '0', '0', '0', '0', '0', 'NOVIEMBRE', NULL, NULL),
(77, 'Reglamentos', '0', '0', '0', '0', '0', '0', 'NOVIEMBRE', NULL, NULL),
(78, 'Convenios o Contratos', '0', '0', '0', '0', '0', '0', 'NOVIEMBRE', NULL, NULL),
(79, 'Otros', '0', '0', '0', '0', '0', '0', 'NOVIEMBRE', NULL, NULL),
(80, 'Recopilación y sistematización', '0', '0', '0', '0', '0', '0', 'NOVIEMBRE', NULL, NULL),
(81, 'Legislación', '0', '0', '0', '0', '0', '0', 'NOVIEMBRE', NULL, NULL),
(82, 'Jurisprudencia', '0', '0', '0', '0', '0', '0', 'NOVIEMBRE', NULL, NULL),
(83, 'Asesorías Jurídicas y Consultas (Informes al Despacho)', '0', '0', '0', '0', '0', '0', 'NOVIEMBRE', NULL, NULL),
(84, 'Revisión de la fundamentación de actos conclusivos (Excepcional)', '0', '0', '0', '0', '0', '0', 'NOVIEMBRE', NULL, NULL),
(85, 'Otras actividades excepcionales (asignadas por el Despacho)', '0', '0', '0', '0', '0', '0', 'NOVIEMBRE', NULL, NULL),
(87, '', '', '', '', '', '', '', '', NULL, NULL),
(88, '', '', '', '', '', '', '', '', NULL, NULL),
(89, '', '', '', '', '', '', '', '', NULL, NULL),
(90, '', '', '', '', '', '', '', '', NULL, NULL),
(91, '', '', '', '', '', '', '', '', NULL, NULL),
(92, '', '', '', '', '', '', '', '', NULL, NULL),
(93, '', '', '', '', '', '', '', '', NULL, NULL),
(94, '', '', '', '', '', '', '', '', NULL, NULL),
(95, '', '', '', '', '', '', '', '', NULL, NULL),
(96, 'Opinión Jurídica / Dictamen', '1', '12', '78', '45', '13', '150', 'SEPTIEMBRE', NULL, NULL),
(97, 'Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(98, 'Otras Opiniones de carácter Jurídico', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(99, 'Representación a la IGT', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(100, 'Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(101, 'Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(102, 'Revisión de proyectos', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(103, 'Leyes', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(104, 'Reglamentos', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(105, 'Convenios o Contratos', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(106, 'Otros', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(107, 'Recopilación y sistematización', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(108, 'Legislación', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(109, 'Jurisprudencia', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(110, 'Asesorías Jurídicas y Consultas (Informes al Despacho)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(111, 'Revisión de la fundamentación de actos conclusivos (Excepcional)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(112, 'Otras actividades excepcionales (asignadas por el Despacho)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(113, 'Opinión Jurídica / Dictamen', '14', '0', '0', '0', '0', '14', 'SEPTIEMBRE', NULL, NULL),
(114, 'Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)', '1', '0', '0', '0', '0', '1', 'SEPTIEMBRE', NULL, NULL),
(115, 'Otras Opiniones de carácter Jurídico', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(116, 'Representación a la IGT', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(117, 'Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(118, 'Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(119, 'Revisión de proyectos', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(120, 'Leyes', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(121, 'Reglamentos', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(122, 'Convenios o Contratos', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(123, 'Otros', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(124, 'Recopilación y sistematización', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(125, 'Legislación', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(126, 'Jurisprudencia', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(127, 'Asesorías Jurídicas y Consultas (Informes al Despacho)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(128, 'Revisión de la fundamentación de actos conclusivos (Excepcional)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(129, 'Otras actividades excepcionales (asignadas por el Despacho)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(130, 'Opinión Jurídica / Dictamen', '100', '0', '0', '0', '0', '100', 'SEPTIEMBRE', NULL, NULL),
(131, 'Procedimientos Administrativos Disciplinarios Funcionariales (LEFP)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(132, 'Otras Opiniones de carácter Jurídico', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(133, 'Representación a la IGT', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(134, 'Vía Judicial (actuaciones en Tribunales, Juzgados y Salas del TSJ)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(135, 'Vía Extrajudicial (actuaciones ante cualquier órgano de la administración del Poder Público)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(136, 'Revisión de proyectos', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(137, 'Leyes', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(138, 'Reglamentos', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(139, 'Convenios o Contratos', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(140, 'Otros', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(141, 'Recopilación y sistematización', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(142, 'Legislación', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(143, 'Jurisprudencia', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(144, 'Asesorías Jurídicas y Consultas (Informes al Despacho)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(145, 'Revisión de la fundamentación de actos conclusivos (Excepcional)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL),
(146, 'Otras actividades excepcionales (asignadas por el Despacho)', '0', '0', '0', '0', '0', '0', 'SEPTIEMBRE', NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asesoria2`
--

CREATE TABLE `asesoria2` (
  `id` int(100) NOT NULL,
  `items` varchar(200) NOT NULL,
  `descripcion` varchar(500) NOT NULL,
  `contenido` varchar(500) NOT NULL,
  `observacion` varchar(500) NOT NULL,
  `fecha_emision` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `asesoria2`
--

INSERT INTO `asesoria2` (`id`, `items`, `descripcion`, `contenido`, `observacion`, `fecha_emision`) VALUES
(1, '1', 'hola', 'ninguna', 'ninguna', '10/10/2025'),
(2, '', '', '', '', ''),
(3, '', '', '', '', ''),
(4, '', '', '', '', ''),
(5, '', '', '', '', ''),
(6, '', '', '', '', ''),
(7, '', '', '', '', ''),
(8, '', '', '', '', ''),
(9, '', '', '', '', ''),
(10, '', '', '', '', ''),
(11, '12', 'ninguna', 'chao', 'ninguna', '11/10/2025'),
(12, '', '', '', '', ''),
(13, '', '', '', '', ''),
(14, '', '', '', '', ''),
(15, '', '', '', '', ''),
(16, '', '', '', '', ''),
(17, '', '', '', '', ''),
(18, '', '', '', '', ''),
(19, '', '', '', '', ''),
(20, '', '', '', '', ''),
(21, 'hola', 'cpu', 'ninguno', 'nada', '7/11/2025'),
(22, '', '', '', '', ''),
(23, '', '', '', '', ''),
(24, '', '', '', '', ''),
(25, '', '', '', '', ''),
(26, '', '', '', '', ''),
(27, '', '', '', '', ''),
(28, '', '', '', '', ''),
(29, '', '', '', '', ''),
(30, '', '', '', '', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asesoria3`
--

CREATE TABLE `asesoria3` (
  `id` int(100) NOT NULL,
  `fecha` date NOT NULL,
  `descripcion` varchar(500) NOT NULL,
  `asunto` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `asesoria3`
--

INSERT INTO `asesoria3` (`id`, `fecha`, `descripcion`, `asunto`) VALUES
(1, '0000-00-00', 'ninguna', 'ninguna'),
(2, '0000-00-00', '', ''),
(3, '0000-00-00', '', ''),
(4, '0000-00-00', '', ''),
(5, '0000-00-00', 'ninguna', '1'),
(6, '0000-00-00', '', ''),
(7, '0000-00-00', '', ''),
(8, '0000-00-00', '', ''),
(9, '2014-10-25', '', ''),
(10, '2014-10-25', '', ''),
(11, '2014-10-25', '', ''),
(12, '2014-10-25', '', ''),
(13, '0000-00-00', '', ''),
(14, '0000-00-00', '', ''),
(15, '0000-00-00', '', ''),
(16, '0000-00-00', '', ''),
(17, '0000-00-00', 'cpu', 'arreglado'),
(18, '0000-00-00', 'monitor', 'arreglado'),
(19, '0000-00-00', '', ''),
(20, '0000-00-00', '', ''),
(21, '0000-00-00', '', ''),
(22, '0000-00-00', '', ''),
(23, '0000-00-00', '', ''),
(24, '0000-00-00', '', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `capacitacion`
--

CREATE TABLE `capacitacion` (
  `id` int(100) NOT NULL,
  `nombre_programa` varchar(1000) NOT NULL,
  `tipo_formacion` varchar(100) NOT NULL,
  `primera_semana` varchar(100) NOT NULL,
  `segunda_semana` varchar(100) NOT NULL,
  `tercera_semana` varchar(100) NOT NULL,
  `cuarta_semana` varchar(100) NOT NULL,
  `quinta_semana` varchar(100) NOT NULL,
  `mes` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `capacitacion`
--

INSERT INTO `capacitacion` (`id`, `nombre_programa`, `tipo_formacion`, `primera_semana`, `segunda_semana`, `tercera_semana`, `cuarta_semana`, `quinta_semana`, `mes`) VALUES
(82, 'sistema', 'texto', '13', '', '', '', '', 'SEPTIEMBRE'),
(83, 'sistema1', 'texto1', '', '17', '', '', '', 'SEPTIEMBRE'),
(84, '', '', '', '', '', '', '', 'SEPTIEMBRE'),
(85, '', '', '', '', '', '', '', 'SEPTIEMBRE'),
(86, '', '', '', '', '', '', '', 'SEPTIEMBRE'),
(87, '', '', '', '', '', '', '', 'SEPTIEMBRE'),
(88, '', '', '', '', '', '', '', 'SEPTIEMBRE'),
(89, '', '', '', '', '', '', '', 'SEPTIEMBRE'),
(90, '', '', '', '', '', '', '', 'SEPTIEMBRE'),
(91, 'sistema', 'texto', '13', '', '', '', '', 'ENERO'),
(92, 'sistema1', 'texto1', '', '17', '', '', '', 'ENERO'),
(93, '', '', '', '', '', '', '', 'ENERO'),
(94, '', '', '', '', '', '', '', 'ENERO'),
(95, '', '', '', '', '', '', '', 'ENERO'),
(96, '', '', '', '', '', '', '', 'ENERO'),
(97, '', '', '', '', '', '', '', 'ENERO'),
(98, '', '', '', '', '', '', '', 'ENERO'),
(99, '', '', '', '', '', '', '', 'ENERO'),
(100, 'hola', 'chao', '7', '', '', '', '', ''),
(101, 'sistema', 'w', '7', '', '', '', '', ''),
(102, '', '', '', '', '', '', '', ''),
(103, '', '', '', '', '', '', '', ''),
(104, '', '', '', '', '', '', '', ''),
(105, '', '', '', '', '', '', '', ''),
(106, '', '', '', '', '', '', '', ''),
(107, '', '', '', '', '', '', '', ''),
(108, '', '', '', '', '', '', '', ''),
(109, 'sistema', 'texto', '1', '', '', '', '', 'JUNIO'),
(110, 'sistema', 'texto', '1', '', '', '', '', 'JUNIO'),
(111, '', '', '', '', '', '', '', 'JUNIO'),
(112, '', '', '', '', '', '', '', 'JUNIO'),
(113, '', '', '', '', '', '', '', 'JUNIO'),
(114, '', '', '', '', '', '', '', 'JUNIO'),
(115, '', '', '', '', '', '', '', 'JUNIO'),
(116, '', '', '', '', '', '', '', 'JUNIO'),
(117, '', '', '', '', '', '', '', 'JUNIO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `capacitacion2`
--

CREATE TABLE `capacitacion2` (
  `id` int(100) NOT NULL,
  `actividades` varchar(100) NOT NULL,
  `primera_semana` varchar(100) NOT NULL,
  `segunda_semana` varchar(100) NOT NULL,
  `tercera_semana` varchar(100) NOT NULL,
  `cuarta_semana` varchar(100) NOT NULL,
  `quinta_semana` varchar(100) NOT NULL,
  `mes` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `capacitacion2`
--

INSERT INTO `capacitacion2` (`id`, `actividades`, `primera_semana`, `segunda_semana`, `tercera_semana`, `cuarta_semana`, `quinta_semana`, `mes`) VALUES
(27, '', '', '', '', '', '', 'DICIEMBRE'),
(28, '', '', '', '', '', '', 'DICIEMBRE'),
(29, '', '', '', '', '', '', 'DICIEMBRE'),
(30, '', '', '', '', '', '', 'DICIEMBRE'),
(31, '', '', '', '', '', '', 'DICIEMBRE'),
(32, '', '', '', '', '', '', 'DICIEMBRE'),
(33, '', '', '', '', '', '', 'DICIEMBRE'),
(34, '', '', '', '', '', '', 'DICIEMBRE'),
(35, '', '', '', '', '', '', 'DICIEMBRE'),
(36, '', '', '', '', '', '', 'DICIEMBRE'),
(49, 'sistema', '1', '', '', '', '', 'SEPTIEMBRE'),
(50, 'sistema2', '', '2', '', '', '', 'SEPTIEMBRE'),
(51, '', '', '', '', '', '', 'SEPTIEMBRE'),
(52, '', '', '', '', '', '', 'SEPTIEMBRE'),
(53, '', '', '', '', '', '', 'SEPTIEMBRE'),
(54, '', '', '', '', '', '', 'SEPTIEMBRE'),
(55, '', '', '', '', '', '', 'SEPTIEMBRE'),
(56, '', '', '', '', '', '', 'SEPTIEMBRE'),
(57, '', '', '', '', '', '', 'SEPTIEMBRE'),
(58, '', '', '', '', '', '', 'SEPTIEMBRE'),
(59, '', '', '', '', '', '', 'SEPTIEMBRE'),
(60, '', '', '', '', '', '', 'SEPTIEMBRE'),
(61, 'sistema3', '3', '', '', '', '', 'ENERO'),
(62, '', '', '', '', '', '', 'ENERO'),
(63, '', '', '', '', '', '', 'ENERO'),
(64, '', '', '', '', '', '', 'ENERO'),
(65, '', '', '', '', '', '', 'ENERO'),
(66, '', '', '', '', '', '', 'ENERO'),
(67, '', '', '', '', '', '', 'ENERO'),
(68, '', '', '', '', '', '', 'ENERO'),
(69, '', '', '', '', '', '', 'ENERO'),
(70, '', '', '', '', '', '', 'ENERO'),
(71, '', '', '', '', '', '', 'ENERO'),
(72, '', '', '', '', '', '', 'ENERO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `capacitacion3`
--

CREATE TABLE `capacitacion3` (
  `id` int(100) NOT NULL,
  `fecha` varchar(100) NOT NULL,
  `descripcion` varchar(900) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `capacitacion3`
--

INSERT INTO `capacitacion3` (`id`, `fecha`, `descripcion`) VALUES
(1, '14/10/25', 'cpu'),
(2, '', ''),
(3, '', ''),
(4, '', ''),
(5, '', ''),
(6, '', ''),
(7, '', ''),
(8, '', ''),
(9, '', ''),
(10, '', ''),
(11, '', ''),
(12, '', ''),
(13, '', ''),
(14, '', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `capacitacion4`
--

CREATE TABLE `capacitacion4` (
  `id` int(100) NOT NULL,
  `fecha_inicio` varchar(100) NOT NULL,
  `nombre_curso` varchar(500) NOT NULL,
  `nombre_modulo` varchar(500) NOT NULL,
  `tipo_metodologia` varchar(250) NOT NULL,
  `lugar` varchar(500) NOT NULL,
  `duracion` varchar(100) NOT NULL,
  `fecha_culminacion` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `capacitacion4`
--

INSERT INTO `capacitacion4` (`id`, `fecha_inicio`, `nombre_curso`, `nombre_modulo`, `tipo_metodologia`, `lugar`, `duracion`, `fecha_culminacion`) VALUES
(1, '17/11/2025', 'sistema', 'foro', 'texto', 'chacao', '8 horas', '20/11/2025'),
(2, '', '', '', '', '', '', ''),
(3, '', '', '', '', '', '', ''),
(4, '', '', '', '', '', '', ''),
(5, '', '', '', '', '', '', ''),
(6, '', '', '', '', '', '', ''),
(7, '', '', '', '', '', '', ''),
(8, '', '', '', '', '', '', ''),
(9, '', '', '', '', '', '', ''),
(10, '', '', '', '', '', '', ''),
(11, '18/11/2025', 'sistema', 'foro', 'texto', 'chacao', '8 horas', '21/11/2025'),
(12, '', '', '', '', '', '', ''),
(13, '', '', '', '', '', '', ''),
(14, '', '', '', '', '', '', ''),
(15, '', '', '', '', '', '', ''),
(16, '', '', '', '', '', '', ''),
(17, '', '', '', '', '', '', ''),
(18, '', '', '', '', '', '', ''),
(19, '', '', '', '', '', '', ''),
(20, '', '', '', '', '', '', ''),
(21, '19/11/2025', 's', '', '', '', '', ''),
(22, '', '', '', '', '', '', ''),
(23, '', '', '', '', '', '', ''),
(24, '', '', '', '', '', '', ''),
(25, '', '', '', '', '', '', ''),
(26, '', '', '', '', '', '', ''),
(27, '', '', '', '', '', '', ''),
(28, '', '', '', '', '', '', ''),
(29, '', '', '', '', '', '', ''),
(30, '', '', '', '', '', '', ''),
(31, '19/11/2025', 'sistema', 'foro', 'presentacion', 'Chacao', '8 horas', '21/11/2025'),
(32, '', '', '', '', '', '', ''),
(33, '', '', '', '', '', '', ''),
(34, '', '', '', '', '', '', ''),
(35, '', '', '', '', '', '', ''),
(36, '', '', '', '', '', '', ''),
(37, '', '', '', '', '', '', ''),
(38, '', '', '', '', '', '', ''),
(39, '', '', '', '', '', '', ''),
(40, '', '', '', '', '', '', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `capacitacion4.1`
--

CREATE TABLE `capacitacion4.1` (
  `id` int(100) NOT NULL,
  `masculino` varchar(100) NOT NULL,
  `femenino` varchar(100) NOT NULL,
  `total` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `capacitacion4.2`
--

CREATE TABLE `capacitacion4.2` (
  `id` int(100) NOT NULL,
  `masculino` varchar(100) NOT NULL,
  `femenino` varchar(100) NOT NULL,
  `total` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `capacitacion4_1`
--

CREATE TABLE `capacitacion4_1` (
  `id` int(100) NOT NULL,
  `masculino` varchar(100) NOT NULL,
  `femenino` varchar(100) NOT NULL,
  `total` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `capacitacion4_1`
--

INSERT INTO `capacitacion4_1` (`id`, `masculino`, `femenino`, `total`) VALUES
(1, '1', '', '1'),
(2, '', '', ''),
(3, '', '', ''),
(4, '', '', ''),
(5, '', '', ''),
(6, '', '', ''),
(7, '', '', ''),
(8, '', '', ''),
(9, '', '', ''),
(10, '', '', ''),
(11, '0', '0', '0'),
(12, '', '', ''),
(13, '', '', ''),
(14, '', '', ''),
(15, '', '', ''),
(16, '', '', ''),
(17, '', '', ''),
(18, '', '', ''),
(19, '', '', ''),
(20, '', '', ''),
(21, '', '', ''),
(22, '2', '2', '4'),
(23, '', '', ''),
(24, '', '', ''),
(25, '', '', ''),
(26, '', '', ''),
(27, '', '', ''),
(28, '', '', ''),
(29, '', '', ''),
(30, '', '', ''),
(31, '', '', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `capacitacion4_2`
--

CREATE TABLE `capacitacion4_2` (
  `id` int(100) NOT NULL,
  `masculino` varchar(100) NOT NULL,
  `femenino` varchar(100) NOT NULL,
  `total` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `capacitacion4_2`
--

INSERT INTO `capacitacion4_2` (`id`, `masculino`, `femenino`, `total`) VALUES
(1, '1', '', '1'),
(2, '', '', ''),
(3, '', '', ''),
(4, '', '', ''),
(5, '', '', ''),
(6, '', '', ''),
(7, '', '', ''),
(8, '', '', ''),
(9, '', '', ''),
(10, '', '', ''),
(11, '0', '0', '0'),
(12, '', '', ''),
(13, '', '', ''),
(14, '', '', ''),
(15, '', '', ''),
(16, '', '', ''),
(17, '', '', ''),
(18, '', '', ''),
(19, '', '', ''),
(20, '', '', ''),
(21, '', '', ''),
(22, '4', '4', '8'),
(23, '', '', ''),
(24, '', '', ''),
(25, '', '', ''),
(26, '', '', ''),
(27, '', '', ''),
(28, '', '', ''),
(29, '', '', ''),
(30, '', '', ''),
(31, '', '', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `capacitacion5`
--

CREATE TABLE `capacitacion5` (
  `id` int(11) NOT NULL,
  `logros` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `capacitacion5`
--

INSERT INTO `capacitacion5` (`id`, `logros`) VALUES
(1, 'Logrado el sistema con exito '),
(2, ''),
(3, ''),
(4, ''),
(5, ''),
(6, ''),
(7, ''),
(8, '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `capacitacion6`
--

CREATE TABLE `capacitacion6` (
  `id` int(100) NOT NULL,
  `estado` varchar(100) NOT NULL,
  `mes` varchar(100) NOT NULL,
  `semana` varchar(100) NOT NULL,
  `dia` varchar(100) NOT NULL,
  `nombre_jornada` varchar(100) NOT NULL,
  `lugar` varchar(100) NOT NULL,
  `poblacion_objetivo` varchar(250) NOT NULL,
  `descripcion_actividades` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `capacitacion6`
--

INSERT INTO `capacitacion6` (`id`, `estado`, `mes`, `semana`, `dia`, `nombre_jornada`, `lugar`, `poblacion_objetivo`, `descripcion_actividades`) VALUES
(1, 'Distrito Capital', '1', '4', '20', 'diseño', 'chacao', '50', ''),
(2, '', '', '', '', '', '', '', ''),
(3, '', '', '', '', '', '', '', ''),
(4, 'Distrito Capital', '1', '4', '20', 'diseño', 'chacao', '50', ''),
(5, '', '', '', '', '', '', '', ''),
(6, '', '', '', '', '', '', '', ''),
(7, 'Distrito Capital', '1', '4', '20', 'diseño', 'chacao', '50', 'foro'),
(8, '', '', '', '', '', '', '', ''),
(9, '', '', '', '', '', '', '', ''),
(10, '', '', '', '', '', '', '', ''),
(11, '', '', '', '', '', '', '', ''),
(12, '', '', '', '', '', '', '', ''),
(13, 'Distrito Capital', '1', '4', '20', 'diseño', 'Chacao', '50', 'foro'),
(14, '', '', '', '', '', '', '', ''),
(15, '', '', '', '', '', '', '', ''),
(16, 'Distrito Capital', '1', '4', '20', 'diseño', 'Chacao', '50', 'foro'),
(17, '', '', '', '', '', '', '', ''),
(18, '', '', '', '', '', '', '', ''),
(19, 'Distrito Capital', '1', '4', '20', 'diseño', 'Chacao', '50', 'foro'),
(20, '', '', '', '', '', '', '', ''),
(21, '', '', '', '', '', '', '', ''),
(22, 'Distrito Capital', '1', '4', '20', 'diseño', 'chacao', '50', 'foro'),
(23, '', '', '', '', '', '', '', ''),
(24, '', '', '', '', '', '', '', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `capacitacion6.1`
--

CREATE TABLE `capacitacion6.1` (
  `id` int(11) NOT NULL,
  `masculino` varchar(100) NOT NULL,
  `femenino` varchar(100) NOT NULL,
  `total` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `capacitacion6_1`
--

CREATE TABLE `capacitacion6_1` (
  `id` int(100) NOT NULL,
  `masculino` varchar(100) NOT NULL,
  `femenino` varchar(100) NOT NULL,
  `total` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `capacitacion6_1`
--

INSERT INTO `capacitacion6_1` (`id`, `masculino`, `femenino`, `total`) VALUES
(1, '25', '25', '50'),
(2, '0', '0', '0'),
(3, '0', '0', '0'),
(4, '25', '25', '50'),
(5, '0', '0', '0'),
(6, '0', '0', '0');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `capacitacion7`
--

CREATE TABLE `capacitacion7` (
  `id` int(11) NOT NULL,
  `estado` varchar(100) NOT NULL,
  `mes` varchar(100) NOT NULL,
  `semana` varchar(100) NOT NULL,
  `dia` varchar(100) NOT NULL,
  `nombre_jornada` varchar(500) NOT NULL,
  `lugar` varchar(250) NOT NULL,
  `poblacion_objetivo` varchar(250) NOT NULL,
  `descripcion_actividades` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `capacitacion7`
--

INSERT INTO `capacitacion7` (`id`, `estado`, `mes`, `semana`, `dia`, `nombre_jornada`, `lugar`, `poblacion_objetivo`, `descripcion_actividades`) VALUES
(1, 'Distrito Capital', '1', '4', '20', 'sistema', 'chacao', '50', ''),
(2, '', '', '', '', '', '', '', ''),
(3, '', '', '', '', '', '', '', ''),
(4, 'Distrito Capital', '1', '4', '20', 'sistema', 'chacao', '50', ''),
(5, '', '', '', '', '', '', '', ''),
(6, '', '', '', '', '', '', '', ''),
(7, 'Distrito Capital', '1', '4', '20', 'diseño', 'chacao', '50', ''),
(8, '', '', '', '', '', '', '', ''),
(9, '', '', '', '', '', '', '', ''),
(10, 'Miranda', '1', '4', '20', 'diseño', 'chacao', '50', 'foro'),
(11, '', '', '', '', '', '', '', ''),
(12, '', '', '', '', '', '', '', ''),
(13, 'Miranda', '1', '4', '20', 'sistema', 'chacao', '50', 'foro'),
(14, '', '', '', '', '', '', '', ''),
(15, '', '', '', '', '', '', '', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `capacitacion7.1`
--

CREATE TABLE `capacitacion7.1` (
  `id` int(100) NOT NULL,
  `masculino` varchar(100) NOT NULL,
  `femenino` varchar(100) NOT NULL,
  `total` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `capacitacion7_1`
--

CREATE TABLE `capacitacion7_1` (
  `id` int(100) NOT NULL,
  `masculino` varchar(100) NOT NULL,
  `femenino` varchar(100) NOT NULL,
  `total` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `capacitacion7_1`
--

INSERT INTO `capacitacion7_1` (`id`, `masculino`, `femenino`, `total`) VALUES
(1, '25', '25', '50'),
(2, '0', '0', '0'),
(3, '0', '0', '0');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `informatica`
--

CREATE TABLE `informatica` (
  `id` int(100) NOT NULL,
  `gestion` varchar(100) NOT NULL,
  `primera_semana` varchar(100) NOT NULL,
  `segunda_semana` varchar(100) NOT NULL,
  `tercera_semana` varchar(100) NOT NULL,
  `cuarta_semana` varchar(100) NOT NULL,
  `quinta_semana` varchar(100) NOT NULL,
  `mes` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `informatica`
--

INSERT INTO `informatica` (`id`, `gestion`, `primera_semana`, `segunda_semana`, `tercera_semana`, `cuarta_semana`, `quinta_semana`, `mes`) VALUES
(1, 'Actualización de sistemas', '1', '1', '1', '1', '1', 'SEPTIEMBRE'),
(2, 'Inducción', '1', '1', '1', '1', '1', 'SEPTIEMBRE'),
(3, 'Emisión de certificados electrónicos', '1', '1', '1', '1', '1', 'SEPTIEMBRE'),
(4, 'Soporte técnico de sistemas', '1', '1', '1', '1', '1', 'SEPTIEMBRE'),
(5, 'Actualización de sistemas', '14', '14', '1', '2', '1', 'SEPTIEMBRE'),
(6, 'Inducción', '14', '', '', '', '', 'SEPTIEMBRE'),
(7, 'Emisión de certificados electrónicos', '14', '', '', '', '', 'SEPTIEMBRE'),
(8, 'Soporte técnico de sistemas', '14', '', '', '', '', 'SEPTIEMBRE'),
(9, '0', '', '', '', '', '', 'SEPTIEMBRE'),
(10, '0', '', '', '', '', '', 'SEPTIEMBRE'),
(11, '0', '', '', '', '', '', 'SEPTIEMBRE'),
(12, '0', '', '', '', '', '', 'SEPTIEMBRE'),
(13, 'Actualización de sistemas', '1', '1', '1', '1', '1', 'SEPTIEMBRE'),
(14, 'Inducción', '1', '1', '1', '1', '1', 'SEPTIEMBRE'),
(15, 'Emisión de certificados electrónicos', '1', '1', '1', '1', '1', 'SEPTIEMBRE'),
(16, 'Soporte técnico de sistemas', '1', '1', '1', '1', '1', 'SEPTIEMBRE'),
(17, '0', '', '', '', '', '', 'SEPTIEMBRE'),
(18, '0', '', '', '', '', '', 'SEPTIEMBRE'),
(19, '0', '', '', '', '', '', 'SEPTIEMBRE'),
(20, '0', '', '', '', '', '', 'SEPTIEMBRE'),
(21, 'Actualización de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(22, 'Inducción', '', '', '', '', '', 'SEPTIEMBRE'),
(23, 'Emisión de certificados electrónicos', '', '', '', '', '', 'SEPTIEMBRE'),
(24, 'Soporte técnico de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(25, '0', '', '', '', '', '', 'SEPTIEMBRE'),
(26, '0', '', '', '', '', '', 'SEPTIEMBRE'),
(27, '0', '', '', '', '', '', 'SEPTIEMBRE'),
(28, '0', '', '', '', '', '', 'SEPTIEMBRE'),
(29, 'Actualización de sistemas', '1', '', '', '', '', 'SEPTIEMBRE'),
(30, 'Inducción', '1', '', '', '', '', 'SEPTIEMBRE'),
(31, 'Emisión de certificados electrónicos', '1', '', '', '', '', 'SEPTIEMBRE'),
(32, 'Soporte técnico de sistemas', '1', '', '', '', '', 'SEPTIEMBRE'),
(33, 'Actualización de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(34, 'Inducción', '', '', '', '', '', 'SEPTIEMBRE'),
(35, 'Emisión de certificados electrónicos', '', '', '', '', '', 'SEPTIEMBRE'),
(36, 'Soporte técnico de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(37, '0', '', '', '', '', '', 'SEPTIEMBRE'),
(38, '0', '', '', '', '', '', 'SEPTIEMBRE'),
(39, '0', '', '', '', '', '', 'SEPTIEMBRE'),
(40, '0', '', '', '', '', '', 'SEPTIEMBRE'),
(41, 'Actualización de sistemas', '33', '', '', '', '', 'SEPTIEMBRE'),
(42, 'Inducción', '33', '', '', '', '', 'SEPTIEMBRE'),
(43, 'Emisión de certificados electrónicos', '33', '', '', '', '', 'SEPTIEMBRE'),
(44, 'Soporte técnico de sistemas', '33', '', '', '', '', 'SEPTIEMBRE'),
(45, 'Memorandum', '', '', '', '', '', 'SEPTIEMBRE'),
(46, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(47, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(48, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(49, 'Actualización de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(50, 'Inducción', '', '', '', '', '', 'SEPTIEMBRE'),
(51, 'Emisión de certificados electrónicos', '', '', '', '', '', 'SEPTIEMBRE'),
(52, 'Soporte técnico de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(53, 'Memorandum', '', '', '', '', '', 'SEPTIEMBRE'),
(54, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(55, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(56, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(57, 'Actualización de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(58, 'Inducción', '', '', '', '', '', 'SEPTIEMBRE'),
(59, 'Emisión de certificados electrónicos', '', '', '', '', '', 'SEPTIEMBRE'),
(60, 'Soporte técnico de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(61, 'Actualización de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(62, 'Inducción', '', '', '', '', '', 'SEPTIEMBRE'),
(63, 'Emisión de certificados electrónicos', '', '', '', '', '', 'SEPTIEMBRE'),
(64, 'Soporte técnico de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(65, 'Actualización de sistemas', '32', '32', '32', '32', '32', 'SEPTIEMBRE'),
(66, 'Inducción', '', '', '', '', '', 'SEPTIEMBRE'),
(67, 'Emisión de certificados electrónicos', '', '', '', '', '', 'SEPTIEMBRE'),
(68, 'Soporte técnico de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(69, 'Actualización de sistemas', '40', '40', '40', '40', '40', 'SEPTIEMBRE'),
(70, 'Inducción', '', '', '', '', '', 'SEPTIEMBRE'),
(71, 'Emisión de certificados electrónicos', '', '', '', '', '', 'SEPTIEMBRE'),
(72, 'Soporte técnico de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(73, 'Actualización de sistemas', '7', '7', '7', '7', '7', 'SEPTIEMBRE'),
(74, 'Inducción', '', '', '', '', '', 'SEPTIEMBRE'),
(75, 'Emisión de certificados electrónicos', '', '', '', '', '', 'SEPTIEMBRE'),
(76, 'Soporte técnico de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(77, 'Actualización de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(78, 'Inducción', '', '', '', '', '', 'SEPTIEMBRE'),
(79, 'Emisión de certificados electrónicos', '', '', '', '', '', 'SEPTIEMBRE'),
(80, 'Soporte técnico de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(81, 'Actualización de sistemas', '1', '1', '1', '1', '1', 'SEPTIEMBRE'),
(82, 'Inducción', '', '', '', '', '', 'SEPTIEMBRE'),
(83, 'Emisión de certificados electrónicos', '', '', '', '', '', 'SEPTIEMBRE'),
(84, 'Soporte técnico de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(85, 'Actualización de sistemas', '1', '1', '1', '1', '1', 'SEPTIEMBRE'),
(86, 'Inducción', '', '', '', '', '', 'SEPTIEMBRE'),
(87, 'Emisión de certificados electrónicos', '', '', '', '', '', 'SEPTIEMBRE'),
(88, 'Soporte técnico de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(89, 'Actualización de sistemas', '2', '2', '2', '2', '2', 'SEPTIEMBRE'),
(90, 'Inducción', '2', '2', '2', '2', '2', 'SEPTIEMBRE'),
(91, 'Emisión de certificados electrónicos', '2', '2', '2', '2', '2', 'SEPTIEMBRE'),
(92, 'Soporte técnico de sistemas', '2', '2', '2', '2', '2', 'SEPTIEMBRE'),
(93, 'Actualización de sistemas', '3', '3', '3', '3', '3', 'SEPTIEMBRE'),
(94, 'Inducción', '4', '4', '4', '4', '4', 'SEPTIEMBRE'),
(95, 'Emisión de certificados electrónicos', '', '', '', '', '', 'SEPTIEMBRE'),
(96, 'Soporte técnico de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(97, 'Actualización de sistemas', '22', '22', '22', '22', '22', 'SEPTIEMBRE'),
(98, 'Inducción', '', '', '', '', '', 'SEPTIEMBRE'),
(99, 'Emisión de certificados electrónicos', '', '', '', '', '', 'SEPTIEMBRE'),
(100, 'Soporte técnico de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(101, 'Actualización de sistemas', '50', '50', '50', '50', '50', 'SEPTIEMBRE'),
(102, 'Inducción', '', '', '', '', '', 'SEPTIEMBRE'),
(103, 'Emisión de certificados electrónicos', '', '', '', '', '', 'SEPTIEMBRE'),
(104, 'Soporte técnico de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(105, 'Actualización de sistemas', '7', '7', '7', '7', '7', 'SEPTIEMBRE'),
(106, 'Inducción', '', '', '', '', '', 'SEPTIEMBRE'),
(107, 'Emisión de certificados electrónicos', '', '', '', '', '', 'SEPTIEMBRE'),
(108, 'Soporte técnico de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(109, 'Actualización de sistemas', '5', '5', '5', '5', '5', 'SEPTIEMBRE'),
(110, 'Inducción', '', '', '', '', '', 'SEPTIEMBRE'),
(111, 'Emisión de certificados electrónicos', '', '', '', '', '', 'SEPTIEMBRE'),
(112, 'Soporte técnico de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(113, 'Actualización de sistemas', '5', '5', '5', '5', '5', 'SEPTIEMBRE'),
(114, 'Inducción', '', '', '', '', '', 'SEPTIEMBRE'),
(115, 'Emisión de certificados electrónicos', '', '', '', '', '', 'SEPTIEMBRE'),
(116, 'Soporte técnico de sistemas', '', '', '', '', '', 'SEPTIEMBRE'),
(117, 'Actualización de sistemas', '4', '4', '4', '4', '4', 'SEPTIEMBRE'),
(118, 'Inducción', '', '', '', '', '', 'SEPTIEMBRE'),
(119, 'Emisión de certificados electrónicos', '', '', '', '', '', 'SEPTIEMBRE'),
(120, 'Soporte técnico de sistemas', '', '', '', '', '', 'SEPTIEMBRE');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `informatica2`
--

CREATE TABLE `informatica2` (
  `id` int(100) NOT NULL,
  `gestion` varchar(100) NOT NULL,
  `primera_semana` varchar(100) NOT NULL,
  `segunda_semana` varchar(100) NOT NULL,
  `tercera_semana` varchar(100) NOT NULL,
  `cuarta_semana` varchar(100) NOT NULL,
  `quinta_semana` varchar(100) NOT NULL,
  `mes` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `informatica2`
--

INSERT INTO `informatica2` (`id`, `gestion`, `primera_semana`, `segunda_semana`, `tercera_semana`, `cuarta_semana`, `quinta_semana`, `mes`) VALUES
(1, 'Memorandum', '30', '30', '30', '30', '30', 'SEPTIEMBRE'),
(2, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(3, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(4, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(5, 'Memorandum', '31', '31', '31', '31', '31', 'SEPTIEMBRE'),
(6, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(7, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(8, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(9, 'Memorandum', '', '', '', '', '', 'SEPTIEMBRE'),
(10, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(11, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(12, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(13, 'Memorandum', '', '', '', '', '', 'SEPTIEMBRE'),
(14, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(15, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(16, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(17, 'Memorandum', '', '', '', '', '', 'SEPTIEMBRE'),
(18, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(19, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(20, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(21, 'Memorandum', '7', '7', '7', '7', '7', 'SEPTIEMBRE'),
(22, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(23, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(24, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(25, 'Memorandum', '', '', '', '', '', 'SEPTIEMBRE'),
(26, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(27, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(28, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(29, 'Memorandum', '', '', '', '', '', 'SEPTIEMBRE'),
(30, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(31, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(32, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(33, 'Memorandum', '', '', '', '', '', 'SEPTIEMBRE'),
(34, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(35, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(36, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(37, 'Memorandum', '', '', '', '', '', 'SEPTIEMBRE'),
(38, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(39, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(40, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(41, 'Memorandum', '', '', '', '', '', 'SEPTIEMBRE'),
(42, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(43, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(44, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(45, 'Memorandum', '', '', '', '', '', 'SEPTIEMBRE'),
(46, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(47, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(48, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(49, 'Memorandum', '', '', '', '', '', 'SEPTIEMBRE'),
(50, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(51, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(52, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(53, 'Memorandum', '', '', '', '', '', 'SEPTIEMBRE'),
(54, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(55, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(56, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(57, 'Memorandum', '', '', '', '', '', 'SEPTIEMBRE'),
(58, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(59, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(60, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(61, 'Memorandum', '1', '1', '1', '1', '1', 'SEPTIEMBRE'),
(62, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(63, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(64, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(65, 'Memorandum', '', '', '', '', '', 'SEPTIEMBRE'),
(66, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(67, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(68, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(69, 'Memorandum', '1', '2', '3', '4', '5', 'SEPTIEMBRE'),
(70, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(71, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(72, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(73, 'Memorandum', '', '', '', '', '', 'SEPTIEMBRE'),
(74, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(75, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(76, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(77, 'Memorandum', '', '', '', '', '', 'SEPTIEMBRE'),
(78, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(79, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(80, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(81, 'Memorandum', '', '', '', '', '', 'SEPTIEMBRE'),
(82, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(83, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(84, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(85, 'Memorandum', '', '', '', '', '', 'SEPTIEMBRE'),
(86, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(87, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(88, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE'),
(89, 'Memorandum', '5', '5', '5', '5', '5', 'SEPTIEMBRE'),
(90, 'Correo Electronico', '', '', '', '', '', 'SEPTIEMBRE'),
(91, 'Whatsap/Llamadas Telefonicas', '', '', '', '', '', 'SEPTIEMBRE'),
(92, 'Presencial', '', '', '', '', '', 'SEPTIEMBRE');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `informatica3`
--

CREATE TABLE `informatica3` (
  `id` int(100) NOT NULL,
  `actividad` varchar(200) NOT NULL,
  `fecha` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `informatica3`
--

INSERT INTO `informatica3` (`id`, `actividad`, `fecha`) VALUES
(1, 'porcentajes', '11/11/2025'),
(2, '', ''),
(3, '', ''),
(4, '', ''),
(5, '', ''),
(6, '', ''),
(7, '', ''),
(8, '', ''),
(9, '', ''),
(10, '', ''),
(11, 'porcentajes1', '12/11/2025'),
(12, '', ''),
(13, '', ''),
(14, '', ''),
(15, '', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `informatica4`
--

CREATE TABLE `informatica4` (
  `id` int(100) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(500) NOT NULL,
  `fecha` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `informatica4`
--

INSERT INTO `informatica4` (`id`, `nombre`, `descripcion`, `fecha`) VALUES
(1, 'sistema', 'ninguna', '11/11/2025'),
(2, '', '', ''),
(3, '', '', ''),
(4, '', '', ''),
(5, '', '', ''),
(6, '', '', ''),
(7, '', '', ''),
(8, '', '', ''),
(9, '', '', ''),
(10, '', '', ''),
(11, 'sistema1', 'ninguna', '12/11/2025'),
(12, '', '', ''),
(13, '', '', ''),
(14, '', '', ''),
(15, '', '', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `informatica5`
--

CREATE TABLE `informatica5` (
  `id` int(100) NOT NULL,
  `nombre_sistema` varchar(200) NOT NULL,
  `nombre_modulo` varchar(200) NOT NULL,
  `tipo_gestion` varchar(200) NOT NULL,
  `fecha` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `informatica5`
--

INSERT INTO `informatica5` (`id`, `nombre_sistema`, `nombre_modulo`, `tipo_gestion`, `fecha`) VALUES
(1, 'sistema', 'numero1', 'selectiva', '10/11/2025'),
(2, '', '', '', ''),
(3, '', '', '', ''),
(4, '', '', '', ''),
(5, '', '', '', ''),
(6, 'sistema', 'numero2', 'selectiva', '11/11/2025'),
(7, '', '', '', ''),
(8, '', '', '', ''),
(9, '', '', '', ''),
(10, '', '', '', ''),
(11, '', '', '', ''),
(12, '', '', '', ''),
(13, '', '', '', ''),
(14, '', '', '', ''),
(15, '', '', '', ''),
(16, 'sistema1', 'numero2', 'selectiva', '12/11/2025'),
(17, '', '', '', ''),
(18, '', '', '', ''),
(19, '', '', '', ''),
(20, '', '', '', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `informatica6`
--

CREATE TABLE `informatica6` (
  `id` int(100) NOT NULL,
  `tipo_gestion` varchar(200) NOT NULL,
  `nombre_departamento` varchar(200) NOT NULL,
  `nombre_usuario` varchar(100) NOT NULL,
  `observacion` varchar(200) NOT NULL,
  `fecha` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `informatica6`
--

INSERT INTO `informatica6` (`id`, `tipo_gestion`, `nombre_departamento`, `nombre_usuario`, `observacion`, `fecha`) VALUES
(1, 'argumentativa', 'informatica', 'jose', 'ninguna', '11/11/2025'),
(2, '', '', '', '', ''),
(3, '', '', '', '', ''),
(4, '', '', '', '', ''),
(5, '', '', '', '', ''),
(6, '', '', '', '', ''),
(7, '', '', '', '', ''),
(8, '', '', '', '', ''),
(9, '', '', '', '', ''),
(10, '', '', '', '', ''),
(11, '', '', '', '', ''),
(12, '', '', '', '', ''),
(13, '', '', '', '', ''),
(14, '', '', '', '', ''),
(15, '', '', '', '', ''),
(16, '', '', '', '', ''),
(17, 'argumentativa', 'informatica', 'jose', 'ninguna', '12/11/2025'),
(18, '', '', '', '', ''),
(19, '', '', '', '', ''),
(20, '', '', '', '', ''),
(21, '', '', '', '', ''),
(22, '', '', '', '', ''),
(23, '', '', '', '', ''),
(24, '', '', '', '', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id` int(50) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `rol` varchar(100) NOT NULL,
  `unidad` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id`, `nombre`, `password`, `rol`, `unidad`) VALUES
(2, 'juan', '$2y$10$fZIXJX/Pme/UQAaJNFN4kOghaw9mNquI8GTTOB.5zsLTk4u.ovw.i', 'administrador', ''),
(4, 'alejandra', '$2y$10$J0GUv0n01iR2uZDTkt/8J.X/6i2Dv3SCsbYh7EWgF6YQnjvWnTONK', 'administrador', ''),
(5, 'alejandra', '$2y$10$I8rRK7keSp413YAYBfoYp.rhqV8/Nawmo/E1/ckUiO6lbZFw9JWBu', 'administrador', ''),
(6, 'alejandra', '$2y$10$.9oIaFaJZejtrmA58n5JLeFvS79ZqstFiA28dCGLaVP/7f0QoT1Wu', 'administrador', ''),
(8, 'alejandra', '$2y$10$ZeiBVGKU164Zyzs4FtHhI.H9PEjXm4D9gx8BUyEGY0LGJgA4Na7wa', 'administrador', 'informatica'),
(9, 'alejandra', '$2y$10$N3V0LOxeLBZNf.w7mMvwF.Br2Ldlh.9yG9yUTo7jKW3na6Zx3mgX.', 'administrador', 'informatica'),
(10, 'gustavo', '$2y$10$cCWSHnluk3xH5BojcNSbNe2LQsnfztnmQZBJ.E98b5pZNH3HVsa8a', 'usuario', 'asesoria'),
(12, 'gustavo1', '$2y$10$iqCnKqt3E3AMyZvpHR1U3ONmqirZq.T6mklopWZuKuZXSUGEiUROu', 'usuario', 'archivo'),
(13, 'gustavo2', '$2y$10$Pbos3o0MjGKoju/Ye4ufu.21QT4p9unFmK0OdnnfugAMiLqDt4tKy', 'usuario', 'informatica'),
(14, 'gustavo4', '$2y$10$BGdHlsrjfyvFCkJSTNtyIuvLYR.rVLUuGV/cfDMKGmUiW2RQeL9Qm', 'usuario', 'capacitacion');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `archivo`
--
ALTER TABLE `archivo`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `archivo2`
--
ALTER TABLE `archivo2`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `archivo3`
--
ALTER TABLE `archivo3`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `archivo4`
--
ALTER TABLE `archivo4`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `archivo5`
--
ALTER TABLE `archivo5`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `archivo6`
--
ALTER TABLE `archivo6`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `archivo7`
--
ALTER TABLE `archivo7`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `asesoria`
--
ALTER TABLE `asesoria`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `asesoria2`
--
ALTER TABLE `asesoria2`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `asesoria3`
--
ALTER TABLE `asesoria3`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `capacitacion`
--
ALTER TABLE `capacitacion`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `capacitacion2`
--
ALTER TABLE `capacitacion2`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `capacitacion3`
--
ALTER TABLE `capacitacion3`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `capacitacion4`
--
ALTER TABLE `capacitacion4`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `capacitacion4.1`
--
ALTER TABLE `capacitacion4.1`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `capacitacion4.2`
--
ALTER TABLE `capacitacion4.2`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `capacitacion4_1`
--
ALTER TABLE `capacitacion4_1`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `capacitacion4_2`
--
ALTER TABLE `capacitacion4_2`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `capacitacion5`
--
ALTER TABLE `capacitacion5`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `capacitacion6`
--
ALTER TABLE `capacitacion6`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `capacitacion6.1`
--
ALTER TABLE `capacitacion6.1`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `capacitacion6_1`
--
ALTER TABLE `capacitacion6_1`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `capacitacion7`
--
ALTER TABLE `capacitacion7`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `capacitacion7.1`
--
ALTER TABLE `capacitacion7.1`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `capacitacion7_1`
--
ALTER TABLE `capacitacion7_1`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `informatica`
--
ALTER TABLE `informatica`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `informatica2`
--
ALTER TABLE `informatica2`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `informatica3`
--
ALTER TABLE `informatica3`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `informatica4`
--
ALTER TABLE `informatica4`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `informatica5`
--
ALTER TABLE `informatica5`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `informatica6`
--
ALTER TABLE `informatica6`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `archivo`
--
ALTER TABLE `archivo`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=631;

--
-- AUTO_INCREMENT de la tabla `archivo2`
--
ALTER TABLE `archivo2`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=481;

--
-- AUTO_INCREMENT de la tabla `archivo3`
--
ALTER TABLE `archivo3`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=121;

--
-- AUTO_INCREMENT de la tabla `archivo4`
--
ALTER TABLE `archivo4`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de la tabla `archivo5`
--
ALTER TABLE `archivo5`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de la tabla `archivo6`
--
ALTER TABLE `archivo6`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `archivo7`
--
ALTER TABLE `archivo7`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT de la tabla `asesoria`
--
ALTER TABLE `asesoria`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=147;

--
-- AUTO_INCREMENT de la tabla `asesoria2`
--
ALTER TABLE `asesoria2`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT de la tabla `asesoria3`
--
ALTER TABLE `asesoria3`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de la tabla `capacitacion`
--
ALTER TABLE `capacitacion`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=118;

--
-- AUTO_INCREMENT de la tabla `capacitacion2`
--
ALTER TABLE `capacitacion2`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT de la tabla `capacitacion3`
--
ALTER TABLE `capacitacion3`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `capacitacion4`
--
ALTER TABLE `capacitacion4`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT de la tabla `capacitacion4.1`
--
ALTER TABLE `capacitacion4.1`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `capacitacion4.2`
--
ALTER TABLE `capacitacion4.2`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `capacitacion4_1`
--
ALTER TABLE `capacitacion4_1`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT de la tabla `capacitacion4_2`
--
ALTER TABLE `capacitacion4_2`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT de la tabla `capacitacion5`
--
ALTER TABLE `capacitacion5`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `capacitacion6`
--
ALTER TABLE `capacitacion6`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de la tabla `capacitacion6.1`
--
ALTER TABLE `capacitacion6.1`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `capacitacion6_1`
--
ALTER TABLE `capacitacion6_1`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `capacitacion7`
--
ALTER TABLE `capacitacion7`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `capacitacion7.1`
--
ALTER TABLE `capacitacion7.1`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `capacitacion7_1`
--
ALTER TABLE `capacitacion7_1`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `informatica`
--
ALTER TABLE `informatica`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=121;

--
-- AUTO_INCREMENT de la tabla `informatica2`
--
ALTER TABLE `informatica2`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=93;

--
-- AUTO_INCREMENT de la tabla `informatica3`
--
ALTER TABLE `informatica3`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `informatica4`
--
ALTER TABLE `informatica4`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `informatica5`
--
ALTER TABLE `informatica5`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `informatica6`
--
ALTER TABLE `informatica6`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
