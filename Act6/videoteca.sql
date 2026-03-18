-- phpMyAdmin SQL Dump
-- version 4.8.4
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 24-08-2021 a las 13:31:32
-- Versión del servidor: 5.7.24
-- Versión de PHP: 7.2.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `videoteca`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

DROP TABLE IF EXISTS `clientes`;
CREATE TABLE IF NOT EXISTS `clientes` (
  `id_cliente` int(11) NOT NULL AUTO_INCREMENT,
  `cliente` varchar(64) NOT NULL,
  PRIMARY KEY (`id_cliente`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id_cliente`, `cliente`) VALUES
(1, 'Jorge Perez'),
(2, 'Juan Dominguez'),
(3, 'Jose Luis Lopez');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pelicula`
--

DROP TABLE IF EXISTS `pelicula`;
CREATE TABLE IF NOT EXISTS `pelicula` (
  `id_pelicula` int(11) NOT NULL AUTO_INCREMENT,
  `titulo` varchar(64) NOT NULL,
  `director` varchar(128) NOT NULL,
  `actor` varchar(128) NOT NULL,
  PRIMARY KEY (`id_pelicula`)
) ENGINE=MyISAM AUTO_INCREMENT=12 DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `pelicula`
--

INSERT INTO `pelicula` (`id_pelicula`, `titulo`, `director`, `actor`) VALUES
(1, 'Blade Runner', 'Ridley Scott', 'Harrison Ford'),
(2, 'Alien', 'Ridley Scott', 'Sigourney Weaver'),
(3, 'Doce monos', 'Terry Gilliam', 'Bruce Willis'),
(4, 'Contact', 'Robert Zemeckis', 'Jodie Foster'),
(5, 'Tron', 'Steven Lisberger', 'Jeff Bridges'),
(6, 'Star Wars', 'George Lucas', 'Harrison Ford'),
(7, 'las brujas', 'Robert Zemeckis', 'Anne Hathaway'),
(11, 'Mujer Maravilla', 'Patty Jenkins', 'Gal Gadot'),
(9, 'roma', 'cuarón', 'Yalitza aparicio');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rentas`
--

DROP TABLE IF EXISTS `rentas`;
CREATE TABLE IF NOT EXISTS `rentas` (
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `id_pelicula` int(11) NOT NULL,
  PRIMARY KEY (`id_cliente`,`id_pelicula`,`fecha_inicio`),
  KEY `id_pelicula` (`id_pelicula`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `rentas`
--

INSERT INTO `rentas` (`fecha_inicio`, `fecha_fin`, `id_cliente`, `id_pelicula`) VALUES
('2020-10-19', '2020-10-21', 1, 2),
('2020-10-18', '2020-10-20', 1, 2),
('2020-10-18', '2020-10-20', 1, 3),
('2020-10-18', '2020-10-20', 1, 4),
('2020-10-18', '2020-10-20', 2, 4),
('2020-10-18', '2020-10-20', 1, 5),
('2020-10-19', '2020-10-30', 3, 7),
('2021-02-12', '2021-02-22', 3, 7),
('2021-01-20', '2021-02-23', 2, 11);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

