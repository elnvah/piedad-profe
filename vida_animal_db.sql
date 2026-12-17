CREATE DATABASE IF NOT EXISTS vida_animal_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE vida_animal_db;

DROP TABLE IF EXISTS paciente;
DROP TABLE IF EXISTS tutor;

CREATE TABLE tutor (
    rut VARCHAR(12) NOT NULL,
    nombre_completo VARCHAR(100) NOT NULL,
    telefono CHAR(9) NOT NULL,
    CONSTRAINT pk_tutor PRIMARY KEY (rut)
);

CREATE TABLE paciente (
    codigo_ficha VARCHAR(10) NOT NULL,
    nombre VARCHAR(60) NOT NULL,
    raza VARCHAR(60) NOT NULL,
    edad_meses INT NOT NULL,
    peso_kg DECIMAL(5,2) NOT NULL,
    estado VARCHAR(25) NOT NULL,
    tipo_paciente VARCHAR(15) NOT NULL,
    rut_tutor VARCHAR(12) NOT NULL,
    tamano VARCHAR(20) NULL,
    nivel_actividad VARCHAR(20) NULL,
    tipo_pelaje VARCHAR(20) NULL,
    es_indoor BOOLEAN NULL,
    envergadura_cm INT NULL,
    especie_tipo VARCHAR(20) NULL,
    CONSTRAINT pk_paciente PRIMARY KEY (codigo_ficha),
    CONSTRAINT fk_paciente_tutor FOREIGN KEY (rut_tutor)
        REFERENCES tutor(rut)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO tutor (rut, nombre_completo, telefono) VALUES
('18456321-7', 'Camila Rojas Soto', '987654321'),
('19234876-2', 'Matias Silva Perez', '976543210');

INSERT INTO paciente (
    codigo_ficha, nombre, raza, edad_meses, peso_kg, estado, tipo_paciente,
    rut_tutor, tamano, nivel_actividad, tipo_pelaje, es_indoor, envergadura_cm, especie_tipo
) VALUES
('PAC-0101', 'Rocky', 'Golden Retriever', 36, 29.50, 'INGRESADO', 'PERRO', '18456321-7', 'grande', 'alto', NULL, NULL, NULL, NULL),
('PAC-0102', 'Mishi', 'Persa', 24, 4.30, 'EN_ATENCION', 'GATO', '18456321-7', NULL, NULL, 'largo', TRUE, NULL, NULL),
('PAC-0103', 'Kiko', 'Ninfa', 14, 0.12, 'LISTO_PARA_RETIRO', 'AVE', '19234876-2', NULL, NULL, NULL, NULL, 35, 'psitacido');
