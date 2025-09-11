# Sistema de Autenticación AV

Sistema de autenticación basado en microservicios para la plataforma AV. Este es el primer paso de un proyecto más grande que incluirá gestión de alumnos, padres, profesores y administrativos.

## Arquitectura

El sistema utiliza una arquitectura de microservicios con los siguientes componentes:

1. **Base de Datos (MariaDB)**: Almacena la información de usuarios y roles
2. **Servicio de Autenticación (Go)**: API REST para manejar el proceso de login
3. **Interfaz Web (HTML/CSS/JS)**: Frontend simple para la interacción con el usuario

## Estructura del Proyecto

```
av/
├── auth-service/           # Microservicio de autenticación en Go
│   ├── main.go            # Código principal del servicio
│   ├── go.mod             # Módulo de Go y dependencias
│   ├── go.sum             # Sumas de verificación de dependencias
│   └── Dockerfile         # Configuración para contenedor del servicio
├── db/                    # Archivos de base de datos
│   └── init.sql           # Script de inicialización de la base de datos
├── web/                   # Interfaz web
│   ├── index.html         # Página principal
│   ├── style.css          # Estilos
│   ├── script.js          # Lógica del frontend
│   └── Dockerfile         # Configuración para contenedor web
├── docker-compose.yml     # Orquestación de todos los servicios
├── test-system.sh         # Script para probar el sistema
├── SUMMARY.md             # Resumen del sistema
└── README.md              # Este archivo
```

### auth-service/
Microservicio implementado en Go que expone una API REST para autenticación. Utiliza el driver MySQL para conectarse a la base de datos.

### db/
Contiene el script SQL para inicializar la base de datos con:
- Tabla de roles (alumno, padre, profesor, administrativo)
- Tabla de usuarios con datos de ejemplo
- Relación entre usuarios y roles

### web/
Interfaz de usuario simple construida con HTML, CSS y JavaScript vanilla que:
- Muestra un formulario de inicio de sesión
- Se comunica con el servicio de autenticación
- Muestra un mensaje de bienvenida personalizado tras el login

## Funcionalidades Actuales

1. **Login de usuarios**: Autenticación básica con nombre de usuario y contraseña
2. **Roles**: Soporte para alumnos, padres, profesores y administrativos
3. **Mensaje personalizado**: Tras el login, muestra "Hola {nombre} eres {rol}"

## Usuarios de prueba

La base de datos se inicializa con los siguientes usuarios:

| Usuario     | Contraseña   | Nombre          | Rol          |
|-------------|--------------|-----------------|--------------|
| alumno1     | password123  | Juan Alumno     | alumno       |
| padre1      | password123  | Maria Padre     | padre        |
| profesor1   | password123  | Carlos Profesor | profesor     |
| admin1      | password123  | Ana Admin       | administrativo |

## Despliegue

### Requisitos
- Docker
- Docker Compose

### Instrucciones

1. Clonar el repositorio
2. Navegar al directorio del proyecto
3. Ejecutar:
   ```bash
   docker-compose up -d
   ```
4. Acceder a la aplicación en `http://localhost:8081`

### Puertos

- **8082**: Servicio de autenticación (API)
- **8081**: Interfaz web
- **3306**: Base de datos MariaDB

## Uso

1. Abrir `http://localhost:8081` en el navegador
2. Iniciar sesión con cualquiera de los usuarios de prueba
3. Ver el mensaje personalizado de bienvenida

## Pruebas

El sistema incluye un script de pruebas que verifica:

1. Que todos los servicios estén ejecutándose correctamente
2. Que el login funcione para todos los tipos de usuarios
3. Que las credenciales inválidas sean rechazadas correctamente

Para ejecutar las pruebas:
```bash
./test-system.sh
```

## Futuras mejoras

- Registro de nuevos usuarios (desde el panel de administración)
- Gestión de códigos
- Panel de administración para gestión de usuarios
- Mejoras de seguridad (hash de contraseñas, tokens JWT, etc.)

## Escalabilidad

La arquitectura de microservicios permite agregar nuevas funcionalidades fácilmente:
1. Crear nuevos servicios para cada funcionalidad
2. Conectarlos a la misma red Docker
3. Usar la base de datos compartida o bases de datos específicas por servicio

## Tecnologías utilizadas

- **Go**: Lenguaje para el microservicio de autenticación
- **MariaDB**: Sistema de gestión de bases de datos
- **Docker**: Contenerización de servicios
- **HTML/CSS/JS**: Interfaz web simple
- **Nginx**: Servidor web para la interfaz

- hola si lees esto y haces canbio asegurate que despues de hacer todos canbios que hagas actualisa el readme 
