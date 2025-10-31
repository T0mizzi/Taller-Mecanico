-- ===============================================
-- BASE DE DATOS: TallerMecanico
-- ===============================================

CREATE DATABASE TallerMecanico;
GO

USE TallerMecanico;
GO

-- ===============================================
-- TABLA CLIENTE
-- ===============================================
CREATE TABLE Cliente (
    IDCliente INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL,
    Apellido VARCHAR(50) NOT NULL,
    Telefono VARCHAR(20),
    Email VARCHAR(100),
    Direccion VARCHAR(100)
);
GO

-- ===============================================
-- TABLA VEHICULO
-- ===============================================
CREATE TABLE Vehiculo (
    IDVehiculo INT IDENTITY(1,1) PRIMARY KEY,
    IDCliente INT NOT NULL,
    Marca VARCHAR(50) NOT NULL,
    Modelo VARCHAR(50) NOT NULL,
    Patente VARCHAR(15) UNIQUE NOT NULL,
    A  INT,
    Combustible VARCHAR(20),
    FOREIGN KEY (IDCliente) REFERENCES Cliente(IDCliente)
);
GO

-- ===============================================
-- TABLA MECANICO
-- ===============================================
CREATE TABLE Mecanico (
    IDMecanico INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL,
    Especialidad VARCHAR(50),
    Telefono VARCHAR(20),
    Email VARCHAR(100)
);
GO

-- ===============================================
-- TABLA SERVICIO
-- ===============================================
CREATE TABLE Servicio (
    IDServicio INT IDENTITY(1,1) PRIMARY KEY,
    Descripcion VARCHAR(100) NOT NULL,
    Costo DECIMAL(10,2) NOT NULL,
    DuracionEstimada INT -- en minutos
);
GO

-- ===============================================
-- TABLA REPUESTO
-- ===============================================
CREATE TABLE Repuesto (
    IDRepuesto INT IDENTITY(1,1) PRIMARY KEY,
    Descripcion VARCHAR(100) NOT NULL,
    Precio DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL
);
GO

-- ===============================================
-- TABLA ORDEN DE TRABAJO
-- ===============================================
CREATE TABLE OrdenTrabajo (
    IDOrden INT IDENTITY(1,1) PRIMARY KEY,
    IDVehiculo INT NOT NULL,
    IDMecanico INT NOT NULL,
    FechaIngreso DATE NOT NULL,
    FechaEgreso DATE,
    Estado VARCHAR(20) CHECK (Estado IN ('Pendiente', 'En Proceso', 'Finalizada')),
    Total DECIMAL(10,2),
    FOREIGN KEY (IDVehiculo) REFERENCES Vehiculo(IDVehiculo),
    FOREIGN KEY (IDMecanico) REFERENCES Mecanico(IDMecanico)
);
GO

-- ===============================================
-- TABLA DETALLE ORDEN
-- ===============================================
CREATE TABLE DetalleOrden (
    IDDetalle INT IDENTITY(1,1) PRIMARY KEY,
    IDOrden INT NOT NULL,
    IDServicio INT NOT NULL,
    IDRepuesto INT NULL,
    Cantidad INT DEFAULT 1,
    Subtotal DECIMAL(10,2),
    FOREIGN KEY (IDOrden) REFERENCES OrdenTrabajo(IDOrden),
    FOREIGN KEY (IDServicio) REFERENCES Servicio(IDServicio),
    FOREIGN KEY (IDRepuesto) REFERENCES Repuesto(IDRepuesto)
);
GO
