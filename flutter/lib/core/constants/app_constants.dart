import 'package:flutter/foundation.dart';

class AppConstants {
  AppConstants._();

  static String get baseUrl {
    if (kIsWeb) {
      return 'http://127.0.0.1:8000/api';
    }
    // Android emulator uses 10.0.2.2 to reach the host machine's localhost
    return 'http://10.10.2.98:8000/api';
  }

  static const String employeesEndpoint = '/employees';
}
