```sql
CREATE DATABASE tienda;
GO


USE tienda;
GO


CREATE TABLE cliente(
    numcliente INT NOT NULL IDENTITY(1,1),
    rfc VARCHAR(13) NOT NULL,
    empresa VARCHAR(100) NOT NULL,
    CONSTRAINT pk_cliente
    PRIMARY KEY (numcliente),
    CONSTRAINT uq_cliente_rfc
    UNIQUE (rfc)
);
GO


CREATE TABLE pedido(
    numpedido INT NOT NULL IDENTITY(1,1),
    fechapedido DATE NOT NULL,
    numcliente INT NOT NULL,
    CONSTRAINT pk_pedido
    PRIMARY KEY (numpedido),
    CONSTRAINT fk_pedido_cliente
    FOREIGN KEY (numcliente)
    REFERENCES cliente(numcliente)
);
GO


CREATE TABLE producto(
    numproducto INT NOT NULL IDENTITY(1,1),
    nombreproducto VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_producto
    PRIMARY KEY (numproducto),
    CONSTRAINT uq_producto_nombreproducto
    UNIQUE (nombreproducto),
    CONSTRAINT ck_producto_precio
    CHECK (precio >= 0)
);
GO


CREATE TABLE detalle_venta(
    numpedido INT NOT NULL,
    numproducto INT NOT NULL,
    precioventa DECIMAL(10,2) NOT NULL,
    cantidadpro INT NOT NULL,
    CONSTRAINT pk_detalle_venta
    PRIMARY KEY (numpedido, numproducto),
    CONSTRAINT ck_detalle_venta_precioventa
    CHECK (precioventa >= 0),
    CONSTRAINT ck_detalle_venta_cantidadpro
    CHECK (cantidadpro >= 1),
    CONSTRAINT fk_detalle_venta_pedido
    FOREIGN KEY (numpedido)
    REFERENCES pedido(numpedido),
    CONSTRAINT fk_detalle_venta_producto
    FOREIGN KEY (numproducto)
    REFERENCES producto(numproducto)
);
GO
```

## DIAGRAMA FINAL
![comercializadora](../../img/Diagramas-finales/tienda.png)