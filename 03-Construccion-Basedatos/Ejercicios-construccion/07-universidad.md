```sql
CREATE DATABASE universidad;
GO

USE universidad;
GO


CREATE TABLE alumno(
    matricula VARCHAR(15) NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    apellido1 VARCHAR(50) NOT NULL,
    apellido2 VARCHAR(50) NOT NULL,
    correo VARCHAR(100) NOT NULL,
    fechanaci DATE NOT NULL,
    CONSTRAINT pk_alumno
    PRIMARY KEY (matricula),
    CONSTRAINT uq_alumno_correo
    UNIQUE (correo)
);
GO


CREATE TABLE departamento(
    numerodepto INT NOT NULL IDENTITY(1,1),
    nombredepto VARCHAR(100) NOT NULL,
    edificio VARCHAR(50) NOT NULL,
    CONSTRAINT pk_departamento
    PRIMARY KEY (numerodepto)
);
GO


CREATE TABLE profesor(
    numeroprof INT NOT NULL IDENTITY(1,1),
    nombre VARCHAR(50) NOT NULL,
    apellido1 VARCHAR(50) NOT NULL,
    apellido2 VARCHAR(50) NOT NULL,
    numerodepto INT NOT NULL,
    CONSTRAINT pk_profesor
    PRIMARY KEY (numeroprof),
    CONSTRAINT fk_profesor_departamento
    FOREIGN KEY (numerodepto)
    REFERENCES departamento(numerodepto)
);
GO


CREATE TABLE materia(
    clavemate INT NOT NULL IDENTITY(1,1),
    nombremateria VARCHAR(100) NOT NULL,
    creditos INT NOT NULL,
    numeroprofe INT NOT NULL,
    CONSTRAINT pk_materia
    PRIMARY KEY (clavemate),
    CONSTRAINT ck_materia_creditos
    CHECK (creditos >= 0),
    CONSTRAINT fk_materia_profesor
    FOREIGN KEY (numeroprofe)
    REFERENCES profesor(numeroprof)
);
GO


CREATE TABLE telefono(
    telefonoid INT NOT NULL IDENTITY(1,1),
    matricula VARCHAR(15) NOT NULL,
    numtotal VARCHAR(15) NOT NULL,
    CONSTRAINT pk_telefono
    PRIMARY KEY (telefonoid),
    CONSTRAINT fk_telefono_alumno
    FOREIGN KEY (matricula)
    REFERENCES alumno(matricula)
);
GO


CREATE TABLE credencial(
    numerocredencial INT NOT NULL IDENTITY(1,1),
    fechainscripcion DATE NOT NULL,
    vigencia DATE NOT NULL,
    matricula VARCHAR(15) NOT NULL,
    CONSTRAINT pk_credencial
    PRIMARY KEY (numerocredencial),
    CONSTRAINT uq_credencial_matricula
    UNIQUE (matricula),
    CONSTRAINT fk_credencial_alumno
    FOREIGN KEY (matricula)
    REFERENCES alumno(matricula)
);
GO


CREATE TABLE curso(
    clavemate INT NOT NULL,
    matricula VARCHAR(15) NOT NULL,
    fechainscripcion DATE NOT NULL,
    califinal DECIMAL(4,2) NOT NULL,
    CONSTRAINT pk_curso
    PRIMARY KEY (clavemate, matricula),
    CONSTRAINT ck_curso_califinal
    CHECK (califinal >= 0 AND califinal <= 10),
    CONSTRAINT fk_curso_materia
    FOREIGN KEY (clavemate)
    REFERENCES materia(clavemate),
    CONSTRAINT fk_curso_alumno
    FOREIGN KEY (matricula)
    REFERENCES alumno(matricula)
);
GO


CREATE TABLE proyecto(
    numeroproj INT NOT NULL IDENTITY(1,1),
    nombre VARCHAR(100) NOT NULL,
    presupuesto DECIMAL(12,2) NOT NULL,
    CONSTRAINT pk_proyecto
    PRIMARY KEY (numeroproj),
    CONSTRAINT ck_proyecto_presupuesto
    CHECK (presupuesto >= 0)
);
GO


CREATE TABLE participar(
    numeroproj INT NOT NULL,
    numeroprof INT NOT NULL,
    rol VARCHAR(50) NOT NULL,
    fechainicio DATE NOT NULL,
    CONSTRAINT pk_participar
    PRIMARY KEY (numeroproj, numeroprof),
    CONSTRAINT fk_participar_proyecto
    FOREIGN KEY (numeroproj)
    REFERENCES proyecto(numeroproj),
    CONSTRAINT fk_participar_profesor
    FOREIGN KEY (numeroprof)
    REFERENCES profesor(numeroprof)
);
GO

CREATE TABLE dependiente(
    numeroprofe INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    fechanaci DATE NOT NULL,
    parentesco VARCHAR(30) NOT NULL,
    CONSTRAINT pk_dependiente
    PRIMARY KEY (numeroprofe, nombre),
    CONSTRAINT fk_dependiente_profesor
    FOREIGN KEY (numeroprofe)
    REFERENCES profesor(numeroprof)
);
GO
```

## DIAGRAMA FINAL
![comercializadora](../../img/Diagramas-finales/universidad.png)