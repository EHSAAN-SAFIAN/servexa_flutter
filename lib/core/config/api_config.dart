import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;

class ApiConfig {
  // Physical device: use your computer's local Wi-Fi IP address.
  // Android Emulator: use 10.0.2.2 (special alias for host machine).
  // Web/iOS Simulator: use localhost.
  static const String _physicalDeviceUrl = 'http://192.168.1.120:8000/api';
  static const String _emulatorUrl = 'http://10.0.2.2:8000/api';
  static const String _defaultUrl = 'http://localhost:8000/api';
  
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;
  
  // Set this to true when running on a physical device
  static const bool isPhysicalDevice = true;
  
  static String getApiBaseUrl() {
    if (kIsWeb) {
      return _defaultUrl;
    }
    if (Platform.isAndroid) {
      return isPhysicalDevice ? _physicalDeviceUrl : _emulatorUrl;
    }
    return _defaultUrl;
  }
}

