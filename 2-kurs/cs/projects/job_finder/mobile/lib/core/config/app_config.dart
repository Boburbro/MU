/// Backend manzili. O'zgartirish: `flutter run --dart-define=API_URL=http://192.168.1.5:8000/api/v1`
/// Standart: Android emulyatori uchun host mashina (10.0.2.2).
class AppConfig {
  const AppConfig._();

  static const String apiUrl = String.fromEnvironment(
    'API_URL',
    defaultValue: 'http://10.0.2.2:8000/api/v1',
  );

  /// Yuklangan fayllar (CV) uchun asosiy manzil.
  static String get fileBaseUrl => apiUrl;
}
