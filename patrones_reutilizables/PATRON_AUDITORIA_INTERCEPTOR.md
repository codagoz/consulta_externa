# Patrón: Auditoría Automática vía Interceptores de EF Core

## 1. Concepto

Este patrón implementa una auditoría de datos automática y desacoplada utilizando `SaveChangesInterceptor`, una característica de Entity Framework Core. En lugar de sobreescribir el método `SaveChangesAsync` en el `DbContext`, se crea una clase separada (un interceptor) que "intercepta" cada operación de guardado.

Este interceptor inspecciona las entidades que se están guardando, y si implementan una interfaz específica (ej. `IAuditable`), rellena automáticamente los campos de auditoría (`CreatedAt`, `CreatedById`, `UpdatedAt`, `UpdatedById`) antes de que los cambios se envíen a la base de datos.

## 2. Beneficios

-   **Desacoplamiento (Separation of Concerns):** La lógica de auditoría está completamente separada del `DbContext` y de la lógica de negocio. El `DbContext` se mantiene limpio y enfocado en su responsabilidad principal: el mapeo de la base de datos.
-   **Reutilizabilidad:** El interceptor puede ser fácilmente añadido a cualquier otro proyecto que utilice EF Core con una configuración mínima.
-   **Mantenibilidad:** Al estar aislada, la lógica de auditoría es más fácil de entender, modificar y depurar.
-   **Transparencia:** La auditoría ocurre de forma automática y transparente para el desarrollador que escribe la lógica de negocio. No necesita recordar llamar a un método especial; simplemente llama a `_context.SaveChangesAsync()` como de costumbre.

## 3. Implementación

La implementación consta de tres partes principales: la interfaz, el interceptor y el registro del servicio.

### 3.1. La Interfaz `IAuditable`

Se define una interfaz simple que las entidades deben implementar para ser consideradas "auditables" por el interceptor.

**`IAuditable.cs`**
```csharp
namespace GestionProfesores.Api.Data.Models
{
    public interface IAuditable
    {
        DateTime? CreatedAt { get; set; }
        Guid? CreatedById { get; set; }
        DateTime? UpdatedAt { get; set; }
        Guid? UpdatedById { get; set; }
    }
}
```

Cualquier entidad que necesite auditoría debe implementar esta interfaz. Generalmente, esto se hace en un archivo de clase parcial para mantener el modelo principal limpio.

**Ejemplo: `Curso.Auditable.cs`**
```csharp
namespace GestionProfesores.Api.Data.Models;

public partial class Curso : IAuditable { }
```

### 3.2. El Interceptor `AuditInterceptor`

Esta es la clase principal que contiene la lógica de auditoría. Hereda de `SaveChangesInterceptor` y sobreescribe sus métodos.

**`AuditInterceptor.cs`**
```csharp
using GestionProfesores.Api.Data.Models;
using GestionProfesores.Api.Services; // Necesita un servicio para obtener el usuario actual
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Diagnostics;

namespace GestionProfesores.Api.Interceptors;

public class AuditInterceptor : SaveChangesInterceptor
{
    private readonly ICurrentUserService _currentUserService;

    public AuditInterceptor(ICurrentUserService currentUserService)
    {
        _currentUserService = currentUserService;
    }

    // Se sobreescriben tanto la versión síncrona como la asíncrona
    public override InterceptionResult<int> SavingChanges(/*...*/)
    {
        UpdateAuditFields(eventData.Context);
        return base.SavingChanges(eventData, result);
    }

    public override ValueTask<InterceptionResult<int>> SavingChangesAsync(/*...*/)
    {
        UpdateAuditFields(eventData.Context);
        return base.SavingChangesAsync(eventData, result, cancellationToken);
    }

    private void UpdateAuditFields(DbContext? context)
    {
        if (context == null) return;

        var userId = _currentUserService.UserId ?? Guid.Empty;
        var now = DateTime.UtcNow;

        // Busca todas las entidades rastreadas que implementen IAuditable
        foreach (var entry in context.ChangeTracker.Entries<IAuditable>())
        {
            if (entry.State == EntityState.Added)
            {
                entry.Entity.CreatedById = userId;
                entry.Entity.CreatedAt = now;
            }

            if (entry.State == EntityState.Added || entry.State == EntityState.Modified)
            {
                entry.Entity.UpdatedById = userId;
                entry.Entity.UpdatedAt = now;
            }
        }
    }
}
```

### 3.3. Registro en `Program.cs`

Finalmente, el interceptor y los servicios de los que depende (como `ICurrentUserService`) deben ser registrados en el contenedor de inyección de dependencias.

**`Program.cs`**
```csharp
// ... otros servicios

// 1. Registrar el interceptor como un servicio
builder.Services.AddScoped<AuditInterceptor>();

// 2. Registrar el servicio que obtiene el usuario actual
builder.Services.AddHttpContextAccessor(); 
builder.Services.AddScoped<ICurrentUserService, CurrentUserService>();

// 3. Configurar el DbContext para que use el interceptor
builder.Services.AddDbContext<GestionProfesoresContext>((serviceProvider, options) =>
{
    var auditInterceptor = serviceProvider.GetRequiredService<AuditInterceptor>();
    options.UseNpgsql(builder.Configuration.GetConnectionString("DefaultConnection"))
           .AddInterceptors(auditInterceptor);
});

// ... resto de la configuración
```
*Nota: La configuración del `DbContext` puede variar ligeramente. Lo importante es la llamada a `.AddInterceptors()`. Si ya tienes una configuración de `DbContext`, solo necesitas añadir esa llamada.*

Con estos tres pasos, cualquier llamada a `_context.SaveChangesAsync()` en el sistema activará automáticamente la lógica de auditoría para todas las entidades modificadas que implementen `IAuditable`.
