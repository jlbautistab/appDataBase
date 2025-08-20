DROP TABLE if EXISTS pqrsf_archivos;
CREATE TABLE pqrsf_archivos (
    id_pqrsf INT NOT NULL,
    id_archivos BIGINT NOT NULL,
    PRIMARY KEY (id_pqrsf, id_archivos),
    FOREIGN KEY (id_pqrsf) REFERENCES pqrsf(id_pqrsf),
    FOREIGN KEY (id_archivos) REFERENCES archivos(id_archivos)
);
