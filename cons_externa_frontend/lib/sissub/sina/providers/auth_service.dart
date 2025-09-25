import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:jwt_decode/jwt_decode.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart'; // Import flutter_secure_storage
import 'package:sissub_commons/sissub/common/shared/events/event_bus.dart';
import 'package:sissub_commons/sissub/common/shared/message_info.dart';
import 'package:sissub_commons/sissub/common/shared/message_info_evt.dart';
import 'package:sissub_commons/sissub/common/tokens/http_route_tks.dart'; // Asegúrate de que este exista o reemplaza con rutas directas
import 'dart:convert';
import 'app_config.dart';

class AuthService with ChangeNotifier {
  static const String loginEndpoint = '/api/Token/login';
  static const String registerEndpoint = '/api/Token/register';
  static const String refreshEndpoint = '/api/Token/refresh';
  static const String tokenKey = 'authToken';
  static const int _defaultTokenExpirationTime =
      3600; // 1 hora en segundos (por si acaso no viene del token)
  static const String authType = 'tokenType';
  static const String authAccessToken = 'accessToken';
  static const String authExpiresIn = 'expiresIn';
  static const String authRefreshToken = 'refreshToken';

  Timer? _timer;
  Map<String, dynamic>? _token;
  final _secureStorage = FlutterSecureStorage(); // Use FlutterSecureStorage

  static final AuthService _instance = AuthService._internal();

  factory AuthService() {
    return _instance;
  }

  AuthService._internal() {
    _init();
  }

  Future<void> _init() async {
    try {
      await AppConfig().init(); // Ensure AppConfig is initialized first
      await _loadTokenFromStorage();
    } catch (e) {
      print('AuthService initialization error: $e');
      // Handle initialization error, maybe set a flag to indicate auth service is not ready
    }
  }

  Future<void> _loadTokenFromStorage() async {
    try {
      String? jsonString =
          await _secureStorage.read(key: tokenKey); // Read from secure storage
      if (jsonString == null || jsonString.isEmpty) {
        _token = null;
      } else {
        _token = jsonDecode(jsonString);
        _startRefreshTimer(); // Start timer after loading token
      }
    } catch (e) {
      print('Error loading token from secure storage: $e');
      _token = null; // Consider token as not loaded if there's an error
    }
  }

  Future<void> logout() async {
    _timer?.cancel();
    try {
      await _secureStorage.delete(key: tokenKey); // Delete from secure storage
    } catch (e) {
      print('Error deleting token from secure storage during logout: $e');
      // Log error, but proceed with logout as much as possible
    }
    _token = null;
    sesionChanged();
  }

  Future<bool> login(String username, String password) async {
    if (username.isEmpty || password.isEmpty) {
      eventBus.fire(MessageShowingEvt(MessageInfo(
          msgType: MessageInfo.errorMessage,
          msg: "El nombre de usuario y la clave deben contener datos.")));
      return false;
    }

    try {
      final response = await Dio().post(
        AppConfig.config.apiUrlAuth + loginEndpoint, // Use AppConfig URL
        data: {'clienteId': '', 'username': username, 'password': password},
      );
      if (response.statusCode == HttpStatus.ok) {
        var fromJson =
            MessageInfo.fromJson(response.data as Map<String, dynamic>);
        if (fromJson.msgType == MessageInfo.errorMessage) {
          eventBus.fire(MessageShowingEvt(MessageInfo(
              msgType: MessageInfo.errorMessage, msg: fromJson.msg ?? "")));
          return false;
        }
        await saveToken(fromJson.dataResult);
        return true;
      } else {
        eventBus.fire(MessageShowingEvt(MessageInfo(
            msgType: MessageInfo.errorMessage,
            msg: response.statusMessage ??
                "Error desconocido al iniciar sesión")));
        return false;
      }
    } on DioException catch (e) {
      _handleDioException(e, 'Login error');
      return false;
    } catch (e) {
      print('Unexpected error during login: $e'); // Catch non-Dio errors
      eventBus.fire(MessageShowingEvt(MessageInfo(
          msgType: MessageInfo.errorMessage,
          msg: 'Error inesperado al iniciar sesión')));
      return false;
    }
  }

  void _handleDioException(DioException e, String context) {
    String errorMessage = "Error desconocido";
    if (e.response != null) {
      if (e.response?.statusCode == 401) {
        errorMessage =
            "Usuario o contraseña incorrectos"; // More specific message for 401 on login
      } else {
        errorMessage =
            "Error del servidor: ${e.response?.statusCode} - ${e.response?.statusMessage}";
        if (kDebugMode) {
          print('$context Dio error data: ${e.response?.data}');
          print('$context Dio error headers: ${e.response?.headers}');
          print(
              '$context Dio error requestOptions: ${e.response?.requestOptions}');
        }
      }
    } else {
      errorMessage = "Error de red: ${e.message}";
      if (kDebugMode) {
        print('$context Dio requestOptions: ${e.requestOptions}');
        print('$context Dio message: ${e.message}');
      }
    }
    eventBus.fire(MessageShowingEvt(MessageInfo(
      msgType: MessageInfo.errorMessage,
      msg: errorMessage,
    )));
  }

  bool get isAuthenticated {
    return _token != null && !_isTokenExpired();
  }

  bool _isTokenExpired() {
    if (_token == null) {
      return true;
    }
    String? accessToken = _token?[authAccessToken];
    if (accessToken == null) return true; // No access token

    try {
      Map<String, dynamic> decodedToken = Jwt.parseJwt(accessToken);
      int? expirationTime = decodedToken['exp'];

      if (expirationTime == null) {
        return false; // Assume not expired if 'exp' is missing, or handle differently based on your needs.
      }

      int currentTime = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      return expirationTime < currentTime;
    } catch (e) {
      if (kDebugMode) {
        print('Error decoding token or checking expiration: $e');
      }
      return true; // Consider expired if decoding fails to be safe
    }
  }

  void sesionChanged() {
    notifyListeners();
  }

  void _startRefreshTimer() {
    _timer?.cancel(); // Cancel any existing timer

    if (_token == null) return;

    int expirationSeconds = _getTokenExpirationTimeSeconds();
    if (expirationSeconds <= 0) {
      return; // Don't start timer if expiration is invalid or already passed.
    }

    // Refresh token a bit before it expires (e.g., 5 minutes before)
    int refreshDelaySeconds =
        expirationSeconds > 300 ? expirationSeconds - 300 : expirationSeconds;
    if (refreshDelaySeconds <= 0)
      refreshDelaySeconds = 60; // Minimum 1 minute delay

    if (kDebugMode) {
      print(
          'Starting refresh timer for ${refreshDelaySeconds} seconds (Token expires in ${expirationSeconds} seconds)');
    }

    _timer = Timer(Duration(seconds: refreshDelaySeconds), () async {
      bool refreshed = await refreshToken();
      if (!refreshed) {
        // If refresh failed, consider logging out the user.
        logout();
        eventBus.fire(MessageShowingEvt(MessageInfo(
            msgType: MessageInfo.errorMessage,
            msg: 'Sesión expirada. Por favor, inicia sesión nuevamente.')));
      }
    });
  }

  int _getTokenExpirationTimeSeconds() {
    String? accessToken = _token?[authAccessToken];
    if (accessToken == null) return 0;

    try {
      Map<String, dynamic> decodedToken = Jwt.parseJwt(accessToken);
      int? expirationTime = decodedToken['exp'];
      if (expirationTime != null) {
        int currentTime = DateTime.now().millisecondsSinceEpoch ~/ 1000;
        return expirationTime - currentTime > 0
            ? expirationTime - currentTime
            : 0;
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error getting token expiration: $e');
      }
    }
    return _defaultTokenExpirationTime; // Fallback to default if no exp claim or error.
  }

  Future<bool> refreshToken() async {
    if (!_tokenIsValidForRefresh()) {
      return false; // Token is not in a valid state for refresh
    }

    try {
      final response = await dio.post(
          AppConfig.config.apiUrlAuth +
              (AuthRouteTks.refresh ??
                  refreshEndpoint), // Use AppConfig URL and route
          data: {'refreshToken': _token![authRefreshToken]});

      if (response.statusCode == HttpStatus.ok && response.data != null) {
        await saveToken(response.data);
        return true;
      } else {
        if (kDebugMode) {
          print(
              'Refresh token request failed: ${response.statusCode} - ${response.statusMessage}, data: ${response.data}');
        }
        return false; // Refresh failed
      }
    } on DioException catch (e) {
      _handleDioException(e, 'Refresh token error');
      return false; // Refresh failed due to Dio error
    } catch (e) {
      print('Unexpected error during token refresh: $e');
      return false; // Refresh failed due to unexpected error
    }
  }

  bool _tokenIsValidForRefresh() {
    return _token != null && _token![authRefreshToken] != null;
  }

  Future<void> saveToken(dynamic tokenData) async {
    try {
      _token = tokenData as Map<String, dynamic>?; // Update local token
      if (_token != null) {
        await _secureStorage.write(
            key: tokenKey, value: jsonEncode(_token)); // Save to secure storage
        _startRefreshTimer(); // Start refresh timer after saving new token
      } else {
        await _secureStorage.delete(
            key: tokenKey); // Clear token from storage if tokenData is null
        _timer?.cancel(); // Cancel timer if no token
      }
      sesionChanged();
    } catch (e) {
      print('Error saving token to secure storage: $e');
      // Handle error, possibly notify user or retry.
    }
  }

  Dio get dio {
    return Dio()
      ..interceptors.add(InterceptorsWrapper(
        onRequest:
            (RequestOptions options, RequestInterceptorHandler handler) async {
          if (isAuthenticated) {
            // Check if authenticated before adding token
            String? accessToken = _token?[authAccessToken];
            if (accessToken != null) {
              options.headers['Authorization'] = 'Bearer $accessToken';
            }
          }
          return handler.next(options); // Continue request
        },
        onError: (DioException error, ErrorInterceptorHandler handler) async {
          if (error.response?.statusCode == 401) {
            final RequestOptions? requestOptions =
                error.response?.requestOptions;

            // Prevent infinite recursion if refresh token call itself fails with 401
            if (requestOptions?.path ==
                (AuthRouteTks.refresh ?? refreshEndpoint)) {
              logout(); // Logout if refresh token call fails with 401
              eventBus.fire(MessageShowingEvt(MessageInfo(
                  msgType: MessageInfo.errorMessage,
                  msg:
                      'Sesión expirada. Por favor, inicia sesión nuevamente.')));
              return handler.reject(error); // Reject original error
            }

            if (isAuthenticated && requestOptions != null) {
              // Check if authenticated before attempting refresh
              if (kDebugMode) {
                print('401 error detected, attempting token refresh...');
              }
              bool refreshed = await refreshToken();
              if (refreshed) {
                if (kDebugMode) {
                  print(
                      'Token refreshed successfully, retrying original request.');
                }
                // Retry original request with new token
                final opts = Options(
                    method: requestOptions.method,
                    headers: requestOptions.headers);
                try {
                  final response = await dio.request(requestOptions.path,
                      options: opts,
                      data: requestOptions.data,
                      queryParameters: requestOptions.queryParameters);
                  return handler.resolve(response); // Resolve with new response
                } catch (retryError) {
                  if (kDebugMode) {
                    print(
                        'Error retrying request after token refresh: $retryError');
                  }
                  // If retry fails, reject with original error or retryError
                  return handler.reject(error);
                }
              } else {
                logout(); // Logout if refresh fails
                eventBus.fire(MessageShowingEvt(MessageInfo(
                    msgType: MessageInfo.errorMessage,
                    msg:
                        'Sesión expirada. Por favor, inicia sesión nuevamente.')));
              }
            } else {
              eventBus.fire(MessageShowingEvt(MessageInfo(
                  msgType: MessageInfo.errorMessage,
                  msg: 'No autorizado. Por favor, inicia sesión.')));
            }
          }
          return handler.next(
              error); // For errors other than 401, or if refresh not attempted/failed
        },
      ));
  }

  GraphQLClient? clientToQuery() {
    HttpLink endPointConsultaHttpLink =
        HttpLink('${AppConfig.config.apiUrl}/graphql'); // Use AppConfig URL
    if (!isAuthenticated) {
      return null;
    }
    String? accessToken = _token?[authAccessToken];
    if (accessToken == null) return null; // No access token
    AuthLink alink = AuthLink(getToken: () async => "Bearer $accessToken");
    Link? link = alink.concat(endPointConsultaHttpLink);

    return GraphQLClient(
      cache: GraphQLCache(store: InMemoryStore()),
      link: link,
    );
  }

  void handleGraphQlException(OperationException exception) {
    print("Error en operación GraphQL: ${exception.toString()}");

    // Comprobar errores de Link (red, http, etc.)
    if (exception.linkException != null) {
      print("GraphQL LinkException: ${exception.linkException.runtimeType}");
      final linkEx = exception.linkException;

      // *** AQUÍ DETECTAS ERRORES DE RED PARA GRAPHQL ***
      if (linkEx is NetworkException || // Error genérico de red del Link
              (linkEx is ServerException &&
                  linkEx.originalException
                      is SocketException) || // Error de Socket envuelto
              linkEx?.originalException
                  is SocketException || // Acceso directo si no está envuelto
              linkEx?.originalException is TimeoutException || // Timeout
              linkEx
                  is HttpLinkServerException // Errores HTTP del servidor (4xx, 5xx)
          ) {
        String netErrorMsg =
            "Error de red o servidor no disponible al conectar con GraphQL.";
        // Podrías intentar ser más específico basado en el tipo exacto
        if (linkEx?.originalException is SocketException) {
          netErrorMsg =
              "No se pudo conectar al servidor GraphQL. Verifica tu conexión.";
        } else if (linkEx?.originalException is TimeoutException) {
          netErrorMsg =
              "Tiempo de espera agotado conectando al servidor GraphQL.";
        } else if (linkEx is HttpLinkServerException) {
          netErrorMsg =
              "Error del servidor GraphQL: ${linkEx.response.statusCode}";
        }

        print(netErrorMsg);
        eventBus.fire(MessageShowingEvt(MessageInfo(
            msgType: MessageInfo.errorMessage, msg: netErrorMsg
            // dataResult: {'isNetworkError': true} // Puedes añadir el flag aquí también
            )));
      } else {
        // Otro tipo de LinkException (quizás configuración, etc.)
        eventBus.fire(MessageShowingEvt(MessageInfo(
            msgType: MessageInfo.errorMessage,
            msg: "Error de comunicación inesperado con GraphQL.")));
      }
    }
    // Comprobar errores específicos de GraphQL (devueltos por el servidor en la respuesta)
    else if (exception.graphqlErrors.isNotEmpty) {
      for (var error in exception.graphqlErrors) {
        print("GraphQL Error: ${error.message}");
        // Aquí puedes manejar errores específicos de la lógica de tu API GraphQL
        eventBus.fire(MessageShowingEvt(MessageInfo(
            msgType: MessageInfo.errorMessage,
            msg: "Error en la consulta: ${error.message}")));
      }
    } else {
      // Otro tipo de OperationException
      eventBus.fire(MessageShowingEvt(MessageInfo(
          msgType: MessageInfo.errorMessage,
          msg: "Error desconocido durante la operación GraphQL.")));
    }
  }
}
