# 🧰 Sistema de Gestión para Taller Mecánico

## 📝 Descripción del Sistema
El sistema desarrollado permite **gestionar de manera eficiente las operaciones diarias de un taller mecánico**.  
Incluye la administración de **clientes, vehículos, servicios, repuestos y órdenes de trabajo**, facilitando el control de reparaciones, el seguimiento de cada vehículo y la organización del trabajo de los mecánicos.  
Su objetivo es **optimizar los tiempos de atención y mejorar la calidad del servicio ofrecido**.  

Además, el sistema cuenta con un **módulo de gestión de usuarios**, que permite diferenciar entre **administradores, mecánicos y recepcionistas**, garantizando la seguridad y el control de las acciones realizadas en la base de datos.

---

## ⚙️ Funcionalidades Principales

### 👥 Gestión de Clientes
- Permite registrar y mantener actualizada la información de los clientes (datos personales y medios de contacto).  
- Cada cliente puede tener uno o más vehículos asociados.

### 🚗 Gestión de Vehículos
- Almacena datos como **marca, modelo, patente, año y tipo de combustible**.  
- Cada vehículo mantiene su propio **historial de reparaciones y servicios**, incluso si cambia de propietario.

### 🔧 Gestión de Servicios
- Los administradores pueden registrar y actualizar los **tipos de servicios ofrecidos** (cambio de aceite, alineación, frenos, diagnóstico, etc.).  
- Incluye el **costo** y la **duración estimada** de cada servicio.

### 🧾 Órdenes de Trabajo
- Los recepcionistas pueden generar **órdenes de trabajo** asociadas a un cliente y vehículo.  
- Se detalla el servicio solicitado, repuestos utilizados, mecánico asignado, fechas de ingreso/egreso y el estado de la reparación (pendiente, en proceso, finalizada).

### 🧩 Gestión de Repuestos
- Registra los **repuestos disponibles en el taller**, con código, descripción, stock y precio unitario.  
- Los repuestos pueden ser **asociados a las órdenes de trabajo** cuando se utilizan.

### 📚 Consulta de Historial
- Administradores y mecánicos pueden consultar el **historial completo de reparaciones y servicios** realizados a un vehículo.  
- Permite realizar un seguimiento técnico preciso y mejorar la atención al cliente.

---

## 🗂️ Diagrama de Entidad-Relación (DER)

<img width="1018" height="565" alt="image" src="https://github.com/user-attachments/assets/bc114a7b-5964-4fd5-b6b7-c9ca0e45244f" />

### 📊 Entidades Principales

A continuación se detallan las principales entidades que conforman el sistema y sus respectivos campos:

| Entidad        | Atributos                                                                 |
|----------------|---------------------------------------------------------------------------|
| **Cliente**     | IDCliente, Nombre, Apellido, Teléfono, Email, Dirección                   |
| **Vehículo**    | IDVehiculo, IDCliente, Marca, Modelo, Patente, Año, Combustible           |
| **Servicio**    | IDServicio, Descripción, Costo, DuraciónEstimada                          |
| **Mecánico**    | IDMecanico, Nombre, Especialidad, Teléfono, Email                         |
| **Repuesto**    | IDRepuesto, Descripción, Precio, Stock                                    |
| **OrdenTrabajo**| IDOrden, IDVehiculo, IDMecanico, FechaIngreso, FechaEgreso, Estado, Total |
| **DetalleOrden**| IDDetalle, IDOrden, IDServicio, IDRepuesto, Cantidad, Subtotal            |




