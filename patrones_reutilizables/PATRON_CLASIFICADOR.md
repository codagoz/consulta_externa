# Patrón: El Sistema de Clasificadores

## 1. Concepto

El Sistema de Clasificadores es un patrón de diseño de base de datos que permite gestionar datos paramétricos o categóricos de forma centralizada y dinámica. En lugar de crear tablas separadas para cada tipo de catálogo (ej. `TiposDeRol`, `EstadosDeMatricula`, `NivelesEducativos`), se utiliza una estructura genérica de dos tablas para almacenar todos estos valores.

-   **`Clasificador`**: Actúa como la tabla "maestra" o el "agrupador". Define el nombre del catálogo.
-   **`ClasificadorDet`**: Contiene los "detalles" o los valores específicos para cada maestro.

**Analogía:** Si `Clasificador` es una carpeta (ej. "Colores"), `ClasificadorDet` son los archivos dentro de esa carpeta (ej. "Rojo", "Verde", "Azul").

## 2. Beneficios

-   **Flexibilidad y Extensibilidad:** Se pueden añadir nuevos catálogos o nuevos valores a catálogos existentes (ej. un nuevo "Rol" o un nuevo "Estado de Sincronización") simplemente insertando filas en estas tablas, **sin necesidad de modificar el esquema de la base de datos ni de recompilar el código**.
-   **Centralización:** Toda la data paramétrica del sistema se encuentra en un único lugar, facilitando su gestión, consulta y mantenimiento.
-   **Reducción de Tablas:** Evita la proliferación de tablas pequeñas y específicas, manteniendo el esquema de la base de datos más limpio y organizado.
-   **Consistencia:** Asegura que la estructura para definir catálogos sea la misma en todo el sistema.

## 3. Implementación

### 3.1. Esquema de la Base de Datos

La estructura se basa en dos tablas con una relación de uno a muchos.

**Tabla `Clasificador`**
Almacena los grupos de catálogos.

| Columna | Tipo de Dato | Descripción | Ejemplo |
| :--- | :--- | :--- | :--- |
| `clasificador_id` | `UUID` (PK) | Identificador único del clasificador. | `...` |
| `nombre` | `VARCHAR` | Nombre único del grupo. | `ROLES` |
| `descripcion` | `VARCHAR` | Propósito del clasificador. | `Define los roles de usuario en el sistema` |
| `...` | `...` | (Campos de auditoría) | `...` |

**Tabla `ClasificadorDet`**
Almacena los valores específicos para cada `Clasificador`.

| Columna | Tipo de Dato | Descripción | Ejemplo |
| :--- | :--- | :--- | :--- |
| `clasificador_det_id` | `UUID` (PK) | Identificador único del valor. | `...` |
| `clasificador_id` | `UUID` (FK) | Referencia a la tabla `Clasificador`. | (FK a `ROLES`) |
| `nombre` | `VARCHAR` | Nombre legible para el usuario. | `Administrador del Sistema` |
| `codigo` | `VARCHAR` | Código único para uso en el sistema. | `ADMIN_SYS` |
| `valor_text` | `VARCHAR` | Valor de texto adicional (opcional). | `admin` |
| `valor_num` | `DECIMAL` | Valor numérico adicional (opcional). | `1.0` |
| `orden` | `INTEGER` | Orden de visualización en listas. | `1` |
| `...` | `...` | (Campos de auditoría) | `...` |

### 3.2. Modelos de Entidad (C#)

Estos son los modelos de EF Core que mapean las tablas.

**`Clasificador.cs`**
```csharp
namespace GestionProfesores.Api.Data.Models;

public partial class Clasificador
{
    public Guid ClasificadorId { get; set; }
    public string Nombre { get; set; } = null!;
    public string? Descripcion { get; set; }
    
    // Campos de auditoría...

    public virtual ICollection<ClasificadorDet> ClasificadorDet { get; set; } = new List<ClasificadorDet>();
}
```

**`ClasificadorDet.cs`**
```csharp
namespace GestionProfesores.Api.Data.Models;

public partial class ClasificadorDet
{
    public Guid ClasificadorDetId { get; set; }
    public Guid ClasificadorId { get; set; }
    public string Nombre { get; set; } = null!;
    public string Codigo { get; set; } = null!;
    public string ValorText { get; set; } = null!;
    public decimal ValorNum { get; set; }
    public bool EsValorNum { get; set; }
    public int Orden { get; set; }

    // Campos de auditoría...

    public virtual Clasificador Clasificador { get; set; } = null!;
    
    // Colecciones de navegación a otras entidades que usan este detalle...
}
```

## 4. Uso Práctico

Para obtener todos los roles del sistema, en lugar de hacer `SELECT * FROM Roles`, la consulta sería:

```sql
SELECT *
FROM clasificador_det cd
JOIN clasificador c ON cd.clasificador_id = c.clasificador_id
WHERE c.nombre = 'ROLES'
ORDER BY cd.orden;
```

En el backend, esto se traduce en una consulta LINQ que puede ser centralizada en un servicio para facilitar su consumo en todo el sistema. Este patrón es la base para la gestión de roles, estados, tipos de entidad, dimensiones de evaluación y prácticamente cualquier otro dato paramétrico en la aplicación.
