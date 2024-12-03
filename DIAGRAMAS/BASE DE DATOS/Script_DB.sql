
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
  idProveedor int PRIMARY KEY IDENTITY (1,1),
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
INSERT INTO Producto (idProducto, nombre, descripcion, precio, stockActual, idCategoria) VALUES
--CATEGORIA 1
('E1','Smartphone', 'Teléfono inteligente de última generación', 699.99, 50, 1),
('E2','Televisor 4K', 'Televisor UHD con tecnología HDR', 1299.50, 30, 1),
('E3','Auriculares Bluetooth', 'Auriculares inalámbricos con cancelación de ruido', 150.00, 100, 1),
('E4','Laptop Gaming', 'Laptop de alto rendimiento para juegos', 1599.99, 15, 1),

-- CATEGORIA 2
('H1','Aspiradora', 'Aspiradora sin bolsa de alta potencia', 120.75, 40, 2),
('H2','Lámpara LED', 'Lámpara de escritorio con luz regulable', 25.99, 200, 2),
('H3','Cafetera', 'Cafetera automática con múltiples funciones', 80.50, 60, 2),
('H4','Batidora', 'Batidora multifuncional de alta velocidad', 45.00, 80, 2),

-- CATEGORIA 3
('R1','Camisa de algodón', 'Camisa de manga larga 100% algodón', 20.00, 150, 3),
('R2','Pantalón de mezclilla', 'Pantalón de mezclilla clásico', 35.50, 120, 3),
('R3','Chaqueta impermeable', 'Chaqueta resistente al agua para exteriores', 75.00, 70, 3),
('R4','Bufanda de lana', 'Bufanda de lana suave y cálida', 15.00, 90, 3),

-- CATEGORIA 4
('J1','Lego Classic', 'Set de construcción con piezas de colores', 30.00, 80, 4),
('J2','Muñeca articulada', 'Muñeca con accesorios y articulaciones', 20.99, 100, 4),
('J3','Puzzle 1000 piezas', 'Rompecabezas de 1000 piezas', 12.50, 150, 4),
('J4','Coche a control remoto', 'Coche de juguete con control remoto', 45.99, 60, 4),

-- CATEGORIA 5
('D1','Balón de fútbol', 'Balón de fútbol tamaño oficial', 18.75, 200, 5),
('D2','Raqueta de tenis', 'Raqueta de tenis de fibra de carbono', 85.00, 50, 5),
('D3','Bicicleta de montaña', 'Bicicleta resistente para terrenos difíciles', 350.00, 20, 5),
('D4','Mancuernas ajustables', 'Par de mancuernas con peso regulable', 60.00, 70, 5);

GO

INSERT INTO Usuario (idUsuario, nombre, apellidoPaterno, apellidoMaterno, email, contrasena, rol) VALUES
(1, 'Diego', 'Ocsa', 'Caceres', 'diego.ocsa@empresa.com', 'ContrasenaSegura123', 'Administrador'),
(2, 'Jhesua', 'Yola', 'Sanchez', 'jhesua.yola@empresa.com', 'ContrasenaFuerte456', 'Gerente'),
(3, 'Juan', 'Hilario', 'Ccucho', 'juan.hilario@empresa.com', 'ClaveProtegida789', 'Usuario'),
(4, 'Miguel', 'Tafur', 'Panduro', 'miguel.tafur@empresa.com', 'PasswordSolido321', 'Usuario'),
(5, 'Jesus', 'Velarde', 'Ochoa', 'jesus.velarde@empresa.com', 'ClaveRobusta654', 'Usuario');


