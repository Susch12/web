-- ============================================================
--  BASE DE DATOS: horoscopos
--  Actividad 6 - Basada en formulario de registro Act. 5
--  Signos del Zodiaco
-- ============================================================

DROP DATABASE IF EXISTS horoscopos;
CREATE DATABASE horoscopos
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_spanish_ci;

USE horoscopos;

-- ============================================================
--  TABLAS CON SOLO LLAVE PRIMARIA (sin llaves foráneas)
-- ============================================================

-- ------------------------------------------------------------
-- Tabla 1: generos
-- Almacena los géneros disponibles en el formulario de registro
-- ------------------------------------------------------------
CREATE TABLE generos (
    id_genero   TINYINT UNSIGNED    NOT NULL AUTO_INCREMENT,
    descripcion VARCHAR(30)         NOT NULL,
    CONSTRAINT pk_genero PRIMARY KEY (id_genero)
);

-- ------------------------------------------------------------
-- Tabla 2: sitios_horoscopo
-- Sitios web donde el usuario consulta su horóscopo
-- (Univisión, horoscopo.eu, elhoroscopodehoy.es)
-- ------------------------------------------------------------
CREATE TABLE sitios_horoscopo (
    id_sitio    TINYINT UNSIGNED    NOT NULL AUTO_INCREMENT,
    nombre      VARCHAR(50)         NOT NULL,
    url         VARCHAR(100)        NOT NULL,
    CONSTRAINT pk_sitio PRIMARY KEY (id_sitio)
);

-- ------------------------------------------------------------
-- Tabla 3: signos_zodiacales
-- Catálogo de los 12 signos del zodiaco mostrados en Act. 5
-- ------------------------------------------------------------
CREATE TABLE signos_zodiacales (
    id_signo        TINYINT UNSIGNED    NOT NULL AUTO_INCREMENT,
    nombre          VARCHAR(20)         NOT NULL,
    simbolo         VARCHAR(5)          NOT NULL,
    fecha_inicio    VARCHAR(25)         NOT NULL,
    fecha_fin       VARCHAR(25)         NOT NULL,
    elemento        ENUM('Fuego','Tierra','Aire','Agua') NOT NULL,
    cualidad        ENUM('Cardinal','Fijo','Mutable')    NOT NULL,
    planeta_regente VARCHAR(30)         NOT NULL,
    personalidad    TEXT                NOT NULL,
    CONSTRAINT pk_signo PRIMARY KEY (id_signo)
);

-- ============================================================
--  TABLAS CON LLAVES FORÁNEAS
-- ============================================================

-- ------------------------------------------------------------
-- Tabla 4: usuarios
-- Datos del formulario de registro de perfil (Act. 5)
-- FK → generos, FK → signos_zodiacales
-- ------------------------------------------------------------
CREATE TABLE usuarios (
    id_usuario      INT UNSIGNED        NOT NULL AUTO_INCREMENT,
    nombre          VARCHAR(50)         NOT NULL,
    apellido_paterno VARCHAR(50)        NOT NULL,
    apellido_materno VARCHAR(50)            NULL,
    nick            VARCHAR(30)         NOT NULL,
    correo          VARCHAR(100)        NOT NULL,
    contrasena      VARCHAR(255)        NOT NULL,
    id_genero       TINYINT UNSIGNED        NULL,
    id_signo        TINYINT UNSIGNED        NULL,
    fecha_registro  TIMESTAMP           NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_usuario       PRIMARY KEY (id_usuario),
    CONSTRAINT uq_nick          UNIQUE (nick),
    CONSTRAINT uq_correo        UNIQUE (correo),
    CONSTRAINT fk_usuario_genero FOREIGN KEY (id_genero)
        REFERENCES generos(id_genero)
        ON UPDATE CASCADE ON DELETE SET NULL,
    CONSTRAINT fk_usuario_signo  FOREIGN KEY (id_signo)
        REFERENCES signos_zodiacales(id_signo)
        ON UPDATE CASCADE ON DELETE SET NULL
);

-- ------------------------------------------------------------
-- Tabla 5: usuario_sitios
-- Relación muchos-a-muchos: un usuario puede seleccionar
-- una o varias páginas de consulta de horóscopo
-- FK → usuarios, FK → sitios_horoscopo
-- ------------------------------------------------------------
CREATE TABLE usuario_sitios (
    id_us       INT UNSIGNED        NOT NULL AUTO_INCREMENT,
    id_usuario  INT UNSIGNED        NOT NULL,
    id_sitio    TINYINT UNSIGNED    NOT NULL,
    CONSTRAINT pk_us            PRIMARY KEY (id_us),
    CONSTRAINT uq_usuario_sitio UNIQUE (id_usuario, id_sitio),
    CONSTRAINT fk_us_usuario    FOREIGN KEY (id_usuario)
        REFERENCES usuarios(id_usuario)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_us_sitio      FOREIGN KEY (id_sitio)
        REFERENCES sitios_horoscopo(id_sitio)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- ============================================================
--  INSERT — Tablas sin llaves foráneas primero
-- ============================================================

-- Géneros
INSERT INTO generos (descripcion) VALUES
    ('Masculino'),
    ('Femenino'),
    ('No binario'),
    ('Prefiero no decirlo');

-- Sitios de consulta de horóscopo (los 3 del formulario)
INSERT INTO sitios_horoscopo (nombre, url) VALUES
    ('Univisión',           'https://www.univision.com/horoscopo'),
    ('Horoscopo.eu',        'https://www.horoscopo.eu'),
    ('El Horóscopo de Hoy', 'https://www.elhoroscopodehoy.es');

-- Signos del Zodiaco (los 12 de la actividad 5)
INSERT INTO signos_zodiacales
    (nombre, simbolo, fecha_inicio, fecha_fin, elemento, cualidad, planeta_regente, personalidad)
VALUES
    ('Aries',       '♈', '21 de marzo',     '19 de abril',      'Fuego',  'Cardinal', 'Marte',            'Valiente, enérgico, pionero y competitivo. Líder natural con gran iniciativa y pasión.'),
    ('Tauro',       '♉', '20 de abril',     '20 de mayo',       'Tierra', 'Fijo',     'Venus',            'Paciente, confiable, práctico y dedicado. Valora la estabilidad y los placeres sensoriales.'),
    ('Géminis',     '♊', '21 de mayo',      '20 de junio',      'Aire',   'Mutable',  'Mercurio',         'Curioso, adaptable, comunicativo y versátil. Excelente conversador con mente ágil.'),
    ('Cáncer',      '♋', '21 de junio',     '22 de julio',      'Agua',   'Cardinal', 'Luna',             'Emocional, intuitivo, protector y hogareño. Muy sensible y leal a sus seres queridos.'),
    ('Leo',         '♌', '23 de julio',     '22 de agosto',     'Fuego',  'Fijo',     'Sol',              'Carismático, creativo, generoso y orgulloso. Irradia confianza y amor por la vida.'),
    ('Virgo',       '♍', '23 de agosto',    '22 de septiembre', 'Tierra', 'Mutable',  'Mercurio',         'Meticuloso, analítico, servicial y perfeccionista. Gran atención al detalle y sentido práctico.'),
    ('Libra',       '♎', '23 de septiembre','22 de octubre',    'Aire',   'Cardinal', 'Venus',            'Diplomático, encantador, justo y sociable. Busca el equilibrio y la armonía.'),
    ('Escorpio',    '♏', '23 de octubre',   '21 de noviembre',  'Agua',   'Fijo',     'Plutón/Marte',     'Intenso, apasionado, misterioso y determinado. Profundamente emocional y magnético.'),
    ('Sagitario',   '♐', '22 de noviembre', '21 de diciembre',  'Fuego',  'Mutable',  'Júpiter',          'Optimista, aventurero, filosófico y honesto. Ama la libertad y la exploración.'),
    ('Capricornio', '♑', '22 de diciembre', '19 de enero',      'Tierra', 'Cardinal', 'Saturno',          'Ambicioso, disciplinado, responsable y persistente. Trabajador incansable.'),
    ('Acuario',     '♒', '20 de enero',     '18 de febrero',    'Aire',   'Fijo',     'Urano/Saturno',    'Innovador, independiente, humanitario y original. Visionario con ideas progresistas.'),
    ('Piscis',      '♓', '19 de febrero',   '20 de marzo',      'Agua',   'Mutable',  'Neptuno/Júpiter',  'Compasivo, artístico, intuitivo y soñador. Empático con rica vida interior.');

-- ============================================================
--  INSERT — Tablas con llaves foráneas
-- ============================================================

-- Usuarios (referencia generos y signos_zodiacales)
INSERT INTO usuarios
    (nombre, apellido_paterno, apellido_materno, nick, correo, contrasena, id_genero, id_signo)
VALUES
    ('Laura',   'García',    'Mendoza',  'lauraG',   'laura@gmail.com',   SHA2('Laura2024!',   256), 2, 2),   -- Femenino, Tauro
    ('Carlos',  'Ramírez',   'Torres',   'carlosR',  'carlos@gmail.com',  SHA2('Carlos2024!',  256), 1, 5),   -- Masculino, Leo
    ('Sofía',   'López',     'Vega',     'sofiaL',   'sofia@hotmail.com', SHA2('Sofia2024!',   256), 2, 8),   -- Femenino, Escorpio
    ('Andrés',  'Hernández', NULL,       'andresH',  'andres@yahoo.com',  SHA2('Andres2024!',  256), 1, 1),   -- Masculino, Aries
    ('Valeria', 'Martínez',  'Ruiz',     'valeriaM', 'valeria@gmail.com', SHA2('Valeria2024!', 256), 4, 12);  -- No binario, Piscis

-- Sitios que consulta cada usuario (relación muchos-a-muchos)
-- Laura     → Univisión, Horoscopo.eu
-- Carlos    → las 3 páginas
-- Sofía     → El Horóscopo de Hoy
-- Andrés    → Univisión
-- Valeria   → Horoscopo.eu, El Horóscopo de Hoy
INSERT INTO usuario_sitios (id_usuario, id_sitio) VALUES
    (1, 1),  -- Laura      → Univisión
    (1, 2),  -- Laura      → Horoscopo.eu
    (2, 1),  -- Carlos     → Univisión
    (2, 2),  -- Carlos     → Horoscopo.eu
    (2, 3),  -- Carlos     → El Horóscopo de Hoy
    (3, 3),  -- Sofía      → El Horóscopo de Hoy
    (4, 1),  -- Andrés     → Univisión
    (5, 2),  -- Valeria    → Horoscopo.eu
    (5, 3);  -- Valeria    → El Horóscopo de Hoy

-- ============================================================
--  CONSULTAS DE VERIFICACIÓN
-- ============================================================

-- Ver todos los usuarios con su género y signo
SELECT
    u.id_usuario,
    CONCAT(u.nombre, ' ', u.apellido_paterno) AS nombre_completo,
    u.nick,
    u.correo,
    g.descripcion   AS genero,
    s.nombre        AS signo,
    s.simbolo
FROM usuarios u
    LEFT JOIN generos           g ON u.id_genero = g.id_genero
    LEFT JOIN signos_zodiacales s ON u.id_signo  = s.id_signo;

-- Ver los sitios que consulta cada usuario
SELECT
    CONCAT(u.nombre, ' ', u.apellido_paterno) AS usuario,
    sh.nombre   AS sitio,
    sh.url
FROM usuario_sitios us
    JOIN usuarios        u  ON us.id_usuario = u.id_usuario
    JOIN sitios_horoscopo sh ON us.id_sitio   = sh.id_sitio
ORDER BY u.id_usuario;
