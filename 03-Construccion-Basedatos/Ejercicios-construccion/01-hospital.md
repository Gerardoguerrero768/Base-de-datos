```sql
CREATE DATABASE hospital;
GO

USE hospital;
GO



CREATE TABLE paciente(
    paciente_id INT NOT NULL IDENTITY(1,1),
    nombre VARCHAR(50) NOT NULL,
    apellido1 VARCHAR(50) NOT NULL,
    apellido2 VARCHAR(50) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    CONSTRAINT pk_paciente
    PRIMARY KEY (paciente_id)
);
GO


CREATE TABLE expediente(
    expediente_id INT NOT NULL IDENTITY(1,1),
    fecha_apertura DATE NOT NULL,
    tipo_sangre VARCHAR(5) NOT NULL,
    paciente_id INT NOT NULL,
    CONSTRAINT pk_expediente
    PRIMARY KEY (expediente_id),
    CONSTRAINT uq_expediente_paciente
    UNIQUE (paciente_id),
    CONSTRAINT ck_expediente_tipo_sangre
    CHECK (tipo_sangre IN ('A+','A-','B+','B-','AB+','AB-','O+','O-')),
    CONSTRAINT fk_expediente_paciente
    FOREIGN KEY (paciente_id)
    REFERENCES paciente (paciente_id)
);
GO
```

## DIAGRAMA FINAL
![comercializadora](../../img/Diagramas-finales/hospital.png)