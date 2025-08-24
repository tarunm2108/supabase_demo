class AppConfig {
  static final AppConfig _instance = AppConfig._internal();

  factory AppConfig() {
    return _instance;
  }

  static AppConfig get instance => _instance;

  AppConfig._internal();

  String get baseUrl => const String.fromEnvironment('baseURL');

  String get url => const String.fromEnvironment('url');
  String get anonKey => const String.fromEnvironment('anonKey');
  String get publicAuthKey => const String.fromEnvironment('publicAuthKey');
}
