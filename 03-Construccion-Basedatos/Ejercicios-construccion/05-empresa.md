```sql
CREATE DATABASE empresa;
GO

USE empresa;
GO

CREATE TABLE departamento(
    nombre VARCHAR(100) NOT NULL,
    numero INT NOT NULL,
    gerente CHAR(11) NOT NULL,
    fecha DATE NOT NULL,
    CONSTRAINT pk_departamento
    PRIMARY KEY (nombre, numero)
);
GO

CREATE TABLE empleado(
    nss CHAR(11) NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    direccion VARCHAR(100) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    sexo CHAR(1) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    nombre_departamento VARCHAR(100) NOT NULL,
    numero_departamento INT NOT NULL,
    jefe CHAR(11),
    CONSTRAINT pk_empleado
    PRIMARY KEY (nss),
    CONSTRAINT ck_empleado_salario
    CHECK (salario >= 0),
    CONSTRAINT fk_empleado_departamento
    FOREIGN KEY (nombre_departamento, numero_departamento)
    REFERENCES departamento(nombre, numero),
    CONSTRAINT fk_empleado_jefe
    FOREIGN KEY (jefe)
    REFERENCES empleado(nss)
);
GO

ALTER TABLE departamento
ADD CONSTRAINT fk_departamento_gerente
FOREIGN KEY (gerente)
REFERENCES empleado(nss);
GO

CREATE TABLE ubicacion(
    numero_ubicacion INT NOT NULL,
    nombre_ubicacion VARCHAR(100) NOT NULL,
    nombre_departamento VARCHAR(100) NOT NULL,
    numero_departamento INT NOT NULL,
    CONSTRAINT pk_ubicacion
    PRIMARY KEY (numero_ubicacion, nombre_ubicacion, nombre_departamento),
    CONSTRAINT fk_ubicacion_departamento
    FOREIGN KEY (nombre_departamento, numero_departamento)
    REFERENCES departamento(nombre, numero)
);
GO

CREATE TABLE proyecto(
    nombre VARCHAR(100) NOT NULL,
    numero INT NOT NULL,
    ubicacion VARCHAR(100) NOT NULL,
    nombre_departamento VARCHAR(100) NOT NULL,
    numero_departamento INT NOT NULL,
    CONSTRAINT pk_proyecto
    PRIMARY KEY (nombre, numero),
    CONSTRAINT fk_proyecto_departamento
    FOREIGN KEY (nombre_departamento, numero_departamento)
    REFERENCES departamento(nombre,numero)
);
GO

CREATE TABLE trabaja_en(
    nss CHAR(11) NOT NULL,
    nombre_proyecto VARCHAR(100) NOT NULL,
    numero_proyecto INT NOT NULL,
    horas DECIMAL(5,2) NOT NULL,
    CONSTRAINT pk_trabaja_en
    PRIMARY KEY (nss, nombre_proyecto, numero_proyecto),
    CONSTRAINT ck_trabaja_en_horas
    CHECK (horas >= 0),
    CONSTRAINT fk_trabaja_en_empleado
    FOREIGN KEY (nss)
    REFERENCES empleado(nss),
    CONSTRAINT fk_trabaja_en_proyecto
    FOREIGN KEY (nombre_proyecto, numero_proyecto)
    REFERENCES proyecto(nombre, numero)
);
GO

CREATE TABLE dependiente(
    nombre VARCHAR(100) NOT NULL,
    nss CHAR(11) NOT NULL,
    sexo CHAR(1) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    parentesco VARCHAR(30) NOT NULL,
    CONSTRAINT pk_dependiente
    PRIMARY KEY (nombre, nss),
    CONSTRAINT fk_dependiente_empleado
    FOREIGN KEY (nss)
    REFERENCES empleado(nss)
);
GO
```

## DIAGRAMA FINAL
![comercializadora](../../img/Diagramas-finales/empresa.png)