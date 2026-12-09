import 'package:bjbauction/utils/color.dart';
import 'package:bjbauction/widgets/button.dart';
import 'package:bjbauction/widgets/formParts.dart';
import 'package:bjbauction/widgets/inputField.dart';
import 'package:flutter/material.dart';

/// Form aset yang dipakai bersama oleh halaman Tambah dan Ubah Aset.
class AssetFormPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final String successMessage;
  final Map<String, String> initial;

  const AssetFormPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.successMessage,
    this.initial = const {},
  });

  void _save(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(successMessage)),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.background,
      appBar: AppBar(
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
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            FormCard(
              title: "Informasi Aset",
              icon: Icons.inventory_2_outlined,
              children: [
                InputField(
                  label: "Nama Aset",
                  keyboardType: TextInputType.text,
                  icon: Icons.sell_outlined,
                  initialValue: initial['name'],
                ),
                InputField(
                  label: "Kategori Aset",
                  keyboardType: TextInputType.none,
                  isDropdown: true,
                  dropdownItems: const [
                    "Properti",
                    "Kendaraan",
                    "Elektronik",
                    "Lainnya",
                  ],
                  icon: Icons.category_outlined,
                  initialValue: initial['category'],
                ),
                InputField(
                  label: "Harga Limit (Rp)",
                  keyboardType: TextInputType.number,
                  icon: Icons.payments_outlined,
                  initialValue: initial['price'],
                ),
                InputField(
                  label: "Deskripsi Aset",
                  keyboardType: TextInputType.multiline,
                  icon: Icons.description_outlined,
                  maxLines: 4,
                  initialValue: initial['description'],
                ),
              ],
            ),
            const SizedBox(height: 16),
            FormCard(
              title: "Foto Aset",
              icon: Icons.photo_camera_outlined,
              children: [
                InputField(
                  label: "Gambar Aset",
                  keyboardType: TextInputType.text,
                  icon: Icons.upload_file,
                  isImagePicker: true,
                ),
              ],
            ),
            const SizedBox(height: 16),
            FormCard(
              title: "Jadwal Lelang",
              icon: Icons.event_outlined,
              children: [
                InputField(
                  label: "Tanggal Mulai Lelang",
                  keyboardType: TextInputType.datetime,
                  isDatePicker: true,
                  icon: Icons.calendar_month_outlined,
                  initialValue: initial['start'],
                ),
                InputField(
                  label: "Tanggal Berakhir Lelang",
                  keyboardType: TextInputType.datetime,
                  isDatePicker: true,
                  icon: Icons.event_available_outlined,
                  initialValue: initial['end'],
                ),
              ],
            ),
            const SizedBox(height: 16),
            FormCard(
              title: "Lokasi",
              icon: Icons.location_on_outlined,
              children: [
                InputField(
                  label: "Alamat Aset",
                  keyboardType: TextInputType.text,
                  icon: Icons.place_outlined,
                  initialValue: initial['address'],
                ),
                InputField(
                  label: "Kota",
                  keyboardType: TextInputType.text,
                  icon: Icons.location_city_outlined,
                  initialValue: initial['city'],
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
      bottomNavigationBar: BottomActionBar(
        child: Button(text: "Simpan", onPressed: () => _save(context)),
      ),
    );
  }
}
