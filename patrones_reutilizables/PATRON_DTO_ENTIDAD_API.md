# Patrón: DTOs para Desacoplar la API de las Entidades de Datos

## 1. Concepto

Este patrón consiste en el uso de **DTOs (Data Transfer Objects)** para actuar como una capa intermedia entre las entidades de la base de datos (los modelos de EF Core) y los "contratos" de la API (lo que se envía y recibe como JSON).

En lugar de exponer directamente las entidades de la base de datos a través de los endpoints de la API, se crean clases específicas para cada operación (ej. `CursoCreateDto`, `CursoUpdateDto`, `CursoViewDto`). Estas clases definen exactamente qué datos se deben enviar o recibir para una acción concreta. La lógica del controlador se encarga de mapear los datos entre los DTOs y las entidades.

## 2. Beneficios

-   **Seguridad (Prevención de "Mass Assignment"):** Es el beneficio más importante. Evita que un cliente malicioso pueda enviar datos para campos que no debería poder modificar (ej. enviar un `isAdmin = true` o un `CreatedById`). El DTO solo incluye los campos que son seguros para la operación.
-   **Contratos de API Estables:** La estructura de la API (los DTOs) puede evolucionar de forma independiente a la estructura de la base de datos (las entidades). Se pueden refactorizar las tablas internamente sin "romper" los contratos con los clientes del frontend.
-   **Flexibilidad y Optimización:** Permite dar forma a los datos exactamente como el cliente los necesita. Se pueden aplanar jerarquías de objetos, combinar datos de múltiples entidades en un solo DTO o excluir campos pesados para optimizar las respuestas.
-   **Claridad y Validación:** Cada DTO define un contrato claro para una operación específica. Esto facilita la implementación de validaciones (usando `FluentValidation` o `Data Annotations`) que son específicas para esa operación (ej. un campo puede ser requerido para la creación pero opcional para la actualización).

## 3. Implementación

La implementación se basa en crear clases DTO para las operaciones y luego mapearlas en los controladores.

### 3.1. Definición de las Clases DTO

Para una entidad `Curso`, se podrían definir los siguientes DTOs:

**`CursoViewDto.cs` (Para leer datos)**
Representa cómo se debe ver un curso. Puede aplanar datos.
```csharp
namespace GestionProfesores.Api.Dtos;

public class CursoViewDto
{
    public Guid CursoId { get; set; }
    public string Nombre { get; set; } = null!;
    public string NombreGestion { get; set; } = null!; // Dato aplanado de la entidad Gestion
    public string NivelEducacion { get; set; } = null!; // Dato aplanado de ClasificadorDet
}
```

**`CursoCreateDto.cs` (Para crear un nuevo curso)**
Solo contiene los campos necesarios para la creación.
```csharp
using System.ComponentModel.DataAnnotations;

namespace GestionProfesores.Api.Dtos;

public class CursoCreateDto
{
    [Required]
    [StringLength(100)]
    public string Nombre { get; set; } = null!;

    [Required]
    public Guid GestionId { get; set; }

    [Required]
    public Guid NivelEducacionId { get; set; }
}
```

**`CursoUpdateDto.cs` (Para actualizar un curso existente)**
Similar al de creación, pero los campos pueden ser opcionales.
```csharp
using System.ComponentModel.DataAnnotations;

namespace GestionProfesores.Api.Dtos;

public class CursoUpdateDto
{
    [StringLength(100)]
    public string? Nombre { get; set; }

    public Guid? NivelEducacionId { get; set; }
}
```

### 3.2. Mapeo en el Controlador

El controlador es responsable de traducir entre los DTOs y las entidades del `DbContext`.

**`CursosController.cs`**
```csharp
using GestionProfesores.Api.Data;
using GestionProfesores.Api.Data.Models;
using GestionProfesores.Api.Dtos;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace GestionProfesores.Api.Controllers;

[ApiController]
[Route("api/[controller]")]
public class CursosController : ControllerBase
{
    private readonly GestionProfesoresContext _context;

    public CursosController(GestionProfesoresContext context)
    {
        _context = context;
    }

    // GET: api/Cursos/{id} -> Usa CursoViewDto
    [HttpGet("{id}")]
    public async Task<ActionResult<CursoViewDto>> GetCurso(Guid id)
    {
        var curso = await _context.Cursos
            .Include(c => c.Gestion) // Incluir entidades relacionadas
            .Include(c => c.NivelEducacion)
            .FirstOrDefaultAsync(c => c.CursoId == id);

        if (curso == null)
        {
            return NotFound();
        }

        // Mapeo manual de la entidad al DTO de vista
        var cursoDto = new CursoViewDto
        {
            CursoId = curso.CursoId,
            Nombre = curso.Nombre,
            NombreGestion = curso.Gestion.Nombre,
            NivelEducacion = curso.NivelEducacion.Nombre
        };

        return cursoDto;
    }

    // POST: api/Cursos -> Usa CursoCreateDto
    [HttpPost]
    public async Task<ActionResult<CursoViewDto>> PostCurso(CursoCreateDto cursoDto)
    {
        // Mapeo del DTO de creación a la nueva entidad
        var curso = new Curso
        {
            CursoId = Guid.NewGuid(),
            Nombre = cursoDto.Nombre,
            GestionId = cursoDto.GestionId,
            NivelEducacionId = cursoDto.NivelEducacionId,
            // Los campos de auditoría se llenan automáticamente por el interceptor
        };

        _context.Cursos.Add(curso);
        await _context.SaveChangesAsync();

        // Cargar las navegaciones para devolver el DTO de vista completo
        await _context.Entry(curso).Reference(c => c.Gestion).LoadAsync();
        await _context.Entry(curso).Reference(c => c.NivelEducacion).LoadAsync();

        var resultDto = new CursoViewDto { /* ... mapeo ... */ };

        return CreatedAtAction(nameof(GetCurso), new { id = curso.CursoId }, resultDto);
    }
}
```
*Nota: Para simplificar el mapeo en proyectos más grandes, se pueden utilizar librerías como `AutoMapper`.*

Este patrón es esencial para construir APIs robustas, seguras y mantenibles, creando un límite claro entre la representación interna de los datos y la exposición pública de los mismos.
