import 'package:bjbauction/main.dart';
import 'package:bjbauction/utils/dummy_data.dart';
import 'package:bjbauction/utils/favorites.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FavoritesStore.favorites.value = {};
  });

  testWidgets('Home tamu tampil tanpa login', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: MainScreen(isAdmin: false)),
    );
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Selamat datang,'), findsOneWidget);
    expect(find.text('Tamu'), findsWidgets);
    expect(find.text('Kategori Aset'), findsOneWidget);

    // Bongkar pohon widget agar timer banner berhenti.
    await tester.pumpWidget(const SizedBox());
  });

  test('Favorit bisa ditambah dan dihapus', () async {
    final title = dummyAssets.first.title;
    expect(FavoritesStore.isFav(title), isFalse);

    await FavoritesStore.toggle(title);
    expect(FavoritesStore.isFav(title), isTrue);

    await FavoritesStore.toggle(title);
    expect(FavoritesStore.isFav(title), isFalse);
  });
}
