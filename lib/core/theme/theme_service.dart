import 'package:flutter/material.dart';

import '../services/storage_service.dart';

/// Reads the persisted theme preference and exposes it as a [ThemeMode].
class ThemeService {
  final StorageService _storage;

  ThemeService(this._storage);

  ThemeMode get themeMode =>
      _storage.isDarkTheme ? ThemeMode.dark : ThemeMode.light;
}
