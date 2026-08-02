```sql
CREATE DATABASE empresa2;
GO

USE empresa2;
GO

CREATE TABLE departamento(
    numero_departamento INT NOT NULL IDENTITY(1,1),
    nombre_departamento VARCHAR(100) NOT NULL,
    gerente INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    CONSTRAINT pk_departamento
    PRIMARY KEY (numero_departamento),
    CONSTRAINT uq_departamento_nombre
    UNIQUE (nombre_departamento)
);
GO

CREATE TABLE empleado(
    id_empleado INT NOT NULL IDENTITY(1,1),
    nss VARCHAR(20) NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    direccion VARCHAR(100) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    sexo CHAR(1) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    numero_departamento INT NOT NULL,
    jefe INT,
    CONSTRAINT pk_empleado
    PRIMARY KEY (id_empleado),
    CONSTRAINT uq_empleado_nss
    UNIQUE (nss),
    CONSTRAINT ck_empleado_salario
    CHECK (salario >= 0),
    CONSTRAINT fk_empleado_departamento
    FOREIGN KEY (numero_departamento)
    REFERENCES departamento(numero_departamento),
    CONSTRAINT fk_empleado_jefe
    FOREIGN KEY (jefe)
    REFERENCES empleado(id_empleado)
);
GO

ALTER TABLE departamento
ADD CONSTRAINT fk_departamento_gerente
FOREIGN KEY (gerente)
REFERENCES empleado(id_empleado);
GO

CREATE TABLE ubicacion(
    numero_ubicacion INT NOT NULL IDENTITY(1,1),
    nombre_ubicacion VARCHAR(100) NOT NULL,
    numero_departamento INT NOT NULL,
    CONSTRAINT pk_ubicacion
    PRIMARY KEY (numero_ubicacion),
    CONSTRAINT fk_ubicacion_departamento
    FOREIGN KEY (numero_departamento)
    REFERENCES departamento(numero_departamento)
);
GO

CREATE TABLE proyecto(
    numero_proyecto INT NOT NULL IDENTITY(1,1),
    nombre_proyecto VARCHAR(100) NOT NULL,
    ubicacion VARCHAR(100) NOT NULL,
    numero_departamento INT NOT NULL,
    CONSTRAINT pk_proyecto
    PRIMARY KEY (numero_proyecto),
    CONSTRAINT uq_proyecto_nombre
    UNIQUE (nombre_proyecto),
    CONSTRAINT fk_proyecto_departamento
    FOREIGN KEY (numero_departamento)
    REFERENCES departamento(numero_departamento)
);
GO

CREATE TABLE trabaja_en(
    id_empleado INT NOT NULL,
    numero_proyecto INT NOT NULL,
    horas DECIMAL(5,2) NOT NULL,
    CONSTRAINT pk_trabaja_en
    PRIMARY KEY (id_empleado, numero_proyecto),
    CONSTRAINT ck_trabaja_en_horas
    CHECK (horas >= 0),
    CONSTRAINT fk_trabaja_en_empleado
    FOREIGN KEY (id_empleado)
    REFERENCES empleado(id_empleado),
    CONSTRAINT fk_trabaja_en_proyecto
    FOREIGN KEY (numero_proyecto)
    REFERENCES proyecto(numero_proyecto)
);
GO

CREATE TABLE dependiente(
    id_dependiente INT NOT NULL IDENTITY(1,1),
    id_empleado INT NOT NULL,
    sexo CHAR(1) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    parentesco VARCHAR(30) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    CONSTRAINT pk_dependiente
    PRIMARY KEY (id_dependiente),
    CONSTRAINT fk_dependiente_empleado
    FOREIGN KEY (id_empleado)
    REFERENCES empleado(id_empleado)
);
GO
```

## DIAGRAMA FINAL
![comercializadora](../../img/Diagramas-finales/empresa2.png)