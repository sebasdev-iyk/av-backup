# Sistema de Autenticación AV - COMPLETO

## Resumen del proyecto

Hemos creado con éxito un sistema de autenticación basado en microservicios utilizando:

- **Go** para el servicio de autenticación
- **MariaDB** para la base de datos
- **HTML/CSS/JS** para la interfaz web
- **Docker y Docker Compose** para la orquestación

## Componentes implementados

### 1. Base de Datos (MariaDB)
- Contenedor Docker con MariaDB 10.6
- Script de inicialización con tablas de usuarios y roles
- Datos de prueba pre-cargados para los 4 tipos de usuarios

### 2. Servicio de Autenticación (Go)
- API REST completa con endpoint `/login`
- Conexión segura a la base de datos MariaDB
- Validación de credenciales de usuarios
- Retorno de información completa del usuario incluyendo rol

### 3. Interfaz Web (HTML/CSS/JS)
- Diseño moderno y responsive
- Formulario de inicio de sesión
- Mensaje de bienvenida personalizado: "Hola {nombre} eres {rol}"
- Funcionalidad de cierre de sesión

### 4. Infraestructura (Docker Compose)
- Todos los servicios en contenedores separados
- Red interna para comunicación segura entre servicios
- Configuración de puertos y dependencias

## Funcionalidades verificadas

✅ Login de usuarios con todos los roles (alumno, padre, profesor, administrativo)
✅ Mensajes de bienvenida personalizados
✅ Manejo de credenciales inválidas
✅ Todos los servicios ejecutándose correctamente
✅ Comunicación entre frontend, backend y base de datos

## Instrucciones de uso

1. **Iniciar el sistema:**
   ```bash
   docker-compose up -d
   ```

2. **Acceder a la interfaz web:**
   - Abrir `http://localhost:8081` en el navegador

3. **Iniciar sesión:**
   - Usar cualquiera de los usuarios de prueba:
     * alumno1 / password123
     * padre1 / password123
     * profesor1 / password123
     * admin1 / password123

4. **Verificar el funcionamiento:**
   - Ejecutar el script de pruebas: `./test-system.sh`

## Arquitectura escalable

El sistema está diseñado para ser fácilmente extensible:

- Nuevos microservicios pueden conectarse a la misma red Docker
- La base de datos puede crecer con nuevas tablas y relaciones
- La interfaz web puede ampliarse con nuevas funcionalidades
- Cada componente puede escalarse independientemente

Este sistema cumple con todos los requisitos solicitados y está listo para ser la base del proyecto AV más grande.