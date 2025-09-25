# Patrón: Esquema de Base de Datos Estandarizado

## 1. Concepto

Este patrón define un conjunto de convenciones y estándares para el diseño del esquema de la base de datos. El objetivo es garantizar la consistencia, escalabilidad y mantenibilidad de la estructura de datos. Al seguir estas reglas, se facilita la interoperabilidad, se simplifica el desarrollo y se asegura que todas las tablas contengan la información necesaria para auditoría, borrado lógico y sincronización.

## 2. Beneficios

*   **Consistencia:** El esquema es predecible y fácil de entender.
*   **Robustez:** El uso de UUIDs como claves primarias previene problemas de colisión en sistemas distribuidos.
*   **Trazabilidad:** Cada registro almacena quién y cuándo lo creó y modificó.
*   **Integridad de Datos:** El borrado lógico preserva el historial y mantiene la integridad referencial.
*   **Preparado para Offline:** Los campos de sincronización sientan las bases para funcionalidades offline.

## 3. Convenciones

### 3.1. Nomenclatura

*   **Tablas y Columnas:** Se utiliza `snake_case` (minúsculas separadas por guiones bajos).
    *   *Ejemplo Tabla:* `persona_entidad`, `profesor_materia_curso`.
    *   *Ejemplo Columna:* `fecha_creacion`, `nombre_materia`.
*   **Claves Primarias (PK):** El nombre de la columna PK es simplemente `id`.
    *   *Ejemplo:* En la tabla `cursos`, la PK es `id`.
*   **Claves Foráneas (FK):** El nombre de la columna FK es el nombre de la tabla referenciada en singular, seguido del sufijo `_id`.
    *   *Ejemplo:* En `cursos`, la FK a `gestiones` es `gestion_id`. En `matriculas`, la FK a `cursos` es `curso_id`.

### 3.2. Tipos de Datos

*   **Claves Primarias y Foráneas:** Se utiliza el tipo `UUID` (`Guid` en .NET) para todas las claves.

### 3.3. Columnas Estándar

Toda tabla que represente una entidad de negocio principal debe incluir las siguientes columnas. Las tablas de catálogo como `clasificador` y `clasificador_det` son una excepción.

#### 3.3.1. Campos de Auditoría

Estos campos son gestionados automáticamente por el `AuditInterceptor` en el backend.

| Columna | Tipo de Dato | Nulable | Descripción |
| :--- | :--- | :--- | :--- |
| `created_at` | `TIMESTAMP` | No | Fecha y hora (UTC) de creación del registro. |
| `created_by` | `TEXT` | No | Identificador (ej. Keycloak ID) del usuario creador. |
| `last_modified_at`| `TIMESTAMP` | Sí | Fecha y hora (UTC) de la última modificación. |
| `last_modified_by`| `TEXT` | Sí | Identificador del usuario que realizó la última modificación. |

#### 3.3.2. Borrado Lógico (Soft Delete)

En lugar de `DELETE FROM table`, se realiza un `UPDATE table SET is_deleted = true`.

| Columna | Tipo de Dato | Nulable | Default | Descripción |
| :--- | :--- | :--- | :--- | :--- |
| `is_deleted` | `BOOLEAN` | No | `false` | Indica si el registro ha sido eliminado lógicamente. |

#### 3.3.3. Sincronización Offline

| Columna | Tipo de Dato | Nulable | Descripción |
| :--- | :--- | :--- | :--- |
| `estado_sincronizacion_id`| `UUID` (FK) | No | FK a `clasificador_det`. Indica el estado de sincronización (ej. 'Sincronizado', 'Pendiente'). |

### 3.4. Ejemplo de Tabla Completa

```sql
-- Tabla de ejemplo 'cursos' siguiendo todas las convenciones
CREATE TABLE cursos (
    -- Clave Primaria
    id UUID PRIMARY KEY,

    -- Campos de Negocio
    nombre_curso VARCHAR(255) NOT NULL,
    gestion_id UUID NOT NULL REFERENCES gestiones(id),
    nivel_educacion_id UUID NOT NULL REFERENCES clasificador_det(id),
    
    -- Campos de Auditoría
    created_at TIMESTAMP WITH TIME ZONE NOT NULL,
    created_by TEXT NOT NULL,
    last_modified_at TIMESTAMP WITH TIME ZONE,
    last_modified_by TEXT,

    -- Campo de Borrado Lógico
    is_deleted BOOLEAN NOT NULL DEFAULT false,

    -- Campo de Sincronización
    estado_sincronizacion_id UUID NOT NULL REFERENCES clasificador_det(id)
);
```
Este conjunto de reglas proporciona una base sólida y consistente para el diseño de bases de datos, asegurando que todos los sistemas desarrollados sean robustos, auditables y escalables.