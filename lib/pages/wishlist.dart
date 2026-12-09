import 'package:bjbauction/pages/detailAuction.dart';
import 'package:bjbauction/utils/color.dart';
import 'package:bjbauction/utils/dummy_data.dart';
import 'package:bjbauction/utils/favorites.dart';
import 'package:bjbauction/widgets/homeCard.dart';
import 'package:flutter/material.dart';

class Wishlist extends StatelessWidget {
  const Wishlist({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 80,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Favorit Aset",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 20,
              ),
            ),
            Text(
              "Aset lelang yang kamu simpan",
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
      ),
      body: ValueListenableBuilder<Set<String>>(
        valueListenable: FavoritesStore.favorites,
        builder: (context, favs, _) {
          final items =
              dummyAssets.where((a) => favs.contains(a.title)).toList();
          if (items.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.favorite_border_rounded,
                      size: 72,
                      color: CustomColors.secondary,
                    ),
                    SizedBox(height: 16),
                    Text(
                      "Belum ada favorit",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: CustomColors.primaryDark,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "Tekan ikon hati pada aset untuk menyimpannya di sini.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        color: CustomColors.textMuted,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 18),
            itemBuilder: (context, index) {
              final a = items[index];
              return GestureDetector(
                onTap:
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) => DetailAuction(
                              category: a.category,
                              title: a.title,
                              price: a.price,
                              location: a.location,
                            ),
                      ),
                    ),
                child: HomeCard(
                  imageUrl: a.image,
                  category: a.category,
                  title: a.title,
                  price: a.price,
                  location: a.location,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
