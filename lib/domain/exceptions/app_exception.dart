/// Domain exception carrying a translation key code.
/// The presentation layer maps [code] to a localized message.
class AuthException implements Exception {
  final String code;

  const AuthException(this.code);

  @override
  String toString() => code;
}
