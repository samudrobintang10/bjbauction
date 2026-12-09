import 'package:bjbauction/pages/detailAuction.dart';
import 'package:bjbauction/pages/otherAuction.dart';
import 'package:bjbauction/pages/scheduleAuction.dart';
import 'package:bjbauction/utils/color.dart';
import 'package:bjbauction/utils/dummy_data.dart';
import 'package:bjbauction/widgets/homeCard.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  Widget _section(
    BuildContext context, {
    required String title,
    required Widget seeAll,
    required List<DummyAsset> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: CustomColors.primaryDark,
                    fontSize: 17,
                  ),
                ),
              ),
              GestureDetector(
                onTap:
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => seeAll),
                    ),
                child: const Text(
                  "Lihat Semua",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: CustomColors.primary,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 310,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              final a = items[index];
              return SizedBox(
                width: 240,
                child: GestureDetector(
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
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _section(
          context,
          title: "Jadwal Lelang Terdekat",
          seeAll: const ScheduleAuction(),
          items: dummyAssets,
        ),
        const SizedBox(height: 12),
        _section(
          context,
          title: "Aset Lainnya",
          seeAll: const OtherAuction(),
          items: [...dummyAssets.skip(3), ...dummyAssets.take(3)],
        ),
      ],
    );
  }
}
