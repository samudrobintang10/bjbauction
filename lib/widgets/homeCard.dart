import 'package:flutter/material.dart';
import 'package:bjbauction/utils/color.dart';
import 'package:bjbauction/utils/dummy_data.dart';
import 'package:bjbauction/utils/favorites.dart';

class HomeCard extends StatefulWidget {
  final String imageUrl;
  final String category;
  final String title;
  final String price;
  final String location;

  const HomeCard({
    super.key,
    required this.imageUrl,
    required this.category,
    required this.title,
    required this.price,
    required this.location,
  });

  @override
  State<HomeCard> createState() => _HomeCardState();
}

class _HomeCardState extends State<HomeCard> {
  int get _daysLeft => widget.title.length % 6 + 1;

  Widget _pill(
    String text, {
    IconData? icon,
    Color bg = Colors.white,
    Color fg = CustomColors.primary,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: TextStyle(
              color: fg,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final urgent = _daysLeft <= 2;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: CustomColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                child: Image.asset(
                  widget.imageUrl,
                  width: double.infinity,
                  height: 140,
                  fit: BoxFit.cover,
                  // Foto belum ditaruh: pakai gambar contoh.
                  errorBuilder:
                      (_, __, ___) => Image.asset(
                        fallbackAssetImage,
                        width: double.infinity,
                        height: 140,
                        fit: BoxFit.cover,
                      ),
                ),
              ),
              // Gradien gelap di bawah foto agar label terbaca
              Positioned.fill(
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.35),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(top: 10, left: 10, child: _pill(widget.category)),
              Positioned(
                top: 6,
                right: 6,
                child: Material(
                  color: Colors.white,
                  shape: const CircleBorder(),
                  child: ValueListenableBuilder<Set<String>>(
                    valueListenable: FavoritesStore.favorites,
                    builder: (context, favs, _) {
                      final fav = favs.contains(widget.title);
                      return InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () => FavoritesStore.toggle(widget.title),
                        child: Padding(
                          padding: const EdgeInsets.all(7),
                          child: Icon(
                            fav ? Icons.favorite : Icons.favorite_border,
                            size: 18,
                            color: fav ? Colors.red : CustomColors.textMuted,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              Positioned(
                bottom: 10,
                left: 10,
                child: _pill(
                  "$_daysLeft hari lagi",
                  icon: Icons.timer_outlined,
                  bg: urgent ? Colors.red : CustomColors.tertiary,
                  fg: urgent ? Colors.white : CustomColors.primaryDark,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Harga limit",
                  style: TextStyle(fontSize: 10, color: CustomColors.textMuted),
                ),
                Text(
                  widget.price,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: CustomColors.primary,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_rounded,
                      size: 14,
                      color: CustomColors.textMuted,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        widget.location,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          color: CustomColors.textMuted,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
