# Sistema de Gestión de Almuerzos Subsidiados - SENA

Aplicación web desarrollada en **PHP** bajo el patrón de arquitectura **MVC (Modelo - Vista - Controlador)** con conexión **PDO** a **MySQL**, diseñada para gestionar la reserva diaria, pago y entrega de almuerzos subsidiados ($2.000 COP) mediante códigos QR.

## Funcionalidades Principales
- **Autenticación y Seguridad:** Inicio de sesión con validación de roles (Aprendiz y Administrador), registro de aprendices y recuperación de contraseña en dos pasos con código temporal.
- **Panel del Aprendiz:** Consulta de disponibilidad de cupos en tiempo real, menú del día, reserva de ficha con generación de código QR único por jornada y opciones de pago (Efectivo en Caja o Pago en Línea).
- **Control Automático de Expiración:** Liberación automática de cupos y cambio de estado a `EXPIRADA` si la ficha no se paga en caja dentro de los primeros 30 minutos.
- **Panel Administrativo y Escáner QR:** Control de recaudo, gestión de jornadas/menú y validación de entregas en ventanilla mediante lectura de código QR en vivo con cámara (`html5-qrcode`) o búsqueda por número de ficha/documento.

## Estructura del Proyecto (MVC)
- `config/` — Conexión PDO a la base de datos MySQL.
- `models/` — Lógica de negocio, transacciones SQL y validación de expiración.
- `controllers/` — Procesamiento de formularios, sesiones y redirecciones.
- `views/` — Interfaces responsivas para aprendiz, administrador y autenticación.
- `styles.css` — Hoja de estilos institucional.
- `almuerzos_sena.sql` — Script de creación e inserción de datos iniciales.

## Instalación Local
1. Copiar la carpeta del proyecto en el directorio web (`htdocs` en XAMPP o ejecutar `php -S localhost:3000`).
2. Importar el archivo `almuerzos_sena.sql` en phpMyAdmin.
3. Verificar las credenciales de conexión en `config/conexion.php`.
4. **Usuario Administrador de prueba:** Documento `1000000001` | Contraseña `password`.