import 'package:flutter_dotenv/flutter_dotenv.dart';

class Constants {
  static String get geminiApiKey {
    const dartDefineKey = String.fromEnvironment(
      'GEMINI_API_KEY',
    );
    return dartDefineKey.isNotEmpty
        ? dartDefineKey
        : dotenv.env['GEMINI_API_KEY']?.trim() ?? '';
  }
}
