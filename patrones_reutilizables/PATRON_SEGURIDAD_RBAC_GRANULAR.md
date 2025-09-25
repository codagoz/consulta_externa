# Patrón: Seguridad con RBAC Granular y Grupos Semánticos

## 1. Concepto

Este patrón de seguridad, basado en **RBAC (Role-Based Access Control)**, define una estrategia para gestionar permisos de manera granular, semántica y escalable. En lugar de asignar roles genéricos y monolíticos como "Administrador" o "Usuario", se descompone el acceso en dos componentes principales:

1.  **Roles Atómicos (Permisos):** Son la unidad más pequeña de permiso y se definen siguiendo la convención `recurso:acción`. Cada rol representa una única acción que se puede realizar sobre un recurso específico del sistema.
    *   **Ejemplos:** `paciente:leer`, `factura:crear`, `usuario:eliminar`, `calificacion:registrar`.

2.  **Grupos Semánticos (Roles Funcionales):** Representan los roles funcionales o puestos de trabajo dentro de la organización. Los grupos no tienen permisos por sí mismos, sino que actúan como contenedores que agrupan múltiples roles atómicos.
    *   **Ejemplos:** `Cuerpo Médico`, `Administrativos de Facturación`, `Profesores de Secundaria`.

La estrategia consiste en asignar los roles atómicos (permisos) a los grupos, y luego asignar los usuarios a dichos grupos. Un usuario hereda todos los permisos de todos los grupos a los que pertenece.

## 2. Beneficios

-   **Principio de Menor Privilegio:** Los usuarios solo reciben los permisos estrictamente necesarios para realizar su trabajo, lo que reduce significativamente la superficie de ataque.
-   **Claridad y Auditoría:** La configuración es auto-descriptiva. Es trivialmente fácil entender qué puede hacer un usuario revisando los permisos de sus grupos. Auditar los permisos se vuelve una tarea sencilla.
-   **Mantenibilidad y Escalabilidad:**
    -   **Añadir un nuevo empleado:** Simplemente se le asigna a los grupos correctos. No hay que gestionar una lista de permisos individuales.
    -   **Cambiar permisos de un rol:** Se modifica la asignación de permisos en un solo lugar (el grupo) y el cambio se propaga automáticamente a todos los usuarios miembros.
    -   **Crear un nuevo rol funcional:** Se crea un nuevo grupo y se le asignan los permisos atómicos necesarios, sin afectar a los existentes.
-   **Flexibilidad:** Permite modelar estructuras organizacionales complejas, incluyendo jerarquías (grupos dentro de otros grupos).

## 3. Implementación (en Keycloak)

### 3.1. Paso 1: Definir los Roles Atómicos

En la sección `Realm Roles`, se crean todos los permisos granulares. Es crucial incluir una descripción clara para cada uno.

**Ejemplo (`realm.json`):**
```json
"roles": {
  "realm": [
    { "name": "curso:crear", "description": "Permite crear nuevos cursos." },
    { "name": "curso:leer", "description": "Permite ver la lista y el detalle de los cursos." },
    { "name": "curso:actualizar", "description": "Permite modificar la información de un curso." },
    { "name": "curso:eliminar", "description": "Permite eliminar un curso." },
    { "name": "calificacion:registrar", "description": "Permite registrar o modificar calificaciones de alumnos." },
    { "name": "auditoria:ver", "description": "Permite acceder a los registros de auditoría del sistema." }
  ]
}
```

### 3.2. Paso 2: Crear los Grupos Semánticos

En la sección `Groups`, se definen los grupos que representan los roles funcionales. Se pueden anidar para crear jerarquías.

**Ejemplo (`realm.json`):**
```json
"groups": [
  {
    "name": "Administradores del Sistema",
    "path": "/Administradores del Sistema",
    "realmRoles": [
      "curso:crear",
      "curso:leer",
      "curso:actualizar",
      "curso:eliminar",
      "calificacion:registrar",
      "auditoria:ver"
      // ... todos los demás permisos
    ]
  },
  {
    "name": "Personal Administrativo",
    "path": "/Personal Administrativo",
    "realmRoles": [
      "curso:crear",
      "curso:leer",
      "curso:actualizar"
    ]
  },
  {
    "name": "Cuerpo Docente",
    "path": "/Cuerpo Docente",
    "subGroups": [
      {
        "name": "Profesores",
        "path": "/Cuerpo Docente/Profesores",
        "realmRoles": [
          "curso:leer",
          "calificacion:registrar"
        ]
      }
    ]
  }
]
```

### 3.3. Paso 3: Asignar Usuarios a Grupos

Finalmente, en la sección `Users`, a cada usuario se le asigna uno o más grupos. El usuario no recibe roles de realm directamente.

**Ejemplo (`realm.json`):**
```json
"users": [
  {
    "username": "profesor.juan",
    "enabled": true,
    "email": "juan.perez@colegio.edu",
    "groups": [
      "/Cuerpo Docente/Profesores"
    ]
  },
  {
    "username": "secretaria.ana",
    "enabled": true,
    "email": "ana.gomez@colegio.edu",
    "groups": [
      "/Personal Administrativo"
    ]
  }
]
```

Este patrón transforma la gestión de permisos de una tarea compleja y propensa a errores a un sistema lógico, ordenado y seguro que refleja la estructura funcional de la organización.
