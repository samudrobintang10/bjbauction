import 'package:bjbauction/pages/assetListPage.dart';
import 'package:flutter/material.dart';

class ScheduleAuction extends StatelessWidget {
  const ScheduleAuction({super.key});

  @override
  Widget build(BuildContext context) {
    return const AssetListPage(
      title: "Jadwal Lelang Terdekat",
      subtitle: "Lelang yang akan segera dimulai",
    );
  }
}
