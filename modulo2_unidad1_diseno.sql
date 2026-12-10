CREATE TABLE clientes (
    id_clientes INT PRIMARY KEY,
    nombre_cliente VARCHAR(100),
    perfil_bio VARCHAR(100),
    fecha_registro DATE
);
CREATE TABLE productos (
    id_producto INT,
    descripcion VARCHAR(255),
    precio DECIMAL(10, 2),
    esta_activo VARCHAR(2)
);

-- Se utiliza INT porque es un identificador numérico único.
-- VARCHAR(255) permite almacenar nombres de longitud variable.
-- DATE almacena únicamente la fecha de registro.