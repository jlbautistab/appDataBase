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