import 'package:bjbauction/pages/assetFormPage.dart';
import 'package:flutter/material.dart';

class AddAsset extends StatelessWidget {
  const AddAsset({super.key});

  @override
  Widget build(BuildContext context) {
    return const AssetFormPage(
      title: "Tambah Aset",
      subtitle: "Isi data aset lelang baru",
      successMessage: "Aset berhasil ditambahkan (demo)",
    );
  }
}
