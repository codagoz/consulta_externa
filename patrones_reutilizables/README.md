# Patrones de Diseño y Arquitectura Reutilizables

Este directorio contiene una serie de documentos que describen los patrones de arquitectura y diseño de software estandarizados en el proyecto `gestion_profesores`. El objetivo de esta base de conocimiento es acelerar el desarrollo de nuevos sistemas, garantizar la consistencia y mantener un alto nivel de calidad y mantenibilidad en todos los proyectos.

## Filosofía

La estandarización de estos patrones nos permite:
- **Reutilizar Lógica Probada:** Evitar reinventar la rueda, utilizando soluciones que ya han sido probadas y depuradas.
- **Consistencia:** Asegurar que diferentes sistemas compartan una estructura y lógica comunes, facilitando el mantenimiento y la colaboración entre desarrolladores.
- **Escalabilidad:** Construir sistemas sobre una base sólida que está diseñada para crecer y adaptarse a nuevos requerimientos.

---

## Índice de Patrones

A continuación se listan los patrones documentados, agrupados por capa de la aplicación.

### 🗃️ Base de Datos y Capa de Datos (.NET)

1.  **[Esquema de Base de Datos Estandarizado](./PATRON_ESQUEMA_BASE_DE_DATOS.md)**
    *   **Qué es:** Un conjunto de convenciones para la nomenclatura (`snake_case`), claves (`UUID`), y columnas estándar (auditoría, borrado lógico) en la base de datos.
    *   **Cuándo usarlo:** **Siempre.** Es la base para cualquier nuevo proyecto de base de datos.

2.  **[El Sistema de Clasificadores](./PATRON_CLASIFICADOR.md)**
    *   **Qué es:** Un patrón para gestionar datos categóricos (tipos, estados, roles) de forma dinámica y centralizada en solo dos tablas, sin necesidad de modificar el código.
    *   **Cuándo usarlo:** Cuando necesites gestionar listas de opciones, tipos, estados o cualquier dato paramétrico que pueda cambiar con el tiempo.

3.  **[El Modelo de Persona/Entidad Unificada (Party Model)](./PATRON_PERSONA_ENTIDAD.md)**
    *   **Qué es:** Un patrón para modelar personas y organizaciones en una única estructura flexible, eliminando la redundancia de datos y facilitando la gestión de múltiples roles.
    *   **Cuándo usarlo:** En sistemas que manejan diferentes tipos de "actores" (usuarios, clientes, empleados, empresas) que comparten datos comunes.

4.  **[Auditoría Automática vía Interceptores de EF Core](./PATRON_AUDITORIA_INTERCEPTOR.md)**
    *   **Qué es:** Una implementación limpia y desacoplada para registrar automáticamente la creación y modificación de datos, utilizando `SaveChangesInterceptor` de Entity Framework Core.
    *   **Cuándo usarlo:** En cualquier sistema que requiera trazabilidad de los cambios en los datos.

### 📡 Capa de API (.NET)

1.  **[DTOs para Desacoplar la API de las Entidades](./PATRON_DTO_ENTIDAD_API.md)**
    *   **Qué es:** El uso de Clases DTO (Data Transfer Objects) para definir contratos de API seguros y estables, evitando exponer directamente las entidades de la base de datos.
    *   **Cuándo usarlo:** **Siempre.** Es una práctica de seguridad y diseño esencial para cualquier API.

2.  **[Controladores API Polimórficos](./PATRON_API_CONTROLLERS_POLIMORFICOS.md)**
    *   **Qué es:** Un complemento al patrón `Persona/Entidad` donde se crean controladores dedicados (ej. `/api/Profesores`, `/api/Estudiantes`) que asignan automáticamente un tipo de rol, simplificando la lógica del cliente.
    *   **Cuándo usarlo:** Cuando se implementa el patrón `Persona/Entidad` para exponer endpoints claros y semánticos.

### 🔐 Seguridad y Servicios Externos

1.  **[Seguridad con RBAC Granular y Grupos Semánticos](./PATRON_SEGURIDAD_RBAC_GRANULAR.md)**
    *   **Qué es:** Una estrategia de control de acceso que descompone los permisos en roles atómicos (`recurso:accion`) y los asigna a grupos funcionales, en lugar de a usuarios individuales.
    *   **Cuándo usarlo:** **Siempre.** Es el enfoque recomendado para una gestión de permisos segura, escalable y mantenible, especialmente en sistemas con diferentes perfiles de usuario.

2.  **[Sincronización Unidireccional de Roles con Keycloak](./PATRON_KEYCLOAK_SYNC.md)**
    *   **Qué es:** Un patrón para sincronizar los roles de la aplicación hacia un proveedor de identidad externo como Keycloak, utilizando un cliente de servicio.
    *   **Cuándo usarlo:** Cuando se utiliza un sistema de SSO/identidad externo y se necesita que los roles de la aplicación se reflejen en los tokens de acceso.

### 📱 Frontend (Flutter)

1.  **[Arquitectura Frontend MVVM Híbrido](./PATRON_FRONTEND_MVVM.md)**
    *   **Qué es:** El patrón estándar para la UI en Flutter, combinando `ChangeNotifier` (ViewModel) para la lógica y `ValueNotifier` para el estado, logrando UIs eficientes y reactivas.
    *   **Cuándo usarlo:** **Siempre.** Es la base para estructurar cualquier aplicación de Flutter.

2.  **[ApiService Centralizado](./PATRON_FRONTEND_API_SERVICE.md)**
    *   **Qué es:** Un servicio único que maneja todas las llamadas HTTP, encapsulando la lógica de construcción de URLs, inyección de tokens de autenticación y manejo de errores comunes.
    *   **Cuándo usarlo:** En cualquier aplicación de frontend que se comunique con una API de backend.