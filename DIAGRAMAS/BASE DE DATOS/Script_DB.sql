
CREATE DATABASE proyecto;
GO
USE proyecto;
GO
SET DATEFORMAT DMY;
GO
CREATE TABLE Categoria (
  idCategoria INT PRIMARY KEY IDENTITY (1,1),
  nombreCategoria VARCHAR(100) NOT NULL,
  descripcion VARCHAR(255)
);

GO
CREATE TABLE Proveedor(
  idProveedor int PRIMARY KEY,
  nombreProvee VARCHAR(100) NOT NULL,
  contactoProvee int NOT NULL,
  emailProvee VARCHAR(100) NOT NULL,
  direccionProvee VARChAR(100) NOT NULL,
);
GO
CREATE TABLE Producto (
  idProducto VARCHAR(20) PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  descripcion VARCHAR(255) NOT NULL,
  precio DECIMAL(10,2) NOT NULL,
  stockActual INT NOT NULL,
  idCategoria INT NOT NULL,
  idProveedor INT NOT NULL,
  FOREIGN KEY (idProveedor) REFERENCES Proveedor(idProveedor),
  FOREIGN KEY (idCategoria) REFERENCES Categoria(idCategoria)
);
GO
GO
CREATE TABLE Alerta (
  idAlerta INT PRIMARY KEY IDENTITY (1,1),
  tipoAlerta VARCHAR(50) NOT NULL,
  fechaAlerta DATETIME NOT NULL,
  estado VARCHAR(25) NOT NULL
);
GO
CREATE TABLE Usuario (
  idUsuario INT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  apellidoPaterno VARCHAR(100) NOT NULL,
  apellidoMaterno VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  contrasena VARCHAR(255) NOT NULL,
  rol VARCHAR(25) NOT NULL
);

GO
CREATE TABLE MovimientoInventario (
  idMovimiento INT PRIMARY KEY IDENTITY (1,1),
  tipoMovimiento VARCHAR(25) NOT NULL,
  cantidad INT NOT NULL,
  fechaMovimiento DATETIME NOT NULL,
  idProducto VARCHAR(20) NOT NULL,
  idUsuario INT NOT NULL,
  idAlerta INT,
  FOREIGN KEY (idProducto) REFERENCES Producto(idProducto),
  FOREIGN KEY (idUsuario) REFERENCES Usuario(idUsuario),
  FOREIGN KEY (idAlerta) REFERENCES Alerta(idAlerta)
);
GO
INSERT INTO Categoria (nombreCategoria, descripcion) VALUES
('Electrónica', 'Dispositivos electrónicos y gadgets'),
('Hogar', 'Artículos para el hogar y utensilios'),
('Ropa', 'Prendas de vestir y accesorios'),
('Juguetes', 'Juguetes y juegos para niños de todas las edades'),
('Deportes', 'Equipamiento y accesorios deportivos');
GO
INSERT INTO Proveedor (idProveedor, nombreProvee, contactoProvee, emailProvee, direccionProvee) VALUES
(1,'Proveedor 1', 987654321, 'proveedor1@mail.com', 'Av. Principal 123'),
(2,'Proveedor 2', 912345678, 'proveedor2@mail.com', 'Calle Secundaria 456'),
(3,'Proveedor 3', 956789123, 'proveedor3@mail.com', 'Av. Industrial 789'),
(4,'Proveedor 4', 943210987, 'proveedor4@mail.com', 'Jr. Comercio 321');
GO

INSERT INTO Producto (idProducto, nombre, descripcion, precio, stockActual, idCategoria, idProveedor) VALUES
-- Electrónica
('E1', 'Smartphone', 'Teléfono inteligente de última generación', 699.99, 50, 1, 1),
('E2', 'Televisor 4K', 'Televisor UHD con tecnología HDR', 1299.50, 30, 1, 2),
('E3', 'Auriculares Bluetooth', 'Auriculares inalámbricos con cancelación de ruido', 150.00, 100, 1, 3),
('E4', 'Laptop Gaming', 'Laptop de alto rendimiento para juegos', 1599.99, 15, 1, 4),

-- Hogar
('H1', 'Aspiradora', 'Aspiradora sin bolsa de alta potencia', 120.75, 40, 2, 1),
('H2', 'Lámpara LED', 'Lámpara de escritorio con luz regulable', 25.99, 200, 2, 2),
('H3', 'Cafetera', 'Cafetera automática con múltiples funciones', 80.50, 60, 2, 3),
('H4', 'Batidora', 'Batidora multifuncional de alta velocidad', 45.00, 80, 2, 4),

-- Ropa
('R1', 'Camisa de algodón', 'Camisa de manga larga 100% algodón', 20.00, 150, 3, 1),
('R2', 'Pantalón de mezclilla', 'Pantalón de mezclilla clásico', 35.50, 120, 3, 2),
('R3', 'Chaqueta impermeable', 'Chaqueta resistente al agua para exteriores', 75.00, 70, 3, 3),
('R4', 'Bufanda de lana', 'Bufanda de lana suave y cálida', 15.00, 90, 3, 4),

-- Deportes
('D1', 'Balón de fútbol', 'Balón de fútbol tamaño oficial', 18.75, 200, 5, 1),
('D2', 'Raqueta de tenis', 'Raqueta de tenis de fibra de carbono', 85.00, 50, 5, 2),
('D3', 'Bicicleta de montaña', 'Bicicleta resistente para terrenos difíciles', 350.00, 20, 5, 3),
('D4', 'Mancuernas ajustables', 'Par de mancuernas con peso regulable', 60.00, 70, 5, 4);
GO
  
INSERT INTO Usuario (idUsuario, nombre, apellidoPaterno, apellidoMaterno, email, contrasena, rol) VALUES
(1, 'Diego', 'Ocsa', 'Caceres', 'diego.ocsa@empresa.com', 'ContrasenaSegura123', 'Administrador'),
(2, 'Jhesua', 'Yola', 'Sanchez', 'jhesua.yola@empresa.com', 'ContrasenaFuerte456', 'Gerente'),
(3, 'Juan', 'Hilario', 'Ccucho', 'juan.hilario@empresa.com', 'ClaveProtegida789', 'Usuario'),
(4, 'Miguel', 'Tafur', 'Panduro', 'miguel.tafur@empresa.com', 'PasswordSolido321', 'Usuario'),
(5, 'Jesus', 'Velarde', 'Ochoa', 'jesus.velarde@empresa.com', 'ClaveRobusta654', 'Usuario');

--2 Triggers TABLA (MOVIMIENTO INVENTARIO)
/*PARA INSERT
CREATE OR ALTER TRIGGER tr_InsertProducto
ON Producto
AFTER INSERT
AS
BEGIN
    DECLARE @idProducto VARCHAR(20), @cantidad INT, @idAlerta INT;

    SELECT @idProducto = idProducto, @cantidad = stockActual
    FROM inserted;

    INSERT INTO Alerta (tipoAlerta, fechaAlerta, estado)
    VALUES ('INSERT', GETDATE(), 'INSERTADO');

    SET @idAlerta = SCOPE_IDENTITY();

    INSERT INTO MovimientoInventario (tipoMovimiento, cantidad, fechaMovimiento, idProducto, idUsuario, idAlerta)
    VALUES 
    (
        'INSERT',  -- Tipo de movimiento
        @cantidad,                    -- Cantidad actualizada
        GETDATE(),                   -- Fecha y hora actual
        @idProducto,                  -- Producto relacionado
        1,                            -- idUsuario por defecto (1)
        @idAlerta                     -- idAlerta generado
    );
END;

*/



  /* Trigger posible (funcional) UPDATE
CREATE OR ALTER TRIGGER tr_UpdateProducto
ON Producto
AFTER UPDATE
AS
BEGIN
    DECLARE @idProducto VARCHAR(20), @cantidad INT, @idAlerta INT;

    SELECT @idProducto = idProducto, @cantidad = stockActual
    FROM inserted;

    INSERT INTO Alerta (tipoAlerta, fechaAlerta, estado)
    VALUES ('UPDATE', GETDATE(), 'ACTUALIZADO');

    SET @idAlerta = SCOPE_IDENTITY();

    INSERT INTO MovimientoInventario (tipoMovimiento, cantidad, fechaMovimiento, idProducto, idUsuario, idAlerta)
    VALUES 
    (
        'UPDATE',  -- Tipo de movimiento
        @cantidad,                    -- Cantidad actualizada
        GETDATE(),                   -- Fecha y hora actual
        @idProducto,                  -- Producto relacionado
        1,                            -- idUsuario por defecto (1)
        @idAlerta                     -- idAlerta generado
    );
END;

*/

--PROCEDIMIENTO (INICIO DE SESION)
CREATE PROCEDURE RegistrarAlerta
    @tipoAlerta NVARCHAR(50),
    @fechaAlerta DATETIME,
    @estado NVARCHAR(25),
    @idAlerta INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO Alerta (tipoAlerta, fechaAlerta, estado)
    VALUES (@tipoAlerta, @fechaAlerta, @estado);

    SET @idAlerta = SCOPE_IDENTITY();
END;----
--FUNCION (EN REPORTES)
CREATE FUNCTION BajoStock()
RETURNS TABLE
AS
RETURN 
(
    SELECT P.idProducto, P.nombre
    FROM Producto P
    WHERE P.stockActual < 10
);

/*
Create or alter trigger Registros on Producto

after insert, update 
as 
	
begin 
	
	Declare @Operacion varchar(10);
	Declare @Estado varchar(15)
	IF EXISTS (SELECT * FROM INSERTED) and EXISTS (SELECT * FROM DELETED)
    BEGIN
        SET @Operacion = 'UPDATE';
    END
    ELSE IF EXISTS (SELECT * FROM INSERTED)
    BEGIN
        SET @Operacion = 'INSERT';
    END;

	if @Operacion = 'UPDATE' 
		set @Estado='ACTUALIZADO'
	IF @Operacion = 'INSERT'
		set @Estado='INSERTADO';

    
    INSERT INTO Alerta  VALUES (@Operacion, GETDATE(),@Estado);
	END;
*/

