import 'package:bjbauction/pages/detailAuction.dart';
import 'package:bjbauction/utils/color.dart';
import 'package:bjbauction/utils/dummy_data.dart';
import 'package:bjbauction/widgets/homeCard.dart';
import 'package:flutter/material.dart';

/// Halaman daftar aset sederhana, dipakai Favorit, Jadwal, dan Aset Lainnya.
class AssetListPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool showBack;
  final int offset;

  const AssetListPage({
    super.key,
    required this.title,
    required this.subtitle,
    this.showBack = true,
    this.offset = 0,
  });

  @override
  Widget build(BuildContext context) {
    final items = [...dummyAssets.skip(offset), ...dummyAssets.take(offset)];
    return Scaffold(
      backgroundColor: CustomColors.background,
      appBar: AppBar(
        automaticallyImplyLeading: showBack,
        toolbarHeight: 80,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 20,
              ),
            ),
            Text(
              subtitle,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
      ),
      body: ListView.separated(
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
      ),
    );
  }
}
