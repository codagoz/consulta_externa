# Patrón: Sincronización Unidireccional de Roles con Keycloak

## 1. Concepto

Este patrón describe la implementación de una sincronización unidireccional de roles desde la aplicación backend hacia Keycloak. El objetivo es asegurar que los roles asignados a los usuarios dentro de la aplicación se reflejen en Keycloak, permitiendo que Keycloak actúe como la fuente de verdad para la autorización a nivel de identidad, mientras que la aplicación gestiona la asignación de roles a nivel de negocio.

La sincronización es "unidireccional" porque los cambios de roles se originan en la aplicación y se propagan a Keycloak, no al revés. Esto se logra utilizando el cliente de servicio de Keycloak (Service Account) para interactuar con la API de administración de Keycloak.

## 2. Beneficios

-   **Autorización Centralizada:** Keycloak gestiona la autorización de acceso a los recursos, simplificando la lógica de seguridad en la aplicación.
-   **Consistencia de Roles:** Los roles de los usuarios están sincronizados entre la aplicación y el sistema de gestión de identidades.
-   **Seguridad Mejorada:** Se utiliza un cliente de servicio con credenciales específicas para la sincronización, limitando los permisos y reduciendo la superficie de ataque.
-   **Flexibilidad:** Permite que la aplicación defina y asigne roles de negocio, mientras Keycloak los aplica a nivel de autenticación.

## 3. Implementación

La implementación consta de la configuración en Keycloak, un servicio de sincronización en el backend y su integración.

### 3.1. Configuración en Keycloak

1.  **Crear un Cliente de Servicio:** En Keycloak, se crea un nuevo cliente (ej. `gestion-profesores-backend-service`).
2.  **Habilitar Service Account:** En la pestaña "Service Account Enabled" del cliente, se activa esta opción.
3.  **Asignar Roles al Service Account:** En la pestaña "Service Account Roles", se asignan los roles necesarios para que este cliente pueda gestionar usuarios y roles. Típicamente, se necesita el rol `manage-users` del cliente `realm-management`.
4.  **Obtener Credenciales:** En la pestaña "Credentials" del cliente, se obtiene el "Client Secret". Este secreto se configurará en el backend.

### 3.2. Servicio de Sincronización en el Backend (C#/.NET)

Se crea un servicio que utiliza el SDK de Keycloak (o llamadas HTTP directas a la API de Admin) para realizar las operaciones de sincronización.

**`KeycloakSyncService.cs`**
```csharp
using Keycloak.Net;
using Keycloak.Net.Models.Roles;
using Keycloak.Net.Models.Users;
using Microsoft.Extensions.Configuration;

namespace GestionProfesores.Api.Services;

public interface IKeycloakSyncService
{
    Task AssignRoleToUser(string userId, string roleName);
    Task RemoveRoleFromUser(string userId, string roleName);
    Task<string?> GetUserIdByEmail(string email);
    Task SyncUserRoles(string userId, List<string> desiredRoles);
}

public class KeycloakSyncService : IKeycloakSyncService
{
    private readonly KeycloakClient _keycloakClient;
    private readonly string _realm;
    private readonly string _clientId; // El ID del cliente de la aplicación (ej. gestion-profesores-frontend)

    public KeycloakSyncService(IConfiguration configuration)
    {
        _realm = configuration["Keycloak:Realm"] ?? throw new ArgumentNullException("Keycloak:Realm");
        _clientId = configuration["Keycloak:ClientId"] ?? throw new ArgumentNullException("Keycloak:ClientId");
        var keycloakUrl = configuration["Keycloak:AuthServerUrl"] ?? throw new ArgumentNullException("Keycloak:AuthServerUrl");
        var serviceAccountClientId = configuration["Keycloak:ServiceAccountClientId"] ?? throw new ArgumentNullException("Keycloak:ServiceAccountClientId");
        var serviceAccountClientSecret = configuration["Keycloak:ServiceAccountClientSecret"] ?? throw new ArgumentNullException("Keycloak:ServiceAccountClientSecret");

        _keycloakClient = new KeycloakClient(keycloakUrl);
        // Autenticar el cliente de servicio para obtener un token de administración
        _keycloakClient.Login(serviceAccountClientId, serviceAccountClientSecret, _realm).Wait();
    }

    public async Task AssignRoleToUser(string userId, string roleName)
    {
        var realmRoles = await _keycloakClient.GetRealmRoles(_realm);
        var role = realmRoles.FirstOrDefault(r => r.Name == roleName);

        if (role != null)
        {
            var roleRepresentation = new RoleRepresentation { Id = role.Id, Name = role.Name };
            await _keycloakClient.AddRealmRoleMappingsToUser(_realm, userId, new List<RoleRepresentation> { roleRepresentation });
        }
    }

    public async Task RemoveRoleFromUser(string userId, string roleName)
    {
        var realmRoles = await _keycloakClient.GetRealmRoles(_realm);
        var role = realmRoles.FirstOrDefault(r => r.Name == roleName);

        if (role != null)
        {
            var roleRepresentation = new RoleRepresentation { Id = role.Id, Name = role.Name };
            await _keycloakClient.DeleteRealmRoleMappingsFromUser(_realm, userId, new List<RoleRepresentation> { roleRepresentation });
        }
    }

    public async Task<string?> GetUserIdByEmail(string email)
    {
        var users = await _keycloakClient.GetUsers(_realm, email: email, max: 1);
        return users.FirstOrDefault()?.Id;
    }

    public async Task SyncUserRoles(string userId, List<string> desiredRoles)
    {
        var currentRoles = (await _keycloakClient.GetRealmRoleMappingsForUser(_realm, userId))?.Select(r => r.Name).ToList() ?? new List<string>();

        var rolesToAdd = desiredRoles.Except(currentRoles).ToList();
        var rolesToRemove = currentRoles.Except(desiredRoles).ToList();

        foreach (var roleName in rolesToAdd)
        {
            await AssignRoleToUser(userId, roleName);
        }

        foreach (var roleName in rolesToRemove)
        {
            await RemoveRoleFromUser(userId, roleName);
        }
    }
}
```

### 3.3. Integración en la Aplicación

El `KeycloakSyncService` se inyecta en los servicios o controladores de la aplicación que gestionan la asignación de roles a los usuarios. Por ejemplo, en el `DataSeeder` para asegurar que los roles iniciales se asignen correctamente, o en un controlador de gestión de usuarios.

**`Program.cs`**
```csharp
// ...
builder.Services.AddSingleton<IKeycloakSyncService, KeycloakSyncService>();
// ...
```

**`DataSeeder.cs` (Ejemplo de uso)**
```csharp
using GestionProfesores.Api.Common;
using GestionProfesores.Api.Services;
// ...

public class DataSeeder
{
    private readonly GestionProfesoresContext _context;
    private readonly IKeycloakSyncService _keycloakSyncService;

    public DataSeeder(GestionProfesoresContext context, IKeycloakSyncService keycloakSyncService)
    {
        _context = context;
        _keycloakSyncService = keycloakSyncService;
    }

    public async Task SeedData() {
        // ... crear usuario administrador en la BD
        var adminUser = _context.PersonaEntidades.FirstOrDefault(p => p.Email == "admin@example.com");
        if (adminUser != null) {
            var keycloakUserId = await _keycloakSyncService.GetUserIdByEmail(adminUser.Email);
            if (keycloakUserId != null) {
                await _keycloakSyncService.SyncUserRoles(keycloakUserId, new List<string> { AppRolesTks.ADMIN_SYS_NAME });
            }
        }
        // ...
    }
}
```

Este patrón asegura que la gestión de roles en la aplicación se mantenga sincronizada con Keycloak, proporcionando una base sólida para la seguridad y la autorización.
