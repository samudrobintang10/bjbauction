import 'package:bjbauction/pages/assetFormPage.dart';
import 'package:flutter/material.dart';

class UpdateAsset extends StatelessWidget {
  const UpdateAsset({super.key});

  @override
  Widget build(BuildContext context) {
    return const AssetFormPage(
      title: "Ubah Aset",
      subtitle: "Perbarui data aset lelang",
      successMessage: "Aset berhasil diperbarui (demo)",
      initial: {
        'name': 'Tanah Pekarangan 500 m²',
        'category': 'Properti',
        'price': '230000000',
        'description': 'Tanah kosong siap bangun, sertifikat SHM.',
        'start': '2025-06-15',
        'end': '2025-06-20',
        'address': 'Jl. Raya Soreang No. 12',
        'city': 'Kab. Bandung',
      },
    );
  }
}
