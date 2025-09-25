# Patrón: Flujo de Onboarding para Nuevos Usuarios

Este documento describe el patrón utilizado para manejar a los usuarios que se autentican por primera vez en la aplicación pero que aún no tienen un perfil completo en la base de datos del sistema.

## Problema

Cuando se utiliza un proveedor de identidad externo (como Keycloak), un usuario puede obtener un token de autenticación válido sin que nuestra aplicación sepa quién es. Necesitamos un mecanismo para:
1.  Detectar este "primer inicio de sesión".
2.  Impedirle el acceso a las funcionalidades principales.
3.  Forzarlo a completar un formulario con sus datos personales.
4.  Crear su registro en nuestra base de datos y ponerlo en un estado de "pendiente de aprobación".

## Solución

La solución implementada es un flujo de varios pasos que coordina el backend y el frontend.

### Componentes del Backend

#### 1. Política de Autorización (`UserIsRegistered`)

-   Se define una política de autorización personalizada llamada `UserIsRegistered`.
-   Esta política se aplica a todos los controladores de la API que requieren que un usuario no solo esté autenticado, sino que también exista y esté activo en la base de datos de `gestion_profesores`.

#### 2. Manejador de Autorización (`UserIsRegisteredHandler`)

-   Este es el cerebro del flujo en el backend. Cuando un usuario intenta acceder a un recurso protegido por la política `UserIsRegistered`, este manejador se activa.
-   **Si el usuario existe en la tabla `PersonaEntidad`:** La autorización tiene éxito (`context.Succeed`).
-   **Si el usuario NO existe:**
    1.  **Crea un Placeholder:** Crea una nueva fila en la tabla `PersonaEntidad` con el `KeycloakId` y el nombre extraídos del token JWT. El estado de registro se establece como `PENDIENTE_APROBACION` por defecto.
    2.  **Falla la Autorización:** Falla intencionadamente la autorización (`context.Fail`) y adjunta una razón personalizada: `"REGISTRATION_INCOMPLETE"`.

#### 3. Controlador de Onboarding (`OnboardingController`)

-   Es un controlador especial que **solo requiere autenticación**, pero no la política `UserIsRegistered`. Esto permite que los nuevos usuarios puedan interactuar con él.
-   Expone un único endpoint: `POST /api/onboarding/complete-profile`.
-   Este endpoint recibe los datos del perfil del usuario (nombre, apellidos, CI).
-   Busca la `PersonaEntidad` (creada por el `UserIsRegisteredHandler`) usando el `KeycloakId` del token.
-   Actualiza el registro con los datos proporcionados y confirma que su estado sea `PENDIENTE_APROBACION`.

### Componentes del Frontend

#### 1. Servicio de API (`ApiService`)

-   El `ApiService` centralizado intercepta todas las respuestas de error de la API.
-   Cuando recibe un error `403 Forbidden` (o `401 Unauthorized` dependiendo de la configuración) y detecta la razón `"REGISTRATION_INCOMPLETE"` en el cuerpo de la respuesta, sabe que debe iniciar el flujo de onboarding.
-   En lugar de simplemente mostrar un error, notifica a la capa de UI/Navegación que debe redirigir al usuario a la pantalla de registro.

#### 2. Pantalla de Onboarding (`OnboardingScreen`)

-   Es una nueva pantalla que contiene un formulario para que el usuario ingrese la información que falta.
-   El `OnboardingViewModel` asociado llama al endpoint `POST /api/onboarding/complete-profile` del `ApiService`.
-   Una vez completado con éxito, muestra un mensaje al usuario (ej. "Tu registro ha sido enviado y está pendiente de aprobación") y lo desloguea o lo deja en una pantalla de espera.

## Flujo de Ejecución

1.  **Primer Login:** Usuario se autentica en Keycloak y es redirigido a la app de Flutter con un token.
2.  **Acceso a API:** El frontend intenta cargar datos iniciales (ej. `GET /api/materias`).
3.  **Backend Detecta:** La política `UserIsRegistered` se activa. El `UserIsRegisteredHandler` no encuentra el `KeycloakId` en la BD.
4.  **Backend Actúa:** Crea la `PersonaEntidad` placeholder y responde con un error `403 Forbidden` + motivo `"REGISTRATION_INCOMPLETE"`.
5.  **Frontend Intercepta:** El `ApiService` recibe el error, lo interpreta y dispara la navegación a la `OnboardingScreen`.
6.  **Usuario Completa:** El usuario llena y envía el formulario de perfil.
7.  **Frontend Envía:** El `OnboardingViewModel` llama al `OnboardingController` para enviar los datos.
8.  **Backend Finaliza:** El `OnboardingController` actualiza el registro del usuario.
9.  **Ciclo Completo:** El usuario ahora existe y está pendiente de que un administrador lo apruebe.

Este patrón crea un flujo de registro seguro y robusto, completamente desacoplado de la lógica de negocio principal.
