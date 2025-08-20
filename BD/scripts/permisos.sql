DROP TABLE if EXISTS permisos;
CREATE TABLE permisos (
    id_permiso INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,    
    descripcion TEXT,
    activo boolean DEFAULT FALSE
);