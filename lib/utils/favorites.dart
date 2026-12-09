import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Penyimpanan favorit sederhana (disimpan di browser lewat shared_preferences).
/// Kunci favorit adalah judul aset, karena data demo tidak punya id.
class FavoritesStore {
  static const _key = 'favorites';

  static final ValueNotifier<Set<String>> favorites = ValueNotifier({});

  static Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    favorites.value = (prefs.getStringList(_key) ?? []).toSet();
  }

  static bool isFav(String title) => favorites.value.contains(title);

  static Future<void> toggle(String title) async {
    final next = {...favorites.value};
    if (!next.remove(title)) next.add(title);
    favorites.value = next;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, next.toList());
  }
}
