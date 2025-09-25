# Patrón: Persona/Entidad Unificada (Party Model)

## 1. Concepto

El patrón de Persona/Entidad Unificada, a menudo conocido en la literatura de arquitectura como *Party Model*, es un enfoque de diseño de base de datos para manejar la información de personas y organizaciones de una manera unificada y no redundante.

En lugar de tener tablas separadas como `Profesores`, `Estudiantes`, `Tutores` y `UnidadesEducativas` (que a menudo contienen campos duplicados como nombre, teléfono, email), se crea una tabla central llamada `PersonaEntidad`. Esta tabla almacena los datos comunes a cualquier "parte" (party) que interactúa con el sistema. Las características específicas de cada tipo de entidad se almacenan en tablas de detalle separadas, y sus roles se definen en una tabla de relación.

## 2. Beneficios

-   **Elimina la Redundancia de Datos (Single Source of Truth):** La información de contacto y el nombre de una persona existen en un único registro, sin importar cuántos roles desempeñe (ej. un tutor que también es profesor).
-   **Flexibilidad Extrema:** Añadir un nuevo tipo de rol (ej. "Administrativo", "Personal de Limpieza") no requiere cambios en el esquema de la base de datos. Simplemente se añade un nuevo rol en el [Sistema de Clasificadores](./PATRON_CLASIFICADOR.md) y se asigna en la tabla `PersonaEntidadRol`.
-   **Visión de 360 Grados:** Permite tener una visión completa de las interacciones de una persona u organización a través de todos sus roles dentro del sistema.
-   **Simplifica la Lógica de Negocio:** El código que busca o actualiza la información básica de una persona es el mismo, sin importar si es un estudiante o un profesor.

## 3. Implementación

La arquitectura se compone de una tabla central, tablas de detalle opcionales y una tabla de asignación de roles.

### 3.1. Diagrama de Entidades

```
┌──────────────────────┐      ┌──────────────────────────┐
│   ClasificadorDet    │      │   PersonaEntidadRol      │
│ (para Tipos/Roles)   │      │ (Tabla de Asignación)    │
└──────────────────────┘      └──────────────────────────┘
          ▲                            ▲      │
          │                            │      ▼
          │ 1                          │ 1  * ┌──────────────────────┐
          │                            └──────┤   PersonaEntidad     │
          │                                   │ (Tabla Central)      │
┌──────────────────────┐                      └──────────────────────┘
│ PersonaNaturalDetalle│ 1                    1 ▲      ▲ 1
│ (Detalles Persona)   ├────────────────────────┘      └────────────────────────┐
└──────────────────────┘                                                       │ 1
                                                                      ┌──────────────────────┐
                                                                      │   PersonaJuridica    │
                                                                      │ (Detalles Empresa)   │
                                                                      └──────────────────────┘
```

### 3.2. Esquema de la Base de Datos

**Tabla `PersonaEntidad` (Tabla Central)**
Contiene los datos comunes a todas las entidades.

| Columna | Tipo de Dato | Descripción |
| :--- | :--- | :--- |
| `persona_entidad_id` | `UUID` (PK) | Identificador único de la entidad. |
| `nombre` | `VARCHAR` | Nombre completo o Razón Social. |
| `telefono` | `VARCHAR` | Teléfono de contacto principal. |
| `email` | `VARCHAR` | Email de contacto principal. |
| `tipo_entidad_id` | `UUID` (FK) | FK a `ClasificadorDet`. Indica si es "Persona Natural" o "Persona Jurídica". |

**Tabla `PersonaNaturalDetalle` (Detalle)**
Datos exclusivos de las personas naturales.

| Columna | Tipo de Dato | Descripción |
| :--- | :--- | :--- |
| `persona_natural_detalle_id` | `UUID` (PK) | ID del registro de detalle. |
| `persona_entidad_id` | `UUID` (FK) | Relación 1 a 1 con `PersonaEntidad`. |
| `apellido_paterno` | `VARCHAR` | Apellido paterno. |
| `apellido_materno` | `VARCHAR` | Apellido materno. |
| `ci` | `VARCHAR` | Cédula de Identidad. |
| `fecha_nacimiento` | `DATE` | Fecha de nacimiento. |

**Tabla `PersonaJuridica` (Detalle)**
Datos exclusivos de las personas jurídicas (empresas, organizaciones).

| Columna | Tipo de Dato | Descripción |
| :--- | :--- | :--- |
| `persona_juridica_id` | `UUID` (PK) | ID del registro de detalle. |
| `persona_entidad_id` | `UUID` (FK) | Relación 1 a 1 con `PersonaEntidad`. |
| `nit` | `VARCHAR` | Número de Identificación Tributaria. |
| `direccion` | `VARCHAR` | Dirección fiscal o principal. |

**Tabla `PersonaEntidadRol` (Asignación de Roles)**
Conecta una entidad con uno o más roles definidos en el clasificador.

| Columna | Tipo de Dato | Descripción |
| :--- | :--- | :--- |
| `persona_entidad_rol_id` | `UUID` (PK) | ID de la asignación. |
| `persona_entidad_id` | `UUID` (FK) | La entidad a la que se le asigna el rol. |
| `rol_id` | `UUID` (FK) | El rol asignado (FK a `ClasificadorDet` donde el clasificador es 'ROLES'). |

## 4. Uso Práctico

**Para crear un nuevo Estudiante:**
1.  Insertar un registro en `PersonaEntidad` con `tipo_entidad_id` = "Persona Natural".
2.  Insertar un registro en `PersonaNaturalDetalle` con los datos personales, vinculado al ID de la `PersonaEntidad`.
3.  Insertar un registro en `PersonaEntidadRol` vinculando el ID de la `PersonaEntidad` con el `rol_id` de "Estudiante".

**Para encontrar a todos los Profesores:**
Se realiza un `JOIN` entre `PersonaEntidad` y `PersonaEntidadRol`, filtrando por el `rol_id` correspondiente a "Profesor".

Este patrón separa limpiamente "quién es alguien" (`PersonaEntidad`) de "qué hace alguien en el sistema" (`PersonaEntidadRol`), proporcionando una base de datos robusta y preparada para el futuro.
