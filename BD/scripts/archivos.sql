drop table if exists archivos;

CREATE TABLE archivos (
    id_archivos BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255),
    tipo VARCHAR(100),
    archivo LONGBLOB,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);