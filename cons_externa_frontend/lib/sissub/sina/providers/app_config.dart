import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class AppConfig {
  static final AppConfig _instance = AppConfig._internal();
  static late AppConfigData _config;

  factory AppConfig() {
    return _instance;
  }

  AppConfig._internal() {
    init();
  }

  Future<void> init() async {
    try {
      final configString = await rootBundle
          .loadString('assets/config/config_${_getEnvironment()}.json');
      _config = AppConfigData.fromJson(jsonDecode(configString));
    } catch (e) {
      // Manejo de errores: imprimir error o lanzar una excepción
      print('Error loading config: $e');
    }
  }

  String _getEnvironment() {
    if (kDebugMode) {
      return 'dev';
    } else if (const bool.fromEnvironment('dart.vm.product')) {
      return 'prod';
    } else {
      return 'staging'; // Or any other default environment
    }
  }

  static AppConfigData get config => _config;
}

class AppConfigData {
  final String apiUrlAuth;
  final String apiUrl;
  // ... other configuration properties

  AppConfigData({
    required this.apiUrlAuth,
    required this.apiUrl,
    // ... other properties
  });

  factory AppConfigData.fromJson(Map<String, dynamic> json) {
    return AppConfigData(
      apiUrlAuth: json['apiUrlAuth'],
      apiUrl: json['apiUrl'],
      // ... other properties
    );
  }
}
