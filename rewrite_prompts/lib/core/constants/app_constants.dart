/// App-wide constants (no secrets).
class AppConstants {
  static const String appName = 'Rewrite Prompts';

  static const int maxPromptLength = 5000;

  static const Duration apiTimeout = Duration(seconds: 30);

  /// Override at build time: `--dart-define=API_BASE_URL=http://10.0.0.5:8000`
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://127.0.0.1:8000',
  );

  static const int maxHttpRetries = 3;
}
