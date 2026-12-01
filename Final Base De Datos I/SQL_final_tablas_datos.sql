CREATE DATABASE IF NOT EXISTS sistema_comidas;
USE sistema_comidas;

CREATE TABLE CLIENTE (
    id_cliente INT PRIMARY KEY,
    nombre VARCHAR(50),
    apellido VARCHAR(50),
    telefono VARCHAR(20),
    direccion_calle VARCHAR(100),
    direccion_num INT
);
CREATE TABLE EMPLEADO (
    legajo_emp CHAR(3) PRIMARY KEY,
    nombre VARCHAR(50),
    apellido VARCHAR(50),
    telefono VARCHAR(20),
    especialidad VARCHAR(50)
);
CREATE TABLE PRODUCTO (
    codigo_prod CHAR(3) PRIMARY KEY,
    nombre_producto VARCHAR(100),
    categoria VARCHAR(50),
    precio_costo DECIMAL(10,2),
    precio_final DECIMAL(10,2),
    disponibilidad VARCHAR(20)
);
CREATE TABLE STOCK_INGREDIENTE (
    codigo_ing CHAR(3) PRIMARY KEY,
    nombre_ingrediente VARCHAR(100),
    stock_actual DECIMAL(10,2),
    costo_unitario DECIMAL(10,2),
    unidad_medida VARCHAR(20)
);
CREATE TABLE TURNO (
    id_turno CHAR(3) PRIMARY KEY,
    hora_inicio TIME,
    hora_fin TIME,
    fecha_turno DATE,
    legajo_emp CHAR(3),
    FOREIGN KEY (legajo_emp) REFERENCES EMPLEADO(legajo_emp)
);
CREATE TABLE PEDIDO (
    num_pedido INT PRIMARY KEY,
    fecha_pedido DATE,
    hora_pedido TIME,
    estado_pedido VARCHAR(30),
    tipo_entrega VARCHAR(30),
    monto_total DECIMAL(10,2),
    id_cliente INT,
    legajo_emp CHAR(3),
    FOREIGN KEY (id_cliente) REFERENCES CLIENTE(id_cliente),
    FOREIGN KEY (legajo_emp) REFERENCES EMPLEADO(legajo_emp)
);
CREATE TABLE PAGO (
    id_pago INT PRIMARY KEY,
    hora_pago TIME,
    fecha_pago DATE,
    monto_abonado DECIMAL(10,2),
    medio_pago VARCHAR(30),
    estado_pago VARCHAR(30),
    num_pedido INT UNIQUE,
    FOREIGN KEY (num_pedido) REFERENCES PEDIDO(num_pedido)
);
CREATE TABLE DETALLE_PEDIDO_PRODUCTO (
    detalle CHAR(3) PRIMARY KEY,
    num_pedido INT,
    codigo_prod CHAR(3),
    cantidad_porcion INT,
    UNIQUE (num_pedido, codigo_prod),
    FOREIGN KEY (num_pedido) REFERENCES PEDIDO(num_pedido),
    FOREIGN KEY (codigo_prod) REFERENCES PRODUCTO(codigo_prod)
);
CREATE TABLE PRODUCTO_INGREDIENTE (
    producto_ingrediente CHAR(4) PRIMARY KEY,
    codigo_ing CHAR(3),
    codigo_prod CHAR(3),
    cantidad_necesaria DECIMAL(10,2),
    UNIQUE (codigo_prod, codigo_ing),
    FOREIGN KEY (codigo_ing) REFERENCES STOCK_INGREDIENTE(codigo_ing),
    FOREIGN KEY (codigo_prod) REFERENCES PRODUCTO(codigo_prod)
);

-- Insertar datos

INSERT INTO CLIENTE
(id_cliente, nombre, apellido, telefono, direccion_calle, direccion_num)
VALUES
(1, 'Juan', 'Perez', '261444111', 'San Martin', 123),
(2, 'Maria', 'Gomez', '261555222', 'Belgrano', 456),
(3, 'Carlos', 'Lopez', '261666333', 'Mitre', 789),
(4, 'Ana', 'Torres', '261777444', 'Sarmiento', 321),
(5, 'Luis', 'Sosa', '261888555', 'España', 654);


-- CARGA DE DATOS: EMPLEADO

INSERT INTO EMPLEADO
(legajo_emp, nombre, apellido, telefono, especialidad)
VALUES
('E01', 'Luciano', 'Gonzalez', '2634678965', 'Jefe de cocina'),
('E02', 'Fiamma', 'Sosa', '2634807026', 'Cocinera'),
('E03', 'Natalia', 'Vilches', '2634540051', 'Cocinera'),
('E04', 'Gaston', 'Reino', '2634304424', 'Bachero'),
('E05', 'Olga', 'Videla', '2634697521', 'Cajera'),
('E06', 'Nicolas', 'Caravajal', '2634477384', 'Repartidor');

-- CARGA DE DATOS: PRODUCTO

INSERT INTO PRODUCTO
(codigo_prod, nombre_producto, categoria, precio_costo, precio_final, disponibilidad)
VALUES
('P01', 'Milanesa de carne', 'Milanesas', 3500.00, 6500.00, 'Disponible'),
('P02', 'Milanesa de pollo', 'Milanesas', 2500.00, 5500.00, 'Disponible'),
('P03', 'Pollo asado', 'Pollo', 2500.00, 5500.00, 'Disponible'),
('P04', 'Pollo mostaza', 'Pollo', 2600.00, 5500.00, 'Disponible'),
('P05', 'Tarta de pollo', 'Tartas', 2800.00, 5500.00, 'Disponible'),
('P06', 'Tarta jamón y queso', 'Tartas', 3000.00, 5500.00, 'Disponible'),
('P07', 'Tarta roque', 'Tartas', 3000.00, 5500.00, 'Disponible'),
('P08', 'Tarta napo', 'Tartas', 3000.00, 5500.00, 'Disponible'),
('P09', 'Tarta choclo', 'Tartas', 2500.00, 5500.00, 'Disponible'),
('P10', 'Risotto pollo y champinonens', 'Guisos', 2000.00, 5500.00, 'Disponible'),
('P11', 'Lasaña', 'Pastas', 2000.00, 5500.00, 'Disponible'),
('P12', 'Tallarines al pesto / albondigas', 'Pastas', 2000.00, 5500.00, 'Disponible'),
('P13', 'Ravioles con bolognesa', 'Pastas', 1500.00, 5500.00, 'Disponible'),
('P14', 'Cappellettis con bolognesa', 'Pastas', 1500.00, 5500.00, 'Disponible'),
('P15', 'Tallarines con bolognesa', 'Pastas', 1500.00, 5500.00, 'Disponible'),
('P16', 'Sorrentinos', 'Pastas', 2000.00, 5500.00, 'Agotado'),
('P17', 'Canelones de verdura', 'Pastas', 2000.00, 5500.00, 'Agotado'),
('P18', 'Fideos rellenos', 'Pastas', 2000.00, 5500.00, 'Agotado'),
('P19', 'Strudels', 'Empanadas', 2000.00, 5500.00, 'Disponible'),
('P20', 'Empanadas JyQ', 'Empanadas', 2000.00, 5500.00, 'Disponible'),
('P21', 'Empanadas carne', 'Empanadas', 2200.00, 5500.00, 'Disponible'),
('P22', 'Empanadas pollo', 'Empanadas', 1800.00, 5500.00, 'Agotado'),
('P23', 'Pollo grillado', 'Pollo', 2500.00, 5500.00, 'Disponible'),
('P24', 'Pollo al disco', 'Pollo', 2500.00, 5500.00, 'Agotado'),
('P25', 'Pollo a la provenzal', 'Pollo', 2500.00, 5500.00, 'Agotado'),
('P26', 'Pollo al roquefort', 'Pollo', 2700.00, 5500.00, 'Agotado'),
('P27', 'Pollo con crema panceta verdeo', 'Pollo', 2500.00, 5500.00, 'Agotado'),
('P28', 'Bastones de pollo', 'Pollo', 2000.00, 5500.00, 'Disponible'),
('P29', 'Mila de pollo rellena', 'Milanesas', 3000.00, 6500.00, 'Disponible'),
('P30', 'Mila de pollo napo', 'Milanesas', 2800.00, 6000.00, 'Agotado'),
('P31', 'Mila de carne napo', 'Milanesas', 3200.00, 7000.00, 'Agotado'),
('P32', 'Mila de pollo a caballo', 'Milanesas', 2800.00, 6000.00, 'Disponible'),
('P33', 'Mila de carne a caballo', 'Milanesas', 3200.00, 7000.00, 'Agotado'),
('P34', 'Calzón de ternera', 'Carnes', 3000.00, 6500.00, 'Disponible'),
('P35', 'Bifes a la criolla', 'Carnes', 3000.00, 6500.00, 'Agotado'),
('P36', 'Costeletas de novillo', 'Carnes', 3500.00, 7000.00, 'Disponible'),
('P37', 'Carne a la olla', 'Carnes', 3000.00, 6500.00, 'Disponible'),
('P38', 'Hamburguesas', 'Carnes', 2000.00, 5500.00, 'Agotado'),
('P39', 'Pan de carne', 'Carnes', 2000.00, 5500.00, 'Agotado'),
('P40', 'Hamburguesa de pollo', 'Pollo', 1500.00, 5500.00, 'Agotado'),
('P41', 'Choris pomarola', 'Carnes', 2000.00, 5500.00, 'Agotado'),
('P42', 'Filet de merluza', 'Milanesas', 2800.00, 6000.00, 'Disponible'),
('P43', 'Arroz con pollo', 'Guisos', 1500.00, 5500.00, 'Agotado'),
('P44', 'Lentejas', 'Guisos', 1500.00, 5500.00, 'Agotado'),
('P45', 'Puchero de carne', 'Guisos', 2500.00, 6000.00, 'Agotado'),
('P46', 'Pastel de papa', 'Pastas', 2000.00, 5500.00, 'Agotado'),
('P47', 'Costeletas de cerdo a la cerveza', 'Cerdo', 3000.00, 6000.00, 'Agotado'),
('P48', 'Vacío de cerdo BBQ', 'Cerdo', 3000.00, 6000.00, 'Agotado'),
('P49', 'Vacío de cerdo a la pimienta', 'Cerdo', 3000.00, 6000.00, 'Disponible'),
('P50', 'Matambrito de cerdo a la pizza', 'Cerdo', 3000.00, 6000.00, 'Disponible'),
('P51', 'Ensalada de guarnicion', 'Ensaladas', 500.00, 1000.00, 'Disponible'),
('P52', 'Ens. zanahoria y choclo', 'Ensaladas', 1000.00, 2500.00, 'Disponible'),
('P53', 'Ens. lentejas y zanahoria', 'Ensaladas', 1000.00, 2500.00, 'Disponible'),
('P54', 'Mayonesa de ave', 'Ensaladas', 2000.00, 4500.00, 'Disponible'),
('P55', 'Ensalada rusa', 'Ensaladas', 1800.00, 4000.00, 'Disponible'),
('P56', 'Pepsi 500ml', 'Bebidas', 1200.00, 2000.00, 'Disponible'),
('P57', 'Lata Pepsi', 'Bebidas', 1000.00, 1500.00, 'Disponible'),
('P58', 'Pepsi 1500ml', 'Bebidas', 1800.00, 3500.00, 'Disponible'),
('P59', 'Pepsi 2250ml', 'Bebidas', 2200.00, 4000.00, 'Disponible'),
('P60', 'Pepsi 3000ml', 'Bebidas', 3000.00, 5000.00, 'Agotado'),
('P61', 'Agua sab. 500ml', 'Bebidas', 800.00, 1500.00, 'Disponible'),
('P62', 'Agua sab. 1500 ml', 'Bebidas', 1200.00, 3000.00, 'Disponible');

-- CARGA DE DATOS: STOCK_INGREDIENTE

INSERT INTO STOCK_INGREDIENTE
(codigo_ing, nombre_ingrediente, stock_actual, costo_unitario, unidad_medida)
VALUES
('I01', 'Peceto', 10.50, 16000.00, 'Kilogramos'),
('I02', 'Suprema', 15.00, 9000.00, 'Kilogramos'),
('I03', 'Patamuslo', 15.00, 3500.00, 'Kilogramos'),
('I04', 'Carne molida', 10.00, 6500.00, 'Kilogramos'),
('I05', 'Molida pollo', 10.00, 3000.00, 'Kilogramos'),
('I06', 'Costeletas carne', 10.00, 15000.00, 'Kilogramos'),
('I07', 'Costeletas cerdo', 10.00, 6000.00, 'Kilogramos'),
('I08', 'Vacío de cerdo', 10.00, 10000.00, 'Kilogramos'),
('I09', 'Merluza', 10.00, 12000.00, 'Kilogramos'),
('I10', 'Grano pecho', 20.00, 10500.00, 'Kilogramos'),
('I11', 'Chorizo', 5.00, 7000.00, 'Kilogramos'),
('I12', 'Pan bollito', 5.00, 2000.00, 'Kilogramos'),
('I13', 'Pascualinas', 20.00, 1200.00, 'Unidad'),
('I14', 'Tapa empanadas', 10.00, 2100.00, 'Unidad'),
('I15', 'Queso Muzzarella', 12.00, 7000.00, 'Kilogramos'),
('I16', 'Jamón cocido', 8.00, 4200.00, 'Kilogramos'),
('I17', 'Roquefort', 3.00, 11000.00, 'Kilogramos'),
('I18', 'Choclo en grano', 12.00, 1500.00, 'Unidad'),
('I19', 'Choclo cremoso', 12.00, 750.00, 'Unidad'),
('I20', 'Lata lentejas', 6.00, 1200.00, 'Unidad'),
('I21', 'Tomate', 5.00, 3000.00, 'Kilogramos'),
('I22', 'Lechuga', 5.00, 1200.00, 'Kilogramos'),
('I23', 'Cebolla', 15.00, 2000.00, 'Kilogramos'),
('I24', 'Pimiento', 5.00, 4000.00, 'Kilogramos'),
('I25', 'Zanahoria', 10.00, 1500.00, 'Kilogramos'),
('I26', 'Papa', 30.00, 1500.00, 'Kilogramos'),
('I27', 'Calabaza', 5.00, 2500.00, 'Kilogramos'),
('I28', 'Batata', 5.00, 1500.00, 'Kilogramos'),
('I29', 'Acelga', 10.00, 500.00, 'Unidad'),
('I30', 'Lata champinones', 4.00, 2000.00, 'Unidad'),
('I31', 'Arroz', 10.00, 2000.00, 'Unidad'),
('I32', 'Harina 000', 10.00, 700.00, 'Unidad'),
('I33', 'Lentejas paq', 10.00, 1500.00, 'Unidad'),
('I34', 'Pan rallado', 5.00, 1200.00, 'Kilogramos'),
('I35', 'Huevos', 90.00, 170.00, 'Unidad'),
('I36', 'Aceite', 15.00, 1700.00, 'Litros'),
('I37', 'Salsa', 16.00, 1100.00, 'Unidad'),
('I38', 'Tallarines', 12.00, 1550.00, 'Unidad'),
('I39', 'Ravioles', 24.00, 5000.00, 'Unidad'),
('I40', 'Cappellettis', 24.00, 5000.00, 'Unidad'),
('I41', 'Cerveza 710', 12.00, 2000.00, 'Unidad'),
('I42', 'Vino 1L', 12.00, 1100.00, 'Unidad'),
('I43', 'Barbacoa 3KG', 1.00, 7000.00, 'Unidad'),
('I44', 'Mayonesa 3KG', 3.00, 4500.00, 'Unidad'),
('I45', 'Mostaza 3KG', 2.00, 8000.00, 'Unidad'),
('I46', 'Sal parrillera 3KG', 3.00, 7500.00, 'Unidad'),
('I47', 'Sal fina 3KG', 3.00, 8000.00, 'Unidad'),
('I48', 'Oregano', 0.50, 10000.00, 'Kilogramos'),
('I49', 'Aji', 1.00, 10000.00, 'Kilogramos'),
('I50', 'Pimienta negra', 0.40, 40000.00, 'Kilogramos'),
('I51', 'Albahaca', 1.00, 2000.00, 'Unidad'),
('I52', 'Pimenton', 0.50, 10000.00, 'Kilogramos'),
('I53', 'Curcuma', 0.50, 12000.00, 'Kilogramos'),
('I54', 'Caldo verdura', 12.00, 450.00, 'Unidad'),
('I55', 'Caldo finas hierbas', 12.00, 450.00, 'Unidad'),
('I56', 'Caldo champinones', 12.00, 450.00, 'Unidad'),
('I57', 'Rollo film', 4.00, 8500.00, 'Unidad'),
('I58', 'Bandeja 103', 300.00, 80.00, 'Unidad'),
('I59', 'Bandeja 102', 200.00, 60.00, 'Unidad'),
('I60', 'Rollo papel', 1.00, 12000.00, 'Unidad'),
('I61', 'Bandeja carton', 100.00, 100.00, 'Unidad'),
('I62', 'Bolsa camiseta', 150.00, 50.00, 'Unidad');

INSERT INTO TURNO
(id_turno, hora_inicio, hora_fin, fecha_turno, legajo_emp)
VALUES
('T01', '08:00:00', '16:00:00', '2026-06-01', 'E01'),
('T02', '08:00:00', '16:00:00', '2026-06-01', 'E02'),
('T03', '08:00:00', '16:00:00', '2026-06-01', 'E03'),
('T04', '11:30:00', '16:00:00', '2026-06-01', 'E04'),
('T05', '11:30:00', '16:00:00', '2026-06-01', 'E05'),
('T06', '12:00:00', '16:00:00', '2026-06-01', 'E06');

INSERT INTO PEDIDO
(num_pedido, fecha_pedido, hora_pedido, estado_pedido, tipo_entrega, monto_total, id_cliente, legajo_emp)
VALUES
(101, '2026-06-01', '12:30:00', 'Entregado', 'Delivery', 18500.00, 1, 'E06'),
(102, '2026-06-02', '13:00:00', 'En camino', 'Delivery', 11000.00, 2, 'E06'),
(103, '2026-06-03', '13:15:00', 'Preparación', 'Retira', 11000.00, 3, 'E01'),
(104, '2026-06-04', '14:00:00', 'Entregado', 'Delivery', 5500.00, 4, 'E06'),
(105, '2026-06-05', '12:45:00', 'Pendiente', 'Delivery', 5500.00, 5, 'E06');

INSERT INTO PAGO
(id_pago, hora_pago, fecha_pago, monto_abonado, medio_pago, estado_pago, num_pedido)
VALUES
(1, '12:35:00', '2026-06-01', 18500.00, 'Efectivo', 'Aprobado', 101),
(2, '13:05:00', '2026-06-02', 11000.00, 'Mercado Pago', 'Aprobado', 102),
(3, '13:20:00', '2026-06-03', 11000.00, 'Tarjeta Débito', 'Aprobado', 103),
(4, '14:05:00', '2026-06-04', 5500.00, 'Transferencia', 'Aprobado', 104),
(5, '12:50:00', '2026-06-05', 5500.00, 'Efectivo', 'Aprobado', 105);

INSERT INTO DETALLE_PEDIDO_PRODUCTO
(detalle, num_pedido, codigo_prod, cantidad_porcion)
VALUES
('D01', 101, 'P01', 2),
('D02', 101, 'P12', 1),
('D03', 102, 'P02', 1),
('D04', 102, 'P14', 1),
('D05', 103, 'P03', 2),
('D06', 104, 'P05', 1),
('D07', 105, 'P06', 1);

INSERT INTO PRODUCTO_INGREDIENTE
(producto_ingrediente, codigo_ing, codigo_prod, cantidad_necesaria)
VALUES
('PI01', 'I01', 'P01', 0.30),
('PI02', 'I24', 'P01', 0.10),
('PI03', 'I02', 'P02', 0.30),
('PI04', 'I03', 'P03', 1.00),
('PI05', 'I05', 'P05', 0.25);

