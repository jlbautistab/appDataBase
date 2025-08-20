/* 
DESCRIPCION: 	ARCHIVO DE CONFIGURACIÓN PARA LA BASE DE DATOS PROPIEDAD_HORIZONTAL
FECHA:		 	MAYO 22 DE 2025
AUTOR:			JOSÉ LUIS BAUTISTA BELTRÁN
*/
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

DROP TABLE if EXISTS tipo_identificacion;
CREATE TABLE tipo_identificacion (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);


drop table if exists usuarios;
create table usuarios
(
   id_usuario           INT AUTO_INCREMENT PRIMARY KEY,
   username             varchar(50) not null,
   nombre		         varchar(255) not null,
   tipo_documento       varchar(3) not null,
   numero_documento     varchar(50) not null,
   email                varchar(255) not null,
   celular              varchar(50) not null,
   password					VARCHAR(255),
   reintentos           int not NULL DEFAULT 0,
   activo					BOOLEAN DEFAULT FALSE,
   fecha_creacion       TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	CONSTRAINT uq_documento UNIQUE (numero_documento), -- Llave secundaria/restricción única
	CONSTRAINT uq_username UNIQUE (username) -- Llave secundaria/restricción única
	CONSTRAINT uq_email UNIQUE (email) -- Llave secundaria/restricción única
);

/*==============================================================*/
/* TABLAS DEPENDIENTES                                          */
/*==============================================================*/


DROP TABLE if exists pqrsf;
CREATE TABLE pqrsf (
    id_pqrsf INT AUTO_INCREMENT PRIMARY KEY,
    
    -- Datos del solicitante
    id_usuario INT,
    id_tipo_identificacion INT,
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
    usuario_asignado VARCHAR(50),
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
    creado_por VARCHAR(50),
    actualizado_por INT,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    fecha_actualizacion DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_tipo_identificacion) REFERENCES tipo_identificacion(id),
    FOREIGN KEY (id_tipo_pqrsf) REFERENCES tipo_pqrsf(id),
    FOREIGN KEY (id_canal_recepcion) REFERENCES canal_recepcion(id),
    FOREIGN KEY (id_estado) REFERENCES estado_pqrsf(id),
    FOREIGN KEY (id_medio_respuesta) REFERENCES medio_respuesta(id),
    FOREIGN KEY (actualizado_por) REFERENCES usuarios(id_usuario)    
);

DROP TABLE if EXISTS pqrsf_archivos;
CREATE TABLE pqrsf_archivos (
    id_pqrsf INT NOT NULL,
    id_archivos BIGINT NOT NULL,
    PRIMARY KEY (id_pqrsf, id_archivos),
    FOREIGN KEY (id_pqrsf) REFERENCES pqrsf(id_pqrsf),
    FOREIGN KEY (id_archivos) REFERENCES archivos(id_archivos)
);



DROP TABLE if EXISTS roles_permisos;
CREATE TABLE roles_permisos (
    id_rol INT NOT NULL,
    id_permiso INT NOT NULL,
    PRIMARY KEY (id_rol, id_permiso),
    FOREIGN KEY (id_rol) REFERENCES roles(id_rol),
    FOREIGN KEY (id_permiso) REFERENCES permisos(id_permiso)
);



