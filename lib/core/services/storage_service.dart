import 'package:get_storage/get_storage.dart';

/// Wrapper around GetStorage — the single place that knows the storage keys.
/// Persists: auth token, current user, registered users (simulated backend),
/// favorite property IDs, theme preference and locale.
class StorageService {
  final GetStorage _box = GetStorage();

  static const String _tokenKey = 'token';
  static const String _currentUserKey = 'current_user';
  static const String _registeredUsersKey = 'registered_users';
  static const String _favoriteIdsKey = 'favorite_ids';
  static const String _themeKey = 'is_dark_theme';
  static const String _localeKey = 'locale_code';

  // ---------------------------------------------------------------------------
  // Auth token
  // ---------------------------------------------------------------------------

  String? get token => _box.read(_tokenKey) as String?;

  void saveToken(String value) => _box.write(_tokenKey, value);

  void clearToken() => _box.remove(_tokenKey);

  // ---------------------------------------------------------------------------
  // Current user
  // ---------------------------------------------------------------------------

  Map<String, dynamic>? get currentUser {
    final raw = _box.read(_currentUserKey);
    if (raw == null) return null;
    return Map<String, dynamic>.from(raw as Map);
  }

  void saveCurrentUser(Map<String, dynamic> user) =>
      _box.write(_currentUserKey, user);

  void clearCurrentUser() => _box.remove(_currentUserKey);

  // ---------------------------------------------------------------------------
  // Registered users (simulated backend storage)
  // ---------------------------------------------------------------------------

  List<Map<String, dynamic>> get registeredUsers {
    final raw = _box.read(_registeredUsersKey) as List<dynamic>?;
    if (raw == null) return [];
    return raw.map((e) => Map<String, dynamic>.from(e as Map)).toList();
  }

  void saveRegisteredUsers(List<Map<String, dynamic>> users) =>
      _box.write(_registeredUsersKey, users);

  // ---------------------------------------------------------------------------
  // Favorites
  // ---------------------------------------------------------------------------

  List<String> get favoriteIds {
    final raw = _box.read(_favoriteIdsKey) as List<dynamic>?;
    if (raw == null) return [];
    return raw.map((e) => e.toString()).toList();
  }

  void saveFavoriteIds(List<String> ids) => _box.write(_favoriteIdsKey, ids);

  // ---------------------------------------------------------------------------
  // Theme & locale
  // ---------------------------------------------------------------------------

  bool get isDarkTheme => _box.read(_themeKey) as bool? ?? false;

  void saveTheme(bool isDark) => _box.write(_themeKey, isDark);

  String get localeCode => _box.read(_localeKey) as String? ?? 'en';

  void saveLocale(String code) => _box.write(_localeKey, code);
}
