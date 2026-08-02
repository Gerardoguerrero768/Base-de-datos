```sql
CREATE DATABASE escuela;
GO

USE escuela;
GO


CREATE TABLE profesor(
    profesor_id INT NOT NULL IDENTITY(1,1),
    nombre VARCHAR(50) NOT NULL,
    apellido_p VARCHAR(50) NOT NULL,
    apellido_m VARCHAR(50) NOT NULL,
    CONSTRAINT pk_profesor
    PRIMARY KEY (profesor_id)
);
GO


CREATE TABLE curso(
    curso_id INT NOT NULL IDENTITY(1,1),
    nombre VARCHAR(100) NOT NULL,
    creditos INT NOT NULL,
    profesor_id INT NOT NULL,
    CONSTRAINT pk_curso
    PRIMARY KEY (curso_id),
    CONSTRAINT uq_curso_nombre
    UNIQUE (nombre),
    CONSTRAINT ck_curso_creditos
    CHECK (creditos >= 0),
    CONSTRAINT fk_curso_profesor
    FOREIGN KEY (profesor_id)
    REFERENCES profesor(profesor_id)
);
GO


CREATE TABLE especialidad(
    especialidad_id INT NOT NULL IDENTITY(1,1),
    profesor_id INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    CONSTRAINT pk_especialidad
    PRIMARY KEY (especialidad_id),
    CONSTRAINT fk_especialidad_profesor
    FOREIGN KEY (profesor_id)
    REFERENCES profesor(profesor_id)
);
GO
```

## DIAGRAMA FINAL
![comercializadora](../../img/Diagramas-finales/escuela.png)