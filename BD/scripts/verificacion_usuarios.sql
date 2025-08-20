DROP TABLE IF EXISTS verificacion_usuarios;
CREATE TABLE IF NOT EXISTS verificacion_usuarios (
    email VARCHAR(255) NOT NULL UNIQUE,
    codigo VARCHAR(100) NOT NULL,
    fecha_expiracion TIMESTAMP NULL DEFAULT NULL,
    fecha_validado TIMESTAMP NULL DEFAULT NULL,
    PRIMARY KEY (email)
);