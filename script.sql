-- =============================================
-- BASE DE DATOS: vallegrande_db
-- =============================================

CREATE DATABASE IF NOT EXISTS vallegrande_db 
CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE vallegrande_db;

-- 1. UBIGEO
CREATE TABLE ubigeo (
    codigo_ubigeo CHAR(6) PRIMARY KEY,
    departamento  VARCHAR(100) NOT NULL,
    provincia     VARCHAR(100) NOT NULL,
    distrito      VARCHAR(100) NOT NULL
);

-- 2. USUARIO ADMIN
CREATE TABLE usuario_admin (
    id_usuario      INT AUTO_INCREMENT PRIMARY KEY,
    username        VARCHAR(50) UNIQUE NOT NULL,
    password_hash   VARCHAR(255) NOT NULL,
    nombres         VARCHAR(100) NOT NULL,
    apellidos       VARCHAR(100) NOT NULL,
    rol             ENUM('admin', 'secretaria') DEFAULT 'admin',
    estado          ENUM('activo', 'inactivo') DEFAULT 'activo',
    last_login      DATETIME NULL,
    created_at      DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 3. PERSONA
CREATE TABLE persona (
    id_persona          INT AUTO_INCREMENT PRIMARY KEY,
    tipo_documento      ENUM('DNI', 'CE', 'PASAPORTE') DEFAULT 'DNI',
    numero_documento    VARCHAR(20) UNIQUE NOT NULL,
    nombres             VARCHAR(100) NOT NULL,
    apellidos           VARCHAR(100) NOT NULL,
    email               VARCHAR(100),
    telefono            VARCHAR(20) NOT NULL,
    direccion           VARCHAR(255),
    codigo_ubigeo       CHAR(6) NULL,
    fecha_nacimiento    DATE NULL,
    created_at          DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (codigo_ubigeo) REFERENCES ubigeo(codigo_ubigeo)
);

-- 4. INSCRIPCIÓN ADMISIÓN
CREATE TABLE inscripcion_admision (
    id_inscripcion          INT AUTO_INCREMENT PRIMARY KEY,
    id_persona              INT NOT NULL,
    carrera                 ENUM('Gestion Agricola', 'Analisis de Sistemas Empresariales') NOT NULL,
    periodo_academico       VARCHAR(10) NOT NULL,
    tiene_copia_dni         BOOLEAN DEFAULT FALSE,
    tiene_certificado_estudios BOOLEAN DEFAULT FALSE,
    estado ENUM('Aprobado', 'No Aprobado') DEFAULT 'Aprobado',
    fuente_contacto         VARCHAR(100),
    observaciones           TEXT,
    created_by              INT NULL,
    created_at              DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_persona) REFERENCES persona(id_persona),
    FOREIGN KEY (created_by) REFERENCES usuario_admin(id_usuario)
);

-- 5. CONSULTAS WEB
CREATE TABLE consulta_web (
    id_consulta             INT AUTO_INCREMENT PRIMARY KEY,
    nombres                 VARCHAR(100) NOT NULL,
    apellidos               VARCHAR(100) NOT NULL,
    email                   VARCHAR(100) NOT NULL,
    telefono                VARCHAR(20),
    categoria_consulta      VARCHAR(150) NOT NULL,
    descripcion_solicitud   TEXT NOT NULL,
    created_at              DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 6. GESTIÓN DE CONSULTAS
CREATE TABLE gestion_consulta (
    id_gestion              INT AUTO_INCREMENT PRIMARY KEY,
    id_consulta             INT NOT NULL,
    created_by              INT NULL,
    estado                  ENUM('Nuevo', 'Respondido', 'Cerrado') DEFAULT 'Nuevo',
    tipo_respuesta          ENUM('Informacion General', 'Costos y Pensiones', 
                                 'Detalles de Carrera', 'Invitacion a Visita', 'Otro') NULL,
    resumen_respuesta       TEXT NULL,
    proxima_accion          TEXT NULL,
    fecha_respuesta         DATETIME NULL,
    created_at              DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at              DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (id_consulta) REFERENCES consulta_web(id_consulta) ON DELETE CASCADE,
    FOREIGN KEY (created_by) REFERENCES usuario_admin(id_usuario) ON DELETE SET NULL
);

-- =============================================
-- USUARIO ADMIN (contraseña: admin123)
-- Hash generado con werkzeug.security.generate_password_hash
-- =============================================
INSERT INTO usuario_admin 
    (username, password_hash, nombres, apellidos, rol, estado)
VALUES 
    ('admin', 'scrypt:32768:8:1$ex0OG2kSEqVPsI96$cd03382fb41d5835a80dd1954438db04a706de64ae35d5fb017261988629433dd6fde75483fdc6969a4621c0d4acb97eb2c6030ee34b253475cdef2e1907b9e2', 
     'Administrador', 'Principal', 'admin', 'activo');

-- =============================================
-- DATOS DE PRUEBA (UBIGEOS, PERSONAS, INSCRIPCIONES)
-- =============================================

INSERT INTO ubigeo (codigo_ubigeo, departamento, provincia, distrito) VALUES
('150101', 'Lima', 'Lima', 'Lima'),
('150102', 'Lima', 'Lima', 'San Isidro'),
('150103', 'Lima', 'Lima', 'Miraflores'),
('150501', 'Lima', 'Cañete', 'San Vicente de Cañete'),
('150502', 'Lima', 'Cañete', 'Imperial'),
('150503', 'Lima', 'Cañete', 'Nuevo Imperial'),
('150504', 'Lima', 'Cañete', 'Quilmaná'),
('150505', 'Lima', 'Cañete', 'San Luis'),
('150506', 'Lima', 'Cañete', 'Lunahuaná');

INSERT INTO persona (tipo_documento, numero_documento, nombres, apellidos, email, telefono, codigo_ubigeo, fecha_nacimiento) VALUES
('DNI', '71234561', 'Juan Carlos', 'Quispe Ramos', 'juan.quispe@email.com', '987654321', '150501', '2005-04-12'),
('DNI', '71234562', 'María Fe', 'López Mendoza', 'maria.lopez@email.com', '912345678', '150501', '2006-08-22'),
('DNI', '71234563', 'Kevin Arnold', 'Chávez Palomino', 'kevin.chavez@email.com', '934567812', '150501', '2004-11-05'),
('DNI', '71234564', 'Rosa María', 'Flores Huamán', 'rosa.flores@email.com', '956781234', '150501', '2005-01-30'),
('CE', '001234567', 'Jean Pierre', 'Dupond', 'jean.dupond@email.com', '978123456', NULL, '2003-07-14'),
('DNI', '71234566', 'Luis Alberto', 'Sánchez Diaz', 'luis.sanchez@email.com', '911223344', '150501', '2006-03-18'),
('DNI', '71234567', 'Diana Carolina', 'Torres Gutiérrez', 'diana.torres@email.com', '955667788', '150501', '2005-09-25'),
('DNI', '71234568', 'Mateo Sebastián', 'Ruiz Castillos', 'mateo.ruiz@email.com', '999888777', '150501', '2004-06-11'),
('DNI', '71234569', 'Camila Belén', 'Espinoza Vega', 'camila.espinoza@email.com', '944556611', '150501', '2005-12-04'),
('DNI', '71234570', 'Diego Alonso', 'Castro Morales', 'diego.castro@email.com', '922334455', '150501', '2006-01-15'),
('DNI', '71234571', 'Andrea Sofía', 'Navarro Ortiz', 'andrea.navarro@email.com', '966778899', '150501', '2005-05-29'),
('DNI', '71234572', 'Bryan Steven', 'Rojas Cárdenas', 'bryan.rojas@email.com', '933445566', '150501', '2004-10-20'),
('PASAPORTE', '00876543', 'Hans', 'Müller', 'hans.muller@email.com', '912987345', NULL, '2002-02-28'),
('DNI', '71234574', 'Fiorella Rubí', 'Vargas Paredes', 'fiorella.vargas@email.com', '988776655', '150501', '2005-07-08'),
('DNI', '71234575', 'Christian Omar', 'Mendoza Farfán', 'christian.mendoza@email.com', '977665544', '150501', '2006-10-02');

INSERT INTO inscripcion_admision 
(id_persona, carrera, periodo_academico, tiene_copia_dni, tiene_certificado_estudios, estado, fuente_contacto, observaciones, created_by)
VALUES
(1, 'Analisis de Sistemas Empresariales', '2026-I', TRUE, TRUE, 'Aprobado', 'Facebook', 'Documentacion completa.', 1),
(2, 'Gestion Agricola', '2026-I', TRUE, FALSE, 'Aprobado', 'Feria Vocacional', 'Falta certificado', 1),
(3, 'Analisis de Sistemas Empresariales', '2026-I', TRUE, TRUE, 'Aprobado', 'Recomendacion', 'Pago realizado', 1),
(4, 'Gestion Agricola', '2026-I', FALSE, FALSE, 'No Aprobado', 'Afiche', 'No asistio', 1),
(5, 'Analisis de Sistemas Empresariales', '2026-I', TRUE, TRUE, 'Aprobado', 'Google', 'Extranjero', 1),
(6, 'Gestion Agricola', '2026-I', TRUE, TRUE, 'Aprobado', 'Facebook', 'Interesado en beca', 1),
(7, 'Analisis de Sistemas Empresariales', '2026-I', TRUE, TRUE, 'Aprobado', 'Instagram', 'Validado', 1),
(8, 'Gestion Agricola', '2026-I', TRUE, FALSE, 'Aprobado', 'Radio', 'Pendiente certificado', 1),
(9, 'Analisis de Sistemas Empresariales', '2026-I', TRUE, TRUE, 'Aprobado', 'Feria', 'Excelente perfil', 1),
(10, 'Gestion Agricola', '2026-I', TRUE, TRUE, 'Aprobado', 'Visita', 'Productor local', 1),
(11, 'Analisis de Sistemas Empresariales', '2026-I', FALSE, TRUE, 'Aprobado', 'Recomendacion', 'Falta DNI', 1),
(12, 'Gestion Agricola', '2026-I', TRUE, TRUE, 'Aprobado', 'Facebook', 'Pre-inscrito', 1),
(13, 'Analisis de Sistemas Empresariales', '2026-I', TRUE, TRUE, 'Aprobado', 'Google', 'Pasaporte validado', 1),
(14, 'Gestion Agricola', '2026-I', FALSE, FALSE, 'No Aprobado', 'Instagram', 'Retiro postulacion', 1),
(15, 'Analisis de Sistemas Empresariales', '2026-I', TRUE, TRUE, 'Aprobado', 'Visita', 'Destacado', 1);

SELECT 'Base de datos creada exitosamente' AS Mensaje;
SELECT COUNT(*) as Total_Usuarios FROM usuario_admin;
SELECT COUNT(*) as Total_Personas FROM persona;
SELECT COUNT(*) as Total_Inscripciones FROM inscripcion_admision;