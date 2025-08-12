CREATE DATABASE IF NOT EXISTS TamboOroBlanco;
USE TamboOroBlanco;

-- Tabla Vacas
CREATE TABLE Vacas (
  id_vaca INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL,
  fecha_nac DATE,
  raza VARCHAR(50)
);

-- Tabla Personal
CREATE TABLE Personal (
  id_personal INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  rol VARCHAR(50)
);

-- Tabla Clientes
CREATE TABLE Clientes (
  id_cliente INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  contacto VARCHAR(100)
);

-- Tabla Ordeños
CREATE TABLE Ordeños (
  id_ordeño INT AUTO_INCREMENT PRIMARY KEY,
  id_vaca INT NOT NULL,
  fecha DATE NOT NULL,
  turno VARCHAR(10),
  volumen DECIMAL(5,2) NOT NULL,
  FOREIGN KEY (id_vaca) REFERENCES Vacas(id_vaca)
);

-- Tabla Producción
CREATE TABLE Produccion (
  id_prod INT AUTO_INCREMENT PRIMARY KEY,
  id_vaca INT NOT NULL,
  fecha DATE NOT NULL,
  total_volumen DECIMAL(6,2),
  FOREIGN KEY (id_vaca) REFERENCES Vacas(id_vaca)
);

-- Tabla Ventas
CREATE TABLE Ventas (
  id_venta INT AUTO_INCREMENT PRIMARY KEY,
  fecha_venta DATE NOT NULL,
  id_cliente INT NOT NULL,
  cantidad DECIMAL(6,2) NOT NULL,
  precio_unit DECIMAL(8,2) NOT NULL,
  total DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
);
