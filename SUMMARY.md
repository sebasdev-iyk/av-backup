# Sistema de Autenticación AV - Resumen

## Componentes implementados

1. **Base de Datos MariaDB**
   - Contenedor Docker con MariaDB 10.6
   - Script de inicialización con tablas de usuarios y roles
   - Datos de prueba pre-cargados

2. **Servicio de Autenticación (Go)**
   - API REST con endpoints para login
   - Conexión segura a la base de datos
   - Validación de credenciales
   - Retorno de información de usuario con rol

3. **Interfaz Web (HTML/CSS/JS)**
   - Diseño responsive y moderno
   - Formulario de inicio de sesión
   - Mensaje de bienvenida personalizado
   - Funcionalidad de cierre de sesión

4. **Orquestación con Docker Compose**
   - Todos los servicios en contenedores separados
   - Red interna para la comunicación entre servicios
   - Configuración de puertos y dependencias

## Cómo usar el sistema

1. **Iniciar los servicios:**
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

4. **Ver el mensaje de bienvenida:**
   - Tras el inicio de sesión, se mostrará "Hola {nombre} eres {rol}"

## Arquitectura escalable

Este sistema está diseñado para ser fácilmente extensible:

- Nuevos microservicios pueden conectarse a la misma red Docker
- La base de datos puede crecer con nuevas tablas y relaciones
- La interfaz web puede ampliarse con nuevas funcionalidades
- Cada componente puede escalarse independientemente

## Próximos pasos

1. Implementar funcionalidad de registro de usuarios (desde administración)
2. Añadir gestión de códigos
3. Desarrollar paneles específicos por rol
4. Mejorar la seguridad (hash de contraseñas, tokens JWT, etc.)