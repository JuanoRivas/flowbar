-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 26-11-2026 a las 02:03:55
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
-- Base de datos: `proyecto`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asignado`
--

CREATE TABLE `asignado` (
  `id` bigint(20) NOT NULL,
  `id_pedido` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `id_trabajador` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add content type', 4, 'add_contenttype'),
(14, 'Can change content type', 4, 'change_contenttype'),
(15, 'Can delete content type', 4, 'delete_contenttype'),
(16, 'Can view content type', 4, 'view_contenttype'),
(17, 'Can add session', 5, 'add_session'),
(18, 'Can change session', 5, 'change_session'),
(19, 'Can delete session', 5, 'delete_session'),
(20, 'Can view session', 5, 'view_session'),
(21, 'Can add cliente', 6, 'add_cliente'),
(22, 'Can change cliente', 6, 'change_cliente'),
(23, 'Can delete cliente', 6, 'delete_cliente'),
(24, 'Can view cliente', 6, 'view_cliente'),
(25, 'Can add sucursal', 7, 'add_sucursal'),
(26, 'Can change sucursal', 7, 'change_sucursal'),
(27, 'Can delete sucursal', 7, 'delete_sucursal'),
(28, 'Can view sucursal', 7, 'view_sucursal'),
(29, 'Can add trabajador', 8, 'add_trabajador'),
(30, 'Can change trabajador', 8, 'change_trabajador'),
(31, 'Can delete trabajador', 8, 'delete_trabajador'),
(32, 'Can view trabajador', 8, 'view_trabajador'),
(33, 'Can add user', 9, 'add_user'),
(34, 'Can change user', 9, 'change_user'),
(35, 'Can delete user', 9, 'delete_user'),
(36, 'Can view user', 9, 'view_user'),
(37, 'Can add producto', 10, 'add_producto'),
(38, 'Can change producto', 10, 'change_producto'),
(39, 'Can delete producto', 10, 'delete_producto'),
(40, 'Can view producto', 10, 'view_producto'),
(41, 'Can add asignado', 11, 'add_asignado'),
(42, 'Can change asignado', 11, 'change_asignado'),
(43, 'Can delete asignado', 11, 'delete_asignado'),
(44, 'Can view asignado', 11, 'view_asignado'),
(45, 'Can add detalle pedido', 12, 'add_detallepedido'),
(46, 'Can change detalle pedido', 12, 'change_detallepedido'),
(47, 'Can delete detalle pedido', 12, 'delete_detallepedido'),
(48, 'Can view detalle pedido', 12, 'view_detallepedido'),
(49, 'Can add pedidos', 13, 'add_pedidos'),
(50, 'Can change pedidos', 13, 'change_pedidos'),
(51, 'Can delete pedidos', 13, 'delete_pedidos'),
(52, 'Can view pedidos', 13, 'view_pedidos');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `id_cliente` int(11) NOT NULL,
  `nom_cliente` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`id_cliente`, `nom_cliente`) VALUES
(1, 'Admin'),
(2, 'IGNACIO'),
(3, 'Kevin'),
(4, 'Rafael123'),
(5, 'eljefazo'),
(6, 'JuanR');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_pedido`
--

CREATE TABLE `detalle_pedido` (
  `id` bigint(20) NOT NULL,
  `cantidad` int(11) DEFAULT NULL,
  `id_pedido` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_pedido`
--

INSERT INTO `detalle_pedido` (`id`, `cantidad`, `id_pedido`, `id_producto`) VALUES
(1, 1, 1, 3),
(2, 1, 2, 5),
(3, 1, 3, 1),
(4, 3, 4, 1),
(5, 1, 5, 2),
(6, 1, 5, 1),
(7, 1, 6, 1),
(8, 1, 7, 5),
(9, 1, 8, 19),
(10, 1, 9, 3),
(11, 1, 10, 1),
(12, 2, 11, 1),
(13, 1, 12, 1),
(14, 1, 12, 2),
(15, 1, 12, 4),
(16, 1, 13, 1),
(17, 1, 14, 1),
(18, 1, 15, 1),
(19, 1, 16, 1),
(20, 1, 17, 1),
(21, 1, 18, 1),
(22, 1, 19, 1),
(23, 1, 20, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2026-11-17 02:47:29.830682', '5', 'JuanR', 1, '[{\"added\": {}}]', 9, 4),
(2, '2026-11-17 02:47:51.066206', '5', 'JuanR', 2, '[{\"changed\": {\"fields\": [\"First name\", \"Last name\", \"Email address\", \"Is bartender\"]}}]', 9, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'contenttypes', 'contenttype'),
(10, 'menu', 'producto'),
(11, 'orders', 'asignado'),
(12, 'orders', 'detallepedido'),
(13, 'orders', 'pedidos'),
(5, 'sessions', 'session'),
(6, 'users', 'cliente'),
(7, 'users', 'sucursal'),
(8, 'users', 'trabajador'),
(9, 'users', 'user');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-11-23 02:26:09.346816'),
(2, 'contenttypes', '0002_remove_content_type_name', '2025-11-23 02:26:09.405162'),
(3, 'auth', '0001_initial', '2025-11-23 02:26:09.680097'),
(4, 'auth', '0002_alter_permission_name_max_length', '2025-11-23 02:26:09.733387'),
(5, 'auth', '0003_alter_user_email_max_length', '2025-11-23 02:26:09.739969'),
(6, 'auth', '0004_alter_user_username_opts', '2025-11-23 02:26:09.745725'),
(7, 'auth', '0005_alter_user_last_login_null', '2025-11-23 02:26:09.751382'),
(8, 'auth', '0006_require_contenttypes_0002', '2025-11-23 02:26:09.753001'),
(9, 'auth', '0007_alter_validators_add_error_messages', '2025-11-23 02:26:09.760055'),
(10, 'auth', '0008_alter_user_username_max_length', '2025-11-23 02:26:09.765593'),
(11, 'auth', '0009_alter_user_last_name_max_length', '2025-11-23 02:26:09.771218'),
(12, 'auth', '0010_alter_group_name_max_length', '2025-11-23 02:26:09.798333'),
(13, 'auth', '0011_update_proxy_permissions', '2025-11-23 02:26:09.804932'),
(14, 'auth', '0012_alter_user_first_name_max_length', '2025-11-23 02:26:09.810607'),
(15, 'users', '0001_initial', '2025-11-23 02:26:10.188684'),
(16, 'admin', '0001_initial', '2025-11-23 02:26:10.323472'),
(17, 'admin', '0002_logentry_remove_auto_add', '2025-11-23 02:26:10.333210'),
(18, 'admin', '0003_logentry_add_action_flag_choices', '2025-11-23 02:26:10.342462'),
(19, 'menu', '0001_initial', '2025-11-23 02:26:10.344991'),
(20, 'orders', '0001_initial', '2025-11-23 02:26:10.422219'),
(21, 'orders', '0002_initial', '2025-11-23 02:26:10.923961'),
(22, 'sessions', '0001_initial', '2025-11-23 02:26:10.957268'),
(23, 'users', '0002_user_trabajador_asociado', '2026-11-17 02:34:43.867458');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('66a22ew7j0t4xu23wcwbochicgy2em4t', '.eJxVjDEOgzAQBP9ydWT5HNtgyvS8Ad2d7UASgYShQvw9IFEk7c7MbtDRuvTdWtLcDREacHD73ZjkncYTxBeNz0nJNC7zwOpU1EWLaqeYPo_L_TvoqfRHXRub6sy-Ns5njAHZ0L0i0YTOoUVE1k5XKZOhYBOLeKu9HEXWgUM-ToXmBZoNEBrc9y88Wzwf:1xWNkj:wJTMheisRFUWlsp4E0tSI0yrGkeSkrttCTRxhzugW7Y', '2026-12-10 00:54:21.606788'),
('gpe2q4zuzucoa2brcmtcx72oullulqkr', '.eJxVjEsOwiAUAO_C2pDC41Ncuu8ZyHt8pGogKe3KeHdD0oVuZybzZh6Pvfijp82vkV2ZYJdfRhieqQ4RH1jvjYdW920lPhJ-2s6XFtPrdrZ_g4K9jG0QLkPSmnCyiNrm2SKYbDCmSeksZhBOuySNVVK5AGSAnJSRdJAgLft8AdzVN0Y:1vN1oR:7GllNyOl55s9djy4MU9h2jydhiLdEizuk-sEA9gsPPM', '2025-12-07 04:34:59.291160');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

CREATE TABLE `pedidos` (
  `id_pedido` int(11) NOT NULL,
  `fecha_hora` datetime(6) DEFAULT NULL,
  `forma_pago` varchar(13) DEFAULT NULL,
  `estado` varchar(20) NOT NULL,
  `id_cliente` int(11) DEFAULT NULL,
  `id_sucursal` int(11) DEFAULT NULL,
  `id_trabajador` int(11) DEFAULT NULL,
  `mesa` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pedidos`
--

INSERT INTO `pedidos` (`id_pedido`, `fecha_hora`, `forma_pago`, `estado`, `id_cliente`, `id_sucursal`, `id_trabajador`, `mesa`) VALUES
(1, '2025-11-23 03:58:21.239916', 'Tarjeta', 'ENTREGADO', 2, NULL, 1, NULL),
(2, '2025-11-23 03:58:50.536491', 'Tarjeta', 'ENTREGADO', 2, NULL, 1, NULL),
(3, '2026-11-17 17:57:03.135134', 'Tarjeta', 'ENTREGADO', 4, NULL, 1, NULL),
(4, '2026-11-26 00:15:44.206904', 'Tarjeta', 'ENTREGADO', 5, NULL, 1, 1),
(5, '2026-11-26 00:18:37.730572', 'Tarjeta', 'ENTREGADO', 5, NULL, 1, 1),
(6, '2026-11-26 00:18:44.877999', 'Tarjeta', 'ENTREGADO', 5, NULL, 1, 1),
(7, '2026-11-26 00:19:06.701093', 'Tarjeta', 'ENTREGADO', 5, NULL, 1, 22),
(8, '2026-11-26 00:23:31.614005', 'Efectivo', 'ENTREGADO', 5, NULL, 1, 5),
(9, '2026-11-26 00:27:07.849540', 'Tarjeta', 'ENTREGADO', 5, NULL, 1, NULL),
(10, '2026-11-26 00:28:51.724000', 'Tarjeta', 'ENTREGADO', 6, NULL, 1, NULL),
(11, '2026-11-26 00:37:14.341431', 'Efectivo', 'ENTREGADO', 5, NULL, 1, NULL),
(12, '2026-11-26 00:37:38.497482', 'Efectivo', 'ENTREGADO', 5, NULL, 1, 2),
(13, '2026-11-26 00:37:46.490225', 'Tarjeta', 'ENTREGADO', 5, NULL, 1, 12),
(14, '2026-11-26 00:37:52.595058', 'Transferencia', 'ENTREGADO', 5, NULL, 1, NULL),
(15, '2026-11-26 00:37:58.720033', 'Efectivo', 'ENTREGADO', 5, NULL, 1, NULL),
(16, '2026-11-26 00:39:52.374824', 'Tarjeta', 'PREPARACION', 6, NULL, 1, NULL),
(17, '2026-11-26 00:40:41.720295', 'Tarjeta', 'PREPARACION', 6, NULL, 1, NULL),
(18, '2026-11-26 00:42:20.685206', 'Tarjeta', 'PREPARACION', 6, NULL, 1, NULL),
(19, '2026-11-26 00:42:25.138383', 'Tarjeta', 'PREPARACION', 6, NULL, 1, NULL),
(20, '2026-11-26 00:47:08.487643', 'Tarjeta', 'PREPARACION', 6, NULL, 1, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `id_producto` int(11) NOT NULL,
  `descripcion` varchar(100) DEFAULT NULL,
  `precio` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`id_producto`, `descripcion`, `precio`) VALUES
(1, 'Piscola', 4500),
(2, 'Cuba Libre', 5000),
(3, 'Ramazzotti', 5500),
(4, 'Tropical Gin', 6000),
(5, 'Cerveza Corona', 4000),
(6, 'Coca-Cola 350ml', 2000),
(7, 'Sprite 350ml', 2000),
(8, 'Whisky Jack Daniel’s', 25000),
(9, 'Vodka Absolut 750ml', 23000),
(10, 'Ron Bacardi 750ml', 21000),
(11, 'Mojito Clásico', 6500),
(12, 'Mojito Frambuesa', 7000),
(13, 'Aperol Spritz', 6000),
(14, 'Tequila Margarita', 5500),
(15, 'Pisco Sour', 5000),
(16, 'Cerveza Royal Guard', 3500),
(17, 'Cerveza Austral Calafate', 4500),
(18, 'Cerveza Kunstmann Torobayo', 4500),
(19, 'Agua Mineral Sin Gas', 1500),
(20, 'Agua Mineral Con Gas', 1500),
(21, 'Red Bull', 3000),
(22, 'Jugo Natural', 2500);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sucursal`
--

CREATE TABLE `sucursal` (
  `id_sucursal` int(11) NOT NULL,
  `ubi_sucursal` varchar(40) DEFAULT NULL,
  `nom_sucursal` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `trabajador`
--

CREATE TABLE `trabajador` (
  `id_trabajador` int(11) NOT NULL,
  `id_sucursal` int(11) DEFAULT NULL,
  `nom_trabajador` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `trabajador`
--

INSERT INTO `trabajador` (`id_trabajador`, `id_sucursal`, `nom_trabajador`) VALUES
(1, NULL, 'Juan Pérez');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users_user`
--

CREATE TABLE `users_user` (
  `id` bigint(20) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `is_bartender` tinyint(1) NOT NULL,
  `avatar` varchar(100) DEFAULT NULL,
  `cliente_asociado_id` int(11) DEFAULT NULL,
  `trabajador_asociado_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `users_user`
--

INSERT INTO `users_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`, `is_bartender`, `avatar`, `cliente_asociado_id`, `trabajador_asociado_id`) VALUES
(1, 'pbkdf2_sha256$600000$ChS4wpw8amfj5EjSvkN44u$WlbeGdTFCmSrNlp+499MToc5sokMWauRyUFfkXLQTc8=', '2025-11-23 04:34:59.286673', 1, 'Admin', '', '', 'rlagos24@alumnos.utalca.cl', 1, 1, '2025-11-23 03:56:16.773195', 0, '', 1, NULL),
(2, 'pbkdf2_sha256$600000$giZe7PB8dyHkkFWz6VevtK$u62l7Xbk67CWHRCc5l4wNzvRZJbRxChJir56jpvm5M4=', '2025-11-23 03:58:16.089074', 0, 'IGNACIO', '', '', '', 0, 1, '2025-11-23 03:58:01.450428', 0, '', 2, NULL),
(3, 'pbkdf2_sha256$600000$ldRa4QrPpvT2rAK130nR8K$t0fcFia3bPxlPRbFulTjb8rv7ZhhEGh6KEd9u7Fnavc=', '2026-11-17 02:45:00.848948', 0, 'Kevin', '', '', '', 0, 1, '2026-11-17 02:44:48.415395', 0, '', 3, NULL),
(4, 'pbkdf2_sha256$600000$O5CpszcYeKx1dRFJMF4oCG$W2LavwEFSbDcDRBeoe7UmOKFCPlfcep+5/FFNQCXG68=', '2026-11-17 17:57:39.836738', 1, 'FrancoC', '', '', 'fcarcamo24@alumnos.utalca.cl', 1, 1, '2026-11-17 02:46:23.198244', 0, '', NULL, NULL),
(5, 'pbkdf2_sha256$600000$sr8WCtaQjz5Ihc3VGFP6nM$vNZbIRhh97xwh6L8uIA0xIP+jDDfKAejDpW946sCP2U=', '2026-11-26 00:38:29.053796', 0, 'JuanR', 'Juan', 'Rivas', 'jrivas24@alumnos.utalca.cl', 0, 1, '2026-11-17 02:47:29.000000', 1, '', 6, NULL),
(6, 'pbkdf2_sha256$600000$z14eHnvg3zEllFS1l311Qd$R9pE5+6MJHOCd7rRtHPE04XtbruaujwTdXBlfgLjP2k=', '2026-11-17 17:58:00.724630', 0, 'Rafael123', '', '', '', 0, 1, '2026-11-17 17:56:32.089348', 0, '', 4, NULL),
(7, 'pbkdf2_sha256$600000$YvDpqz7VdXAOdyMEEF6H3c$bcdW7wyS3+icTc3ix0fQAmnQCV5S1QdypE1xfaFTWDs=', '2026-11-26 00:37:05.568592', 0, 'eljefazo', '', '', '', 0, 1, '2026-11-26 00:15:14.537033', 0, '', 5, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users_user_groups`
--

CREATE TABLE `users_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users_user_user_permissions`
--

CREATE TABLE `users_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `asignado`
--
ALTER TABLE `asignado`
  ADD PRIMARY KEY (`id`),
  ADD KEY `asignado_id_pedido_736ab42d_fk_pedidos_id_pedido` (`id_pedido`),
  ADD KEY `asignado_id_producto_90f104f5_fk_producto_id_producto` (`id_producto`),
  ADD KEY `asignado_id_trabajador_037bc8db_fk_trabajador_id_trabajador` (`id_trabajador`);

--
-- Indices de la tabla `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indices de la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indices de la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`id_cliente`);

--
-- Indices de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD PRIMARY KEY (`id`),
  ADD KEY `detalle_pedido_id_pedido_a2d68cb7_fk_pedidos_id_pedido` (`id_pedido`),
  ADD KEY `detalle_pedido_id_producto_4faf6585_fk_producto_id_producto` (`id_producto`);

--
-- Indices de la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_users_user_id` (`user_id`);

--
-- Indices de la tabla `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indices de la tabla `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indices de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id_pedido`),
  ADD KEY `pedidos_id_cliente_52dfa804_fk_cliente_id_cliente` (`id_cliente`),
  ADD KEY `pedidos_id_sucursal_1946edfc_fk_sucursal_id_sucursal` (`id_sucursal`),
  ADD KEY `pedidos_id_trabajador_0e1d733e_fk_trabajador_id_trabajador` (`id_trabajador`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`id_producto`);

--
-- Indices de la tabla `sucursal`
--
ALTER TABLE `sucursal`
  ADD PRIMARY KEY (`id_sucursal`);

--
-- Indices de la tabla `trabajador`
--
ALTER TABLE `trabajador`
  ADD PRIMARY KEY (`id_trabajador`),
  ADD KEY `id_sucursal` (`id_sucursal`);

--
-- Indices de la tabla `users_user`
--
ALTER TABLE `users_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `cliente_asociado_id` (`cliente_asociado_id`),
  ADD UNIQUE KEY `trabajador_asociado_id` (`trabajador_asociado_id`);

--
-- Indices de la tabla `users_user_groups`
--
ALTER TABLE `users_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_user_groups_user_id_group_id_b88eab82_uniq` (`user_id`,`group_id`),
  ADD KEY `users_user_groups_group_id_9afc8d0e_fk_auth_group_id` (`group_id`);

--
-- Indices de la tabla `users_user_user_permissions`
--
ALTER TABLE `users_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_user_user_permissions_user_id_permission_id_43338c45_uniq` (`user_id`,`permission_id`),
  ADD KEY `users_user_user_perm_permission_id_0b93982e_fk_auth_perm` (`permission_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `asignado`
--
ALTER TABLE `asignado`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT de la tabla `cliente`
--
ALTER TABLE `cliente`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id_pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `producto`
--
ALTER TABLE `producto`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT de la tabla `sucursal`
--
ALTER TABLE `sucursal`
  MODIFY `id_sucursal` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `trabajador`
--
ALTER TABLE `trabajador`
  MODIFY `id_trabajador` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `users_user`
--
ALTER TABLE `users_user`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `users_user_groups`
--
ALTER TABLE `users_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `users_user_user_permissions`
--
ALTER TABLE `users_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `asignado`
--
ALTER TABLE `asignado`
  ADD CONSTRAINT `asignado_id_pedido_736ab42d_fk_pedidos_id_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`),
  ADD CONSTRAINT `asignado_id_producto_90f104f5_fk_producto_id_producto` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`),
  ADD CONSTRAINT `asignado_id_trabajador_037bc8db_fk_trabajador_id_trabajador` FOREIGN KEY (`id_trabajador`) REFERENCES `trabajador` (`id_trabajador`);

--
-- Filtros para la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Filtros para la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Filtros para la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD CONSTRAINT `detalle_pedido_id_pedido_a2d68cb7_fk_pedidos_id_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`),
  ADD CONSTRAINT `detalle_pedido_id_producto_4faf6585_fk_producto_id_producto` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`);

--
-- Filtros para la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_users_user_id` FOREIGN KEY (`user_id`) REFERENCES `users_user` (`id`);

--
-- Filtros para la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD CONSTRAINT `pedidos_id_cliente_52dfa804_fk_cliente_id_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`),
  ADD CONSTRAINT `pedidos_id_sucursal_1946edfc_fk_sucursal_id_sucursal` FOREIGN KEY (`id_sucursal`) REFERENCES `sucursal` (`id_sucursal`),
  ADD CONSTRAINT `pedidos_id_trabajador_0e1d733e_fk_trabajador_id_trabajador` FOREIGN KEY (`id_trabajador`) REFERENCES `trabajador` (`id_trabajador`);

--
-- Filtros para la tabla `trabajador`
--
ALTER TABLE `trabajador`
  ADD CONSTRAINT `trabajador_ibfk_1` FOREIGN KEY (`id_sucursal`) REFERENCES `sucursal` (`id_sucursal`);

--
-- Filtros para la tabla `users_user`
--
ALTER TABLE `users_user`
  ADD CONSTRAINT `users_user_cliente_asociado_id_23ab426c_fk_cliente_id_cliente` FOREIGN KEY (`cliente_asociado_id`) REFERENCES `cliente` (`id_cliente`);

--
-- Filtros para la tabla `users_user_groups`
--
ALTER TABLE `users_user_groups`
  ADD CONSTRAINT `users_user_groups_group_id_9afc8d0e_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `users_user_groups_user_id_5f6f5a90_fk_users_user_id` FOREIGN KEY (`user_id`) REFERENCES `users_user` (`id`);

--
-- Filtros para la tabla `users_user_user_permissions`
--
ALTER TABLE `users_user_user_permissions`
  ADD CONSTRAINT `users_user_user_perm_permission_id_0b93982e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `users_user_user_permissions_user_id_20aca447_fk_users_user_id` FOREIGN KEY (`user_id`) REFERENCES `users_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
