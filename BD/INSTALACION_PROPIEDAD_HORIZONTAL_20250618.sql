/* 
DESCRIPCION: 	ARCHIVO DE CONFIGURACIÓN PARA LA BASE DE DATOS PROPIEDAD_HORIZONTAL
FECHA:		 	MAYO 22 DE 2025
AUTOR:			JOSÉ LUIS BAUTISTA BELTRÁN
*/
-- ****************************** BASE DE DATOS ******************************************
DROP DATABASE propiedad_horizontal;
CREATE DATABASE propiedad_horizontal;
USE propiedad_horizontal;

-- ****************************** TABLAS ******************************************
/*==============================================================*/
/* TABLAS SIMPLES                                               */
/*==============================================================*/

drop table if exists archivos;
CREATE TABLE archivos (
    id_archivo BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255),
    tipo VARCHAR(100),
    archivo LONGBLOB,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

drop table if exists canal_recepcion;
CREATE TABLE canal_recepcion (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

drop table if exists documentos;
CREATE TABLE documentos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255),
    tipo VARCHAR(100),
    archivo LONGBLOB,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

drop table if exists estado_pqrsf;
CREATE TABLE estado_pqrsf (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

drop table if exists medio_respuesta;
CREATE TABLE medio_respuesta (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

DROP TABLE if EXISTS permisos;
CREATE TABLE permisos (
    id_permiso INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,    
    descripcion TEXT,
    activo boolean DEFAULT FALSE
);

DROP TABLE if EXISTS roles;
CREATE TABLE roles (
    id_rol INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion TEXT,
    activo BOOLEAN DEFAULT FALSE
);

DROP TABLE if EXISTS tipos_documento;
CREATE TABLE tipos_documento (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

DROP TABLE if EXISTS tipo_pqrsf;
CREATE TABLE tipo_pqrsf (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

drop table if exists usuarios;
create table usuarios
(
	id_usuario           INT AUTO_INCREMENT PRIMARY KEY,
   username             varchar(50) not null,
   nombre		         varchar(255) not null,
   tipo_documento       INT not null,
   numero_documento     varchar(50) not null,
   email                varchar(255) not null,
   celular              varchar(50) not null,
   password					VARCHAR(255),
   reintentos           int not NULL DEFAULT 0,
   activo					BOOLEAN DEFAULT FALSE,
   politica_tratamiento BOOLEAN DEFAULT FALSE,
   fecha_creacion       TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	CONSTRAINT uq_documento UNIQUE (numero_documento), -- Llave secundaria/restricción única
	CONSTRAINT uq_username UNIQUE (username), -- Llave secundaria/restricción única
	CONSTRAINT uq_email UNIQUE (email), -- Llave secundaria/restricción única
	FOREIGN KEY (tipo_documento) REFERENCES tipos_documento(id)
);

/*==============================================================*/
/* TABLAS DEPENDIENTES                                          */
/*==============================================================*/


DROP TABLE if exists pqrsf;
CREATE TABLE pqrsf (
    id_pqrsf INT AUTO_INCREMENT PRIMARY KEY,
    
    -- Datos del solicitante
    id_usuario INT,
    id_tipo_pqrsf INT,
   
    -- Datos de la solicitud

    asunto VARCHAR(255),
    descripcion TEXT NOT NULL,
    fecha_evento DATETIME,
    ubicacion_evento VARCHAR(255),

    -- Datos administrativos
    numero_radicado VARCHAR(50) UNIQUE NOT NULL,
    id_canal_recepcion INT NOT NULL,
    id_estado INT NOT NULL,
    usuario_asignado INT,
    fecha_radicacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    fecha_limite_respuesta DATE,
    fecha_respuesta_entregada DATETIME,
    id_medio_respuesta INT,
    respuesta TEXT,

    -- Consentimientos y evidencias
    consentimiento_datos_personales BOOLEAN DEFAULT FALSE,
    evidencia_adjunto TEXT, -- Ruta o nombre del archivo si se almacena fuera
    observaciones_internas TEXT,

    -- Trazabilidad
    creado_por INT,
    actualizado_por INT,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    fecha_actualizacion DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_tipo_pqrsf) REFERENCES tipo_pqrsf(id),
    FOREIGN KEY (id_canal_recepcion) REFERENCES canal_recepcion(id),
    FOREIGN KEY (id_estado) REFERENCES estado_pqrsf(id),
    FOREIGN KEY (id_medio_respuesta) REFERENCES medio_respuesta(id),
    FOREIGN KEY (actualizado_por) REFERENCES usuarios(id_usuario)    
);

DROP TABLE if EXISTS pqrsf_archivos;
CREATE TABLE pqrsf_archivos (
    id_pqrsf INT NOT NULL,
    id_archivo BIGINT NOT NULL,
    PRIMARY KEY (id_pqrsf, id_archivo),
    FOREIGN KEY (id_pqrsf) REFERENCES pqrsf(id_pqrsf),
    FOREIGN KEY (id_archivo) REFERENCES archivos(id_archivo)
);



DROP TABLE if EXISTS roles_permisos;
CREATE TABLE roles_permisos (
    id_rol INT NOT NULL,
    id_permiso INT NOT NULL,
    PRIMARY KEY (id_rol, id_permiso),
    FOREIGN KEY (id_rol) REFERENCES roles(id_rol),
    FOREIGN KEY (id_permiso) REFERENCES permisos(id_permiso)
);

DROP TABLE if EXISTS usuarios_roles;
CREATE TABLE usuarios_roles (
    id_usuario INT NOT NULL,
    id_rol INT NOT NULL,
    PRIMARY KEY (id_usuario, id_rol),
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_rol) REFERENCES roles(id_rol)
);

-- **************************** POBLADO DE DATOS ***************************
/*==============================================================*/
/* ESTADO PQRSF                                                 */
/*==============================================================*/
INSERT INTO estado_pqrsf (id, nombre) VALUES
(1, 'ABIERTO'),
(2, 'EN PROCESO'),
(3, 'CERRADO');
/*==============================================================*/
/* TIPO DE DOCUMENTO                                            */
/*==============================================================*/
INSERT INTO tipos_documento (id, nombre) VALUES
(1, 'CEDULA CIUDADANIA'),
(2, 'CEDULA EXTRANJERIA'),
(3, 'NIT');
/*==============================================================*/
/* CANAL RECEPCION                                              */
/*==============================================================*/
INSERT INTO canal_recepcion (id, nombre) VALUES
(1, 'PAGINA WEB'),
(2, 'CELULAR'),
(3, 'WHATSAPP'),
(4, 'CORREO ELECTRONICO');
/*==============================================================*/
/* MEDIO RESPUESTA                                              */
/*==============================================================*/

INSERT INTO medio_respuesta (id, nombre) VALUES
(1, 'PAGINA WEB'),
(2, 'CELULAR'),
(3, 'MENSAJE DE TEXTO (SMS)'),
(4,'CORREO ELECTRONICO');
/*==============================================================*/
/* TIPO PQRSF                                              */
/*==============================================================*/
INSERT INTO tipo_pqrsf (id, nombre) VALUES
(1, 'PETICION'),
(2, 'QUEJA'),
(3, 'RECLAMO'),
(4, 'SOLICITUD'),
(5, 'FELICITACION');
/*==============================================================*/
/* USUARIOS                                                     */
/*==============================================================*/
INSERT INTO usuarios (id_usuario, username, nombre, tipo_documento, numero_documento, email, celular, password, reintentos, activo, fecha_creacion)
VALUES (1, 'juan123', 'juan fernando burgos', 1, '123456789', 'juan@example.com', '31111111111', 'secreto', 0, TRUE, '2025-05-15');

INSERT INTO usuarios (id_usuario, username, nombre, tipo_documento, numero_documento, email, celular, password, reintentos, activo, fecha_creacion)
VALUES (2, 'maria123', 'maria gonzalez', 1, '123456780', 'mariag@example.com', '31111111112', 'secreto', 0, TRUE, '2025-05-30');
/*==============================================================*/
/* TIPO PQRSF                                                        */
/*==============================================================*/
/*==============================================================*/
/* PQRSF                                                        */
/*==============================================================*/
INSERT INTO pqrsf (
    id_pqrsf,
    id_usuario,
    id_tipo_pqrsf,
    asunto,
    descripcion,
    fecha_evento,
    ubicacion_evento,
    numero_radicado,
    id_canal_recepcion,
    id_estado,
    usuario_asignado,
    fecha_radicacion,
    fecha_limite_respuesta,
    fecha_respuesta_entregada,
    id_medio_respuesta,
    respuesta,
    consentimiento_datos_personales,
    evidencia_adjunto,
    observaciones_internas,
    creado_por,
    actualizado_por,
    fecha_creacion,
    fecha_actualizacion
) VALUES (
    5,
    1,
    2,
    'Solicitud de mantenimiento urgente',
    'Hay una filtración de agua considerable en el techo del área común del primer piso, cerca de los ascensores.',
    '2025-05-30 10:00:00',
    'Primer piso, área común cerca a los ascensores, Torre B',
    'RAD-2025-0530-001',
    1,
    1,
    NULL,
    '2025-05-30 14:30:00',
    '2025-06-09',
    NULL,
    NULL,
    NULL,
    TRUE,
    'SI',
    'Requiere atención prioritaria. Posible afectación a la estructura.',
    NULL,
    NULL,
    '2025-05-30 14:30:00',
    '2025-05-31 16:21:57'
);
INSERT INTO pqrsf (
    id_pqrsf,
    id_usuario,
    id_tipo_pqrsf,
    asunto,
    descripcion,
    fecha_evento,
    ubicacion_evento,
    numero_radicado,
    id_canal_recepcion,
    id_estado,
    usuario_asignado,
    fecha_radicacion,
    fecha_limite_respuesta,
    fecha_respuesta_entregada,
    id_medio_respuesta,
    respuesta,
    consentimiento_datos_personales,
    evidencia_adjunto,
    observaciones_internas,
    creado_por,
    actualizado_por,
    fecha_creacion,
    fecha_actualizacion
) VALUES (
    6,
    2,
    2,
    'Solicitud de paz y salvo',
    'Solicto el favor de obtener un paz y salvo.',
    '2025-05-30 10:00:00',
    'Bogotá',
    'RAD-2025-0601-002',
    1,
    1,
    NULL,
    '2025-06-01 05:44:00',
    '2025-06-09',
    NULL,
    NULL,
    NULL,
    TRUE,
    'SI',
    'Proceso de compa y venta de apartamento.',
    NULL,
    NULL,
    '2025-05-30 14:30:00',
    '2025-05-31 16:21:57'
);