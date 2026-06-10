USE master;
GO
IF EXISTS (SELECT name FROM sys.databases WHERE name = 'EmpresaSQL')
BEGIN
    ALTER DATABASE EmpresaSQL SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE EmpresaSQL;
END
GO
CREATE DATABASE EmpresaSQL;
GO
USE EmpresaSQL;
GO

-- PARTE I: CREACIÓN DE BASE DE DATOS Y TABLAS

CREATE TABLE TDepartamento(
    nDepartamentoID INT IDENTITY(1,1),
    cNombreDepartamento VARCHAR(100) NOT NULL,
    CONSTRAINT PK_TDepartamento PRIMARY KEY(nDepartamentoID),
    CONSTRAINT UQ_TDepartamento UNIQUE(cNombreDepartamento)
);
GO

CREATE TABLE TCargo(
    nCargoID INT IDENTITY(1,1),
    cNombreCargo VARCHAR(100) NOT NULL,
    CONSTRAINT PK_TCargo PRIMARY KEY(nCargoID),
    CONSTRAINT UQ_TCargo UNIQUE(cNombreCargo)
);
GO

CREATE TABLE TEmpleado(
    nEmpleadoID INT IDENTITY(1,1),
    cNIF VARCHAR(20),
    cNombre VARCHAR(50),
    cApellido VARCHAR(50),
    nDepartamentoID INT,
    nCargoID INT,
    dFechaContratacion DATE CONSTRAINT DF_FechaContratacion DEFAULT GETDATE(),
    nSalario DECIMAL(10,2),
    CONSTRAINT PK_TEmpleado PRIMARY KEY(nEmpleadoID),
    CONSTRAINT UQ_TEmpleado_NIF UNIQUE(cNIF),
    CONSTRAINT CK_TEmpleado_Salario CHECK(nSalario > 300),
    CONSTRAINT FK_TEmpleado_Departamento FOREIGN KEY(nDepartamentoID) REFERENCES TDepartamento(nDepartamentoID),
    CONSTRAINT FK_TEmpleado_Cargo FOREIGN KEY(nCargoID) REFERENCES TCargo(nCargoID)
);
GO

CREATE TABLE TProyecto(
    nProyectoID INT IDENTITY(1,1),
    cNombreProyecto VARCHAR(100) NOT NULL,
    dFechaInicio DATE NOT NULL,
    dFechaFinalizacion DATE,
    CONSTRAINT PK_TProyecto PRIMARY KEY(nProyectoID)
);
GO

CREATE TABLE TEmpleadoProyecto(
    nEmpleadoID INT NOT NULL,
    nProyectoID INT NOT NULL,
    CONSTRAINT PK_TEmpleadoProyecto PRIMARY KEY(nEmpleadoID,nProyectoID),
    CONSTRAINT FK_TEmpleadoProyecto_Empleado FOREIGN KEY(nEmpleadoID) REFERENCES TEmpleado(nEmpleadoID),
    CONSTRAINT FK_TEmpleadoProyecto_Proyecto FOREIGN KEY(nProyectoID) REFERENCES TProyecto(nProyectoID)
);
GO

-- PARTE II: MODIFICACIÓN DE ESTRUCTURAS

ALTER TABLE TEmpleado ADD cEmail VARCHAR(100);
GO
ALTER TABLE TEmpleado ADD cTelefono VARCHAR(15);
GO
ALTER TABLE TEmpleado ALTER COLUMN cNombre VARCHAR(100);
GO
ALTER TABLE TEmpleado ALTER COLUMN cApellido VARCHAR(100);
GO
ALTER TABLE TEmpleado ADD cDireccion VARCHAR(150);
GO
ALTER TABLE TEmpleado ADD nEdad INT;
GO
ALTER TABLE TEmpleado ADD CONSTRAINT CK_TEmpleado_Edad CHECK(nEdad BETWEEN 18 AND 65);
GO
ALTER TABLE TEmpleado ADD CONSTRAINT UQ_TEmpleado_Email UNIQUE(cEmail);
GO
ALTER TABLE TEmpleado ADD bActivo BIT CONSTRAINT DF_TEmpleado_Activo DEFAULT 1;
GO
ALTER TABLE TEmpleado DROP COLUMN cDireccion;
GO
ALTER TABLE TEmpleado ALTER COLUMN cTelefono VARCHAR(20);
GO
ALTER TABLE TEmpleado ADD cGenero CHAR(1);
GO
ALTER TABLE TEmpleado ADD CONSTRAINT CK_TEmpleado_Genero CHECK(cGenero IN('M','F'));
GO
ALTER TABLE TEmpleado ADD dFechaNacimiento DATE;
GO

CREATE TABLE TSucursal(
    nSucursalID INT IDENTITY(1,1),
    cNombreSucursal VARCHAR(100) NOT NULL,
    cDireccion VARCHAR(150),
    cTelefono VARCHAR(20),
    CONSTRAINT PK_TSucursal PRIMARY KEY(nSucursalID)
);
GO

-- PARTE III: INSERCIÓN DE DATOS

INSERT INTO TDepartamento(cNombreDepartamento)
VALUES('Recursos Humanos'),('Finanzas'),('Tecnologia'),('Ventas'),('Mercadeo');
GO

INSERT INTO TCargo(cNombreCargo)
VALUES('Gerente'),('Analista'),('Programador'),('Contador'),('Vendedor');
GO

INSERT INTO TEmpleado
(cNIF,cNombre,cApellido,nDepartamentoID,nCargoID,dFechaContratacion,nSalario,cEmail,cTelefono,nEdad,bActivo,cGenero,dFechaNacimiento)
VALUES
('001A','Carlos','Gomez',1,1,'2024-01-10',1500,'carlos@uamv.edu.ni','88881111',35,1,'M','1989-05-12'),
('002B','Maria','Lopez',2,4,'2024-02-15',900,'maria@uamv.edu.ni','88882222',28,1,'F','1996-03-20'),
('003C','Jose','Garcia',3,3,'2023-03-18',1200,'jose@uamv.edu.ni','88883333',31,1,'M','1993-07-11'),
('004D','Ana','Gutierrez',4,5,'2023-04-22',700,'ana@uamv.edu.ni','88884444',25,1,'F','1999-01-30'),
('005E','Luis','Perez',5,2,'2022-05-05',800,'luis@uamv.edu.ni','88885555',40,1,'M','1984-09-15'),
('006F','Karla','Ruiz',1,2,'2024-06-12',650,'karla@uamv.edu.ni','88886666',27,1,'F','1997-11-19'),
('007G','Pedro','Mendoza',2,4,'2021-07-25',1100,'pedro@uamv.edu.ni','88887777',45,1,'M','1979-04-09'),
('008H','Sofia','Hernandez',3,3,'2024-08-09',1300,'sofia@uamv.edu.ni','88888888',24,1,'F','2000-02-17'),
('009I','Miguel','Castro',4,5,'2023-09-14',450,'miguel@uamv.edu.ni','88889999',33,1,'M','1991-12-01'),
('010J','Rosa','Navarro',5,5,'2024-10-01',480,'rosa@uamv.edu.ni','88880000',29,1,'F','1995-06-05');
GO

INSERT INTO TProyecto(cNombreProyecto,dFechaInicio,dFechaFinalizacion)
VALUES
('Sistema de Nomina','2024-01-01',NULL),
('Pagina Web Empresarial','2024-02-01',NULL),
('Control de Ventas','2024-03-01',NULL);
GO

INSERT INTO TEmpleadoProyecto(nEmpleadoID,nProyectoID)
VALUES
(1,1),(2,1),(3,2),(4,2),(5,3),
(6,1),(7,2),(8,3),(9,3),(10,1);
GO

INSERT INTO TEmpleado
(cNIF,cNombre,cApellido,nDepartamentoID,nCargoID,nSalario,cEmail,cTelefono,nEdad,cGenero,dFechaNacimiento)
VALUES
('011K','Elena','Suarez',1,2,750,'elena@uamv.edu.ni','77771111',30,'F','1994-08-08');
GO


-- PARTE IV: ACTUALIZACIÓN DE DATOS

UPDATE TEmpleado SET nSalario = nSalario * 1.10;
GO

UPDATE TEmpleado SET nSalario = nSalario * 1.20
WHERE nDepartamentoID = 3;
GO

UPDATE TEmpleado SET cEmail = 'carlos.gomez@uamv.edu.ni'
WHERE cNIF = '001A';
GO

UPDATE TEmpleado SET nCargoID = 1
WHERE cNIF = '003C';
GO

UPDATE TEmpleado SET nDepartamentoID = 2
WHERE cNIF IN('004D','006F');
GO

UPDATE TEmpleado SET bActivo = 0
WHERE nSalario < 500;
GO

UPDATE TProyecto SET dFechaFinalizacion = '2024-12-15'
WHERE nProyectoID = 1;
GO

INSERT INTO TEmpleadoProyecto(nEmpleadoID,nProyectoID)
VALUES(1,3);
GO

-- PARTE V: ELIMINACIÓN DE DATOS

DELETE FROM TEmpleadoProyecto
WHERE nEmpleadoID = (SELECT nEmpleadoID FROM TEmpleado WHERE cNIF = '011K');
GO

DELETE FROM TEmpleado
WHERE cNIF = '011K';
GO

DELETE FROM TEmpleadoProyecto
WHERE nEmpleadoID IN(SELECT nEmpleadoID FROM TEmpleado WHERE bActivo = 0);
GO

DELETE FROM TEmpleado
WHERE bActivo = 0;
GO

DELETE FROM TEmpleadoProyecto
WHERE nProyectoID = 2;
GO

DELETE FROM TProyecto
WHERE nProyectoID = 2;
GO

DELETE FROM TEmpleadoProyecto
WHERE nEmpleadoID = 3;
GO

INSERT INTO TDepartamento(cNombreDepartamento)
VALUES('Compras');
GO

DELETE FROM TDepartamento
WHERE cNombreDepartamento = 'Compras'
AND nDepartamentoID NOT IN(SELECT nDepartamentoID FROM TEmpleado);
GO

-- PARTE VI: CONSULTAS DE VERIFICACIÓN

SELECT * FROM TEmpleado ORDER BY cApellido;
GO

SELECT * FROM TEmpleado WHERE nSalario > 1000;
GO

SELECT * FROM TEmpleado WHERE bActivo = 1;
GO

SELECT * FROM TEmpleado WHERE YEAR(dFechaContratacion) = YEAR(GETDATE());
GO

SELECT E.cNombre,E.cApellido,D.cNombreDepartamento
FROM TEmpleado E
INNER JOIN TDepartamento D ON E.nDepartamentoID = D.nDepartamentoID;
GO

SELECT E.cNombre,E.cApellido,C.cNombreCargo
FROM TEmpleado E
INNER JOIN TCargo C ON E.nCargoID = C.nCargoID;
GO

SELECT E.cNombre,E.cApellido,P.cNombreProyecto
FROM TEmpleadoProyecto EP
INNER JOIN TEmpleado E ON EP.nEmpleadoID = E.nEmpleadoID
INNER JOIN TProyecto P ON EP.nProyectoID = P.nProyectoID;
GO

SELECT D.cNombreDepartamento,COUNT(E.nEmpleadoID) AS CantidadEmpleados
FROM TDepartamento D
LEFT JOIN TEmpleado E ON D.nDepartamentoID = E.nDepartamentoID
GROUP BY D.cNombreDepartamento;
GO

SELECT D.cNombreDepartamento,AVG(E.nSalario) AS SalarioPromedio
FROM TDepartamento D
INNER JOIN TEmpleado E ON D.nDepartamentoID = E.nDepartamentoID
GROUP BY D.cNombreDepartamento;
GO

SELECT D.cNombreDepartamento,MAX(E.nSalario) AS SalarioMaximo,MIN(E.nSalario) AS SalarioMinimo
FROM TDepartamento D
INNER JOIN TEmpleado E ON D.nDepartamentoID = E.nDepartamentoID
GROUP BY D.cNombreDepartamento;
GO

SELECT P.cNombreProyecto,COUNT(EP.nEmpleadoID) AS TotalEmpleados
FROM TProyecto P
INNER JOIN TEmpleadoProyecto EP ON P.nProyectoID = EP.nProyectoID
GROUP BY P.cNombreProyecto
HAVING COUNT(EP.nEmpleadoID) > 2;
GO

SELECT * FROM TEmpleado WHERE cApellido LIKE 'G%';
GO

SELECT * FROM TEmpleado ORDER BY nSalario DESC;
GO

SELECT TOP 3 * FROM TEmpleado ORDER BY nSalario DESC;
GO

SELECT * FROM TEmpleado WHERE nEdad BETWEEN 25 AND 40;
GO

SELECT COUNT(*) AS TotalEmpleadosActivos
FROM TEmpleado
WHERE bActivo = 1;
GO

SELECT COUNT(*) AS TotalProyectos
FROM TProyecto;
GO

-- PARTE VII: ADMINISTRACIÓN DE OBJETOS

ALTER TABLE TEmpleado DROP CONSTRAINT CK_TEmpleado_Edad;
GO

ALTER TABLE TEmpleado DROP CONSTRAINT UQ_TEmpleado_Email;
GO

ALTER TABLE TEmpleado ADD CONSTRAINT CK_TEmpleado_Edad CHECK(nEdad BETWEEN 18 AND 65);
GO

ALTER TABLE TEmpleado ADD CONSTRAINT UQ_TEmpleado_Email UNIQUE(cEmail);
GO

-- DESAFÍOS ADICIONALES

CREATE TABLE TCliente(
    nClienteID INT IDENTITY(1,1),
    cNIF VARCHAR(20) NOT NULL,
    cNombre VARCHAR(100) NOT NULL,
    cApellido VARCHAR(100) NOT NULL,
    cEmail VARCHAR(100),
    cTelefono VARCHAR(20),
    cDireccion VARCHAR(150),
    dFechaRegistro DATE DEFAULT GETDATE(),
    bActivo BIT DEFAULT 1,
    CONSTRAINT PK_TCliente PRIMARY KEY(nClienteID),
    CONSTRAINT UQ_TCliente_NIF UNIQUE(cNIF),
    CONSTRAINT UQ_TCliente_Email UNIQUE(cEmail)
);
GO

CREATE TABLE TVenta(
    nVentaID INT IDENTITY(1,1),
    nClienteID INT NOT NULL,
    nEmpleadoID INT NOT NULL,
    dFechaVenta DATE DEFAULT GETDATE(),
    cProducto VARCHAR(100) NOT NULL,
    nCantidad INT NOT NULL,
    nPrecio DECIMAL(10,2) NOT NULL,
    CONSTRAINT PK_TVenta PRIMARY KEY(nVentaID),
    CONSTRAINT FK_TVenta_Cliente FOREIGN KEY(nClienteID) REFERENCES TCliente(nClienteID),
    CONSTRAINT FK_TVenta_Empleado FOREIGN KEY(nEmpleadoID) REFERENCES TEmpleado(nEmpleadoID),
    CONSTRAINT CK_TVenta_Cantidad CHECK(nCantidad > 0),
    CONSTRAINT CK_TVenta_Precio CHECK(nPrecio > 0)
);
GO

INSERT INTO TCliente(cNIF,cNombre,cApellido,cEmail,cTelefono,cDireccion)
VALUES
('C001','Roberto','Alvarez','roberto@uamv.edu.ni','77770001','Managua'),
('C002','Lucia','Bermudez','lucia@uamv.edu.ni','77770002','Masaya'),
('C003','Marvin','Cruz','marvin@uamv.edu.ni','77770003','Leon'),
('C004','Andrea','Diaz','andrea@uamv.edu.ni','77770004','Granada'),
('C005','Oscar','Espinoza','oscar@uamv.edu.ni','77770005','Chinandega'),
('C006','Paola','Flores','paola@uamv.edu.ni','77770006','Managua'),
('C007','Kevin','Gomez','kevin@uamv.edu.ni','77770007','Carazo'),
('C008','Gabriela','Herrera','gabriela@uamv.edu.ni','77770008','Rivas'),
('C009','Javier','Ibarra','javier@uamv.edu.ni','77770009','Esteli'),
('C010','Natalia','Juarez','natalia@uamv.edu.ni','77770010','Managua'),
('C011','Mario','Lara','mario@uamv.edu.ni','77770011','Masaya'),
('C012','Daniela','Mora','daniela@uamv.edu.ni','77770012','Leon'),
('C013','Ricardo','Navas','ricardo@uamv.edu.ni','77770013','Granada'),
('C014','Fernanda','Ortega','fernanda@uamv.edu.ni','77770014','Managua'),
('C015','Hector','Pineda','hector@uamv.edu.ni','77770015','Rivas'),
('C016','Camila','Quintero','camila@uamv.edu.ni','77770016','Esteli'),
('C017','Sergio','Rojas','sergio@uamv.edu.ni','77770017','Chinandega'),
('C018','Valeria','Salinas','valeria@uamv.edu.ni','77770018','Managua'),
('C019','Emilio','Torres','emilio@uamv.edu.ni','77770019','Leon'),
('C020','Isabel','Vega','isabel@uamv.edu.ni','77770020','Masaya');
GO

INSERT INTO TVenta(nClienteID,nEmpleadoID,dFechaVenta,cProducto,nCantidad,nPrecio)
VALUES
(1,1,'2024-01-05','Laptop',1,800),
(2,2,'2024-01-06','Mouse',2,15),
(3,3,'2024-01-07','Teclado',1,35),
(4,4,'2024-01-08','Monitor',1,180),
(5,5,'2024-01-09','Impresora',1,220),
(6,6,'2024-02-01','Tablet',1,300),
(7,7,'2024-02-02','USB',3,10),
(8,8,'2024-02-03','Disco Duro',1,90),
(9,1,'2024-02-04','Laptop',1,850),
(10,2,'2024-02-05','Mouse',1,18),
(11,3,'2024-03-01','Monitor',2,175),
(12,4,'2024-03-02','Teclado',2,30),
(13,5,'2024-03-03','Laptop',1,900),
(14,6,'2024-03-04','USB',5,8),
(15,7,'2024-03-05','Tablet',1,320),
(16,8,'2024-04-01','Mouse',4,12),
(17,1,'2024-04-02','Impresora',1,250),
(18,2,'2024-04-03','Laptop',1,780),
(19,3,'2024-04-04','Monitor',1,190),
(20,4,'2024-04-05','Teclado',1,40);
GO

UPDATE TVenta
SET nPrecio = nPrecio * 1.10
WHERE cProducto = 'Laptop';
GO

DELETE FROM TCliente
WHERE nClienteID NOT IN(SELECT nClienteID FROM TVenta);
GO

SELECT TOP 5 C.cNombre,C.cApellido,SUM(V.nCantidad * V.nPrecio) AS TotalCompras
FROM TCliente C
INNER JOIN TVenta V ON C.nClienteID = V.nClienteID
GROUP BY C.cNombre,C.cApellido
ORDER BY TotalCompras DESC;
GO

SELECT MONTH(dFechaVenta) AS Mes,SUM(nCantidad * nPrecio) AS TotalVentas
FROM TVenta
GROUP BY MONTH(dFechaVenta)
ORDER BY Mes;
GO

SELECT C.cNombre,C.cApellido,AVG(V.nCantidad * V.nPrecio) AS PromedioVentas
FROM TCliente C
INNER JOIN TVenta V ON C.nClienteID = V.nClienteID
GROUP BY C.cNombre,C.cApellido;
GO

SELECT C.cNombre AS Cliente,E.cNombre AS Empleado,V.cProducto,V.nCantidad,V.nPrecio,
       (V.nCantidad * V.nPrecio) AS Total
FROM TVenta V
INNER JOIN TCliente C ON V.nClienteID = C.nClienteID
INNER JOIN TEmpleado E ON V.nEmpleadoID = E.nEmpleadoID;
GO

