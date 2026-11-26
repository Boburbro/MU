/// Forma validatsiyasi (backend qoidalari bilan mos: username 3-32, [a-zA-Z0-9_.], parol >= 6).
class Validators {
  const Validators._();

  static final _username = RegExp(r'^[a-zA-Z0-9_.]{3,32}$');

  static String? username(String? v) {
    final value = v?.trim() ?? '';
    if (value.isEmpty) return 'Username kiriting';
    if (!_username.hasMatch(value)) return '3-32 belgi: harf, raqam, _ yoki .';
    return null;
  }

  static String? password(String? v) {
    final value = v ?? '';
    if (value.isEmpty) return 'Parol kiriting';
    if (value.length < 6) return 'Parol kamida 6 ta belgi';
    return null;
  }

  static String? required(String? v, {String message = 'Majburiy maydon'}) =>
      (v == null || v.trim().isEmpty) ? message : null;

  static String? minLength(String? v, int min, {String? message}) {
    final value = v?.trim() ?? '';
    return value.length < min ? (message ?? 'Kamida $min ta belgi kiriting') : null;
  }
}
