USE propiedad_horizontal;
drop table if exists usuarios;

/*==============================================================*/
/* Table: usuarios                                              */
/*==============================================================*/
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
);

