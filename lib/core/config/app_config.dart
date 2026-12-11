class AppConfig {
  /// true = Fake repositories (UI-only), false = real backend
  static const useFake = bool.fromEnvironment('USE_FAKE', defaultValue: true);

  /// Android emulator → host machine = 10.0.2.2
  static const baseUrl =
  String.fromEnvironment('BASE_URL', defaultValue: 'http://10.0.2.2:5000');
}