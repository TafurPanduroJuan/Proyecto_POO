USE MASTER;
GO
IF DB_ID('DB_ProyectoPOO') IS NOT NULL
	DROP DATABASE DB_ProyectoPOO;
GO
CREATE DATABASE DB_ProyectoPOO;

GO
USE DB_ProyectoPOO;
GO
SET DATEFORMAT DMY;
GO
CREATE TABLE Categoria (
  idCategoria INT PRIMARY KEY AUTO_INCREMENT,
  nombreCategoria VARCHAR(100) NOT NULL,
  descripcion VARCHAR(255)
);

GO

CREATE TABLE Producto (
  idProducto INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(100) NOT NULL,
  descripcion VARCHAR(255) NOT NULL,
  precio DECIMAL(10,2) NOT NULL,
  stockActual INT NOT NULL,
  stockMinimo INT NOT NULL,
  idCategoria INT NOT NULL,
  FOREIGN KEY (idCategoria) REFERENCES Categoria(idCategoria)
);
GO
CREATE TABLE Alerta (
  idAlerta INT PRIMARY KEY,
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
  idMovimiento INT PRIMARY KEY,
  tipoMovimiento VARCHAR(25) NOT NULL,
  cantidad INT NOT NULL,
  fechaMovimiento DATETIME NOT NULL,
  idProducto INT NOT NULL,
  idUsuario INT NOT NULL,
  idAlerta INT,
  FOREIGN KEY (idProducto) REFERENCES Producto(idProducto),
  FOREIGN KEY (idUsuario) REFERENCES Usuario(idUsuario),
  FOREIGN KEY (idAlerta) REFERENCES Alerta(idAlerta)
);
GO
SELECT * FROM MovimientoInventario
SELECT * FROM Usuario
SELECT * FROM Alerta
SELECT * FROM Producto
SELECT * FROM Categoria

