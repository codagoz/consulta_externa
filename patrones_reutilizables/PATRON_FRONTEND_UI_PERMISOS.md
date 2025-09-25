# Patrón: UI Basada en Permisos (Frontend)

## 1. Contexto y Objetivo

En una aplicación con roles y permisos complejos, no es suficiente proteger la API. La Interfaz de Usuario (UI) debe ser dinámica y adaptarse a lo que el usuario actual tiene permitido hacer. Por ejemplo, un usuario sin el permiso `materia:crear` no debería ver el botón para "Añadir Materia".

Este patrón describe cómo implementar una UI condicional y segura en Flutter, donde la visibilidad y acceso a los componentes (botones, menús, vistas) se controla de forma centralizada basándose en los permisos del usuario obtenidos de un token JWT.

## 2. Componentes del Patrón

1.  **`AuthServiceInterface` (Contrato):** Define el contrato que cualquier servicio de autenticación debe cumplir. Expone de forma crucial un método `bool hasRole(String role)` y un getter `List<String> get roles`.

2.  **`AuthServiceWeb` (Implementación):**
    *   Se encarga de la comunicación con el proveedor de identidad (Keycloak).
    *   Tras un login exitoso, recibe y almacena el token JWT.
    *   **Responsabilidad Clave:** Decodifica el token JWT para extraer la lista de roles/permisos (del claim `realm_access.roles`) y la almacena en una variable privada (ej. `_userRoles`).
    *   Implementa el método `hasRole(String role)` para verificar de forma síncrona si el permiso solicitado existe en la lista de roles del usuario.

3.  **`PermissionService` (Fachada de Lógica de Permisos):**
    *   Este servicio actúa como una capa de abstracción simple y limpia sobre el `AuthService`.
    *   Recibe una instancia de `AuthServiceInterface` a través de inyección de dependencias.
    *   Expone un único método: `bool hasPermission(String permission)`.
    *   Internamente, su única función es delegar la llamada directamente a `_authService.hasRole(permission)`. Esto desacopla la UI de la implementación específica del `AuthService`.

4.  **Vista (Widget de Flutter):**
    *   Utiliza `Provider.of<PermissionService>(context)` para obtener acceso al servicio de permisos.
    *   Renderiza los widgets de forma condicional envolviéndolos en una simple declaración `if`.

## 3. Flujo de Funcionamiento

1.  **Inicio de Sesión:** El usuario se autentica a través de `AuthServiceWeb`.
2.  **Decodificación de Token:** `AuthServiceWeb` recibe el JWT, lo decodifica y popula la lista `_userRoles` con todos los permisos granulares.
3.  **Inyección de Dependencias:** `main.dart` utiliza `Provider` para que `PermissionService` esté disponible en todo el árbol de widgets.
4.  **Renderizado de la Vista:** Una vista como `MateriaListScreen` necesita mostrar un botón de eliminar.
5.  **Verificación de Permiso:** Antes de renderizar el `IconButton`, el código de la vista llama a `if (permissionService.hasPermission('materia:eliminar'))`.
6.  **Delegación:** `PermissionService` recibe la llamada y la pasa a `AuthServiceWeb`, que comprueba si la cadena `'materia:eliminar'` existe en su lista interna de roles.
7.  **Renderizado Condicional:** El botón solo se dibuja en la pantalla si el método devuelve `true`.

## 4. Ejemplo de Código (Vista)

```dart
// En un widget dentro de la vista MateriaListScreen

// Obtener el servicio de permisos vía Provider
final permissionService = Provider.of<PermissionService>(context, listen: false);

// ...

// En el trailing de un ListTile
trailing: Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    // El botón de editar solo se muestra si el usuario tiene el permiso 'materia:actualizar'
    if (permissionService.hasPermission('materia:actualizar'))
      IconButton(
        icon: const Icon(Icons.edit),
        onPressed: () { /* Navegar a la pantalla de edición */ },
      ),
    
    // El botón de eliminar solo se muestra si el usuario tiene el permiso 'materia:eliminar'
    if (permissionService.hasPermission('materia:eliminar'))
      IconButton(
        icon: const Icon(Icons.delete),
        onPressed: () { /* Mostrar diálogo de confirmación */ },
      ),
  ],
),

// ...

// El FloatingActionButton para crear solo se muestra si se tiene el permiso
floatingActionButton: permissionService.hasPermission('materia:crear')
    ? FloatingActionButton(
        onPressed: () { /* Navegar a la pantalla de creación */ },
        child: const Icon(Icons.add),
      )
    : null,

```

## 5. Ventajas

*   **Centralización:** La lógica de decodificación y verificación de roles reside en un único lugar (`AuthService`).
*   **Seguridad:** La UI refleja fielmente los permisos reales del usuario, evitando mostrar opciones que resultarían en un error de API (403 Forbidden).
*   **UI Dinámica:** La aplicación se adapta en tiempo real a diferentes tipos de usuarios sin necesidad de lógica compleja o duplicada en las vistas.
*   **Código Limpio:** Las vistas permanecen limpias, con verificaciones de permisos declarativas y fáciles de leer.
