# Patrón: ApiService Centralizado en Frontend (Flutter)

## 1. Concepto

El `ApiService` centralizado es un patrón fundamental en el frontend de Flutter para gestionar todas las comunicaciones HTTP con el backend. Su propósito principal es encapsular la lógica repetitiva y transversal de las llamadas a la API, como la inyección automática de tokens de autenticación (JWT), el manejo de encabezados comunes y la gestión básica de errores.

En lugar de que cada servicio específico (ej. `ClasificadorService`, `ProfesorService`) maneje directamente las llamadas `http.get`, `http.post`, etc., todos ellos delegan esta responsabilidad al `ApiService`. Esto crea un punto único de control para la interacción con la API.

## 2. Beneficios

-   **Inyección Automática de JWT:** El `ApiService` puede obtener el token JWT del `AuthService` y añadirlo automáticamente al encabezado `Authorization` de cada petición saliente. Esto elimina la necesidad de que cada servicio o ViewModel se preocupe por la autenticación.
-   **Manejo Centralizado de Errores:** Permite implementar una lógica global para manejar errores comunes de la API (ej. 401 Unauthorized, 403 Forbidden, errores de red). Se pueden mostrar `SnackBars` o redirigir al usuario a la pantalla de login de forma consistente.
-   **Encabezados Comunes:** Asegura que todos los encabezados necesarios (ej. `Content-Type: application/json`) se incluyan en cada petición.
-   **Simplificación de Servicios:** Los servicios específicos se vuelven más limpios y se centran únicamente en la lógica de negocio de su dominio (qué endpoint llamar, cómo parsear la respuesta), sin preocuparse por los detalles de la comunicación HTTP.
-   **Facilita Pruebas:** Al inyectar el `ApiService` en los servicios específicos, se facilita la creación de mocks para pruebas unitarias.

## 3. Implementación

### 3.1. El `ApiService`

El `ApiService` requiere una dependencia del `AuthService` para obtener el token de autenticación.

**`api_service.dart`**
```dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:frontend/services/auth_service.dart'; // Para obtener el token JWT

class ApiService {
  final String _baseUrl;
  final AuthService _authService; // Inyectar el servicio de autenticación

  ApiService(this._baseUrl, this._authService);

  // Método para construir los encabezados, incluyendo el token JWT si está disponible.
  Map<String, String> _getHeaders({String? token}) {
    final headers = {'Content-Type': 'application/json'};
    final authToken = token ?? _authService.authToken; // Obtener el token del AuthService
    if (authToken != null) {
      headers['Authorization'] = 'Bearer $authToken';
    }
    return headers;
  }

  // Métodos HTTP genéricos
  Future<http.Response> get(String endpoint) async {
    final url = Uri.parse('$_baseUrl$endpoint');
    final response = await http.get(url, headers: _getHeaders());
    _handleResponseErrors(response); // Manejo de errores centralizado
    return response;
  }

  Future<http.Response> post(String endpoint, Map<String, dynamic> data) async {
    final url = Uri.parse('$_baseUrl$endpoint');
    final response = await http.post(url, headers: _getHeaders(), body: jsonEncode(data));
    _handleResponseErrors(response);
    return response;
  }

  Future<http.Response> put(String endpoint, Map<String, dynamic> data) async {
    final url = Uri.parse('$_baseUrl$endpoint');
    final response = await http.put(url, headers: _getHeaders(), body: jsonEncode(data));
    _handleResponseErrors(response);
    return response;
  }

  Future<http.Response> delete(String endpoint) async {
    final url = Uri.parse('$_baseUrl$endpoint');
    final response = await http.delete(url, headers: _getHeaders());
    _handleResponseErrors(response);
    return response;
  }

  // Lógica de manejo de errores (ejemplo básico)
  void _handleResponseErrors(http.Response response) {
    if (response.statusCode == 401) {
      // Redirigir a login, mostrar SnackBar, etc.
      _authService.logout(); // Ejemplo: forzar logout
      throw Exception('No autorizado. Por favor, inicie sesión de nuevo.');
    } else if (response.statusCode == 403) {
      throw Exception('Acceso denegado. No tiene permisos para esta acción.');
    } else if (response.statusCode >= 400 && response.statusCode < 500) {
      // Errores del cliente
      final errorBody = jsonDecode(response.body);
      throw Exception('Error del cliente: ${errorBody['message'] ?? response.reasonPhrase}');
    } else if (response.statusCode >= 500) {
      // Errores del servidor
      throw Exception('Error del servidor. Por favor, intente de nuevo más tarde.');
    }
  }
}
```

### 3.2. Integración en `main.dart`

El `ApiService` y el `AuthService` deben ser registrados en el `MultiProvider` (o el sistema de inyección de dependencias que se use) para que puedan ser inyectados en otros servicios y ViewModels.

**`main.dart` (Fragmento)**
```dart
import 'package:frontend/services/api_service.dart';
import 'package:frontend/services/auth_service.dart';
import 'package:frontend/services/clasificador_service.dart';
// ... otros imports

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<AuthService>(create: (_) => AuthService()),
        ProxyProvider<AuthService, ApiService>(
          update: (context, authService, _) => ApiService('http://localhost:5163/api', authService),
        ),
        ProxyProvider<ApiService, ClasificadorService>(
          update: (context, apiService, _) => ClasificadorService(apiService),
        ),
        // ... otros servicios y ViewModels
      ],
      child: MaterialApp(
        // ...
      ),
    );
  }
}
```

### 3.3. Uso en Servicios Específicos

Los servicios específicos simplemente reciben el `ApiService` a través de su constructor y lo utilizan para todas sus llamadas HTTP.

**`clasificador_service.dart` (Ejemplo)**
```dart
import 'dart:convert';
import 'package:frontend/models/clasificador_model.dart';
import 'package:frontend/services/api_service.dart';

class ClasificadorService {
  final ApiService _apiService;
  final String _endpoint = '/Clasificador';

  ClasificadorService(this._apiService);

  Future<List<Clasificador>> fetchClasificadores() async {
    final response = await _apiService.get(_endpoint);
    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((dynamic item) => Clasificador.fromJson(item)).toList();
    } else {
      // El ApiService ya maneja errores comunes, aquí solo errores específicos si los hubiera
      throw Exception('Fallo al cargar clasificadores');
    }
  }
}
```

Este patrón establece una base robusta para la comunicación con el backend, centralizando la lógica de red y seguridad, y simplificando el desarrollo de la lógica de negocio en los servicios específicos.
