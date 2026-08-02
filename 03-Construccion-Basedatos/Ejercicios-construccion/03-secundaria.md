```sql
CREATE DATABASE secundaria;
GO


USE secundaria;
GO


CREATE TABLE alumno(
    alumno_id INT NOT NULL IDENTITY(1,1),
    matricula VARCHAR(10) NOT NULL,
    semestre INT NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    apellido_p VARCHAR(50) NOT NULL,
    apellido_m VARCHAR(50) NOT NULL,
    CONSTRAINT pk_alumno
    PRIMARY KEY (alumno_id),
    CONSTRAINT uq_alumno_matricula
    UNIQUE (matricula),
    CONSTRAINT ck_alumno_semestre
    CHECK (semestre >= 1)
);
GO


CREATE TABLE materia(
    clave_id INT NOT NULL IDENTITY(1,1),
    nombre_materia VARCHAR(100) NOT NULL,
    creditos INT NOT NULL,
    CONSTRAINT pk_materia
    PRIMARY KEY (clave_id),
    CONSTRAINT uq_materia_nombre_materia
    UNIQUE (nombre_materia),
    CONSTRAINT ck_materia_creditos
    CHECK (creditos >= 0)
);
GO


CREATE TABLE inscribe(
    alumno_id INT NOT NULL,
    clave_id INT NOT NULL,
    fecha_ins DATE NOT NULL,
    califinal DECIMAL(4,2) NOT NULL,
    CONSTRAINT pk_inscribe
    PRIMARY KEY (alumno_id, clave_id),
    CONSTRAINT ck_inscribe_califinal
    CHECK (califinal >= 0.0 AND califinal <= 10.0),
    CONSTRAINT fk_inscribe_alumno
    FOREIGN KEY (alumno_id)
    REFERENCES alumno(alumno_id),
    CONSTRAINT fk_inscribe_materia
    FOREIGN KEY (clave_id)
    REFERENCES materia(clave_id)
);
GO
```

## DIAGRAMA FINAL
![comercializadora](../../img/Diagramas-finales/secundaria.png)