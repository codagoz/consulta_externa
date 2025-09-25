# Patrón: Controladores API Polimórficos con Asignación Automática de TipoEntidadId

## 1. Concepto

Este patrón se aplica en el backend (C#/.NET) para gestionar entidades que comparten una base común (`PersonaEntidad`) pero tienen roles o tipos específicos (ej. Profesor, Estudiante). En lugar de tener un único controlador genérico que requiera que el cliente especifique el `TipoEntidadId` para cada operación, se crean controladores dedicados para cada tipo de entidad (ej. `ProfesoresController`, `EstudiantesController`).

Estos controladores especializados asumen implícitamente el `TipoEntidadId` correspondiente a su dominio y lo asignan automáticamente a la `PersonaEntidad` subyacente durante las operaciones de creación o actualización. Esto simplifica la lógica del cliente y asegura la consistencia de los datos.

## 2. Beneficios

-   **Simplificación del Cliente:** El frontend no necesita conocer ni enviar el `TipoEntidadId` al crear o actualizar un Profesor o Estudiante. El controlador se encarga de ello.
-   **Consistencia de Datos:** Se garantiza que cada entidad se asocie con el `TipoEntidadId` correcto, reduciendo errores.
-   **Claridad de la API:** Los endpoints son más semánticos (ej. `/api/Profesores` en lugar de `/api/PersonaEntidades?tipo=Profesor`).
-   **Reducción de Boilerplate:** Aunque se crean más controladores, la lógica dentro de ellos es más sencilla y enfocada.

## 3. Implementación

La implementación se basa en el patrón de [Persona/Entidad Unificada](./PATRON_PERSONA_ENTIDAD.md) y el [Sistema de Clasificadores](./PATRON_CLASIFICADOR.md).

### 3.1. Definición de IDs de Clasificador

Se utiliza una clase estática para almacenar los `Guid` de los `ClasificadorDet` que representan los tipos de entidad (ej. Profesor, Estudiante). Esto proporciona una referencia fuertemente tipada y evita "magic strings".

**`AppClassifierIdsTks.cs`**
```csharp
namespace GestionProfesores.Api.Common;

public static class AppClassifierIdsTks
{
    // ... otros IDs de clasificadores
    public static readonly Guid TipoEntidadProfesor = Guid.Parse("..."); // ID del ClasificadorDet para 'Profesor'
    public static readonly Guid TipoEntidadEstudiante = Guid.Parse("..."); // ID del ClasificadorDet para 'Estudiante'
    // ...
}
```

### 3.2. El Controlador Dedicado

Cada controlador para un tipo de entidad específico inyecta el `DbContext` y, en las operaciones de creación/actualización, asigna el `TipoEntidadId` correspondiente.

**`ProfesoresController.cs` (Ejemplo de Creación)**
```csharp
using GestionProfesores.Api.Common;
using GestionProfesores.Api.Data;
using GestionProfesores.Api.Data.Dtos;
using GestionProfesores.Api.Data.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace GestionProfesores.Api.Controllers;

[ApiController]
[Route("api/[controller]")]
public class ProfesoresController : ControllerBase
{
    private readonly GestionProfesoresContext _context;

    public ProfesoresController(GestionProfesoresContext context)
    {
        _context = context;
    }

    // POST: api/Profesores
    [HttpPost]
    public async Task<ActionResult<ProfesorDto>> PostProfesor(ProfesorCreateDto dto)
    {
        var personaEntidad = new PersonaEntidad
        {
            PersonaEntidadId = Guid.NewGuid(),
            Nombre = dto.Nombre,
            Telefono = dto.Telefono,
            Email = dto.Email,
            TipoEntidadId = AppClassifierIdsTks.TipoEntidadProfesor, // Asignación automática
            // ... otros campos de auditoría
        };

        var profesor = new Profesor
        {
            ProfesorId = Guid.NewGuid(),
            PersonaEntidadId = personaEntidad.PersonaEntidadId,
            // ... otros campos específicos de Profesor
        };

        _context.PersonaEntidades.Add(personaEntidad);
        _context.Profesores.Add(profesor);
        await _context.SaveChangesAsync();

        // Asignar el rol de Profesor
        var personaEntidadRol = new PersonaEntidadRol
        {
            PersonaEntidadRolId = Guid.NewGuid(),
            PersonaEntidadId = personaEntidad.PersonaEntidadId,
            RolId = AppClassifierIdsTks.RolProfesor, // Asignación automática del rol
        };
        _context.PersonaEntidadRoles.Add(personaEntidadRol);
        await _context.SaveChangesAsync();

        return CreatedAtAction(nameof(GetProfesor), new { id = profesor.ProfesorId }, ProfesorDto.FromEntity(profesor, personaEntidad));
    }

    // ... otros métodos CRUD (GET, PUT, DELETE)
}
```

### 3.3. DTOs Específicos

Se utilizan DTOs específicos para cada tipo de entidad (ej. `ProfesorCreateDto`, `EstudianteCreateDto`) que no incluyen el `TipoEntidadId`, ya que este es manejado por el controlador.

**`ProfesorCreateDto.cs`**
```csharp
namespace GestionProfesores.Api.Data.Dtos;

public class ProfesorCreateDto
{
    public string Nombre { get; set; } = null!;
    public string? Telefono { get; set; }
    public string? Email { get; set; }
    // ... otros campos específicos de Profesor
}
```

Este patrón, en conjunto con el modelo de Persona/Entidad Unificada, proporciona una forma robusta y flexible de gestionar diferentes tipos de "partes" en el sistema, manteniendo la lógica de la API limpia y el cliente simple.
