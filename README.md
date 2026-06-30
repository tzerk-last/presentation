```markdown
# Presentation

## Descripción

El proyecto **Presentation** es una API web desarrollada en **ASP.NET Core** que implementa el patrón de **Event Sourcing** para la gestión de eventos y datos. Utiliza **PostgreSQL** como sistema de gestión de bases de datos, proporcionando una solución robusta y eficiente para el almacenamiento y recuperación de información. Este proyecto integra varias librerías para mejorar la resiliencia, el monitoreo y la comunicación, como **Polly** para la gestión de fallos, **OpenTelemetry** para el rastreo distribuido, **MassTransit** para la mensajería asíncrona con RabbitMQ, **Marten** para la manipulación de documentos y **FluentResults** para la gestión clara de resultados y errores.

## Instalación

Para comenzar con el proyecto, sigue los siguientes pasos:

1. **Clona el repositorio**:
   ```bash
   git clone https://github.com/tu_usuario/presentation.git
   cd presentation
   ```

2. **Restaura las dependencias**:
   ```bash
   dotnet restore
   ```

3. **Configura la base de datos PostgreSQL**:
   Asegúrate de tener un servidor PostgreSQL en funcionamiento y crea una base de datos para el proyecto.

4. **Compila y ejecuta la aplicación**:
   ```bash
   dotnet run
   ```

## Variables de entorno

Asegúrate de establecer las siguientes variables de entorno antes de ejecutar la aplicación:

- `ConnectionString`: Cadena de conexión a la base de datos PostgreSQL.
- `RabbitMq__Host`: URL del servidor RabbitMQ.

Ejemplo de configuración:
```bash
export ConnectionString="Host=localhost;Database=presentation_db;Username=usuario;Password=contraseña"
export RabbitMq__Host="amqp://localhost"
```

## Comandos básicos

- **Ejecutar pruebas**:
  ```bash
  dotnet test
  ```

- **Publicar la aplicación**:
  ```bash
  dotnet publish -c Release
  ```

- **Ejecutar migraciones** (si se utiliza Marten):
  ```bash
  dotnet run --project .\Migrations\migrations.csproj
  ```

## Contribuciones

Las contribuciones son bienvenidas. Para más detalles, revisa el archivo [CONTRIBUTING.md](CONTRIBUTING.md).
```
