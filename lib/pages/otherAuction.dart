import 'package:bjbauction/pages/assetListPage.dart';
import 'package:flutter/material.dart';

class OtherAuction extends StatelessWidget {
  const OtherAuction({super.key});

  @override
  Widget build(BuildContext context) {
    return const AssetListPage(
      title: "Aset Lainnya",
      subtitle: "Jelajahi aset lelang lainnya",
      offset: 3,
    );
  }
}
