import 'package:bjbauction/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:bjbauction/utils/color.dart';
import 'package:bjbauction/utils/dummy_data.dart';
import 'package:bjbauction/utils/favorites.dart';

class DetailAuction extends StatefulWidget {
  final String category;
  final String title;
  final String price;
  final String location;

  const DetailAuction({
    super.key,
    this.category = "Properti",
    this.title = "Tanah Pekarangan 500 m²",
    this.price = "Rp 230.000.000",
    this.location = "Kabupaten Bandung",
  });

  @override
  State<DetailAuction> createState() => _DetailAuctionState();
}

class _DetailAuctionState extends State<DetailAuction> {
  int _tab = 0;

  // Konfirmasi pendaftaran lelang (demo)
  void _register() {
    bool agreed = false;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder:
          (sheetContext) => StatefulBuilder(
            builder:
                (context, setSheet) => Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                  child: SafeArea(
                    top: false,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            height: 4,
                            width: 40,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          "Daftar Lelang",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 14),
                        _infoRow(Icons.sell_outlined, "Aset", widget.title),
                        _infoRow(
                          Icons.payments_outlined,
                          "Uang jaminan",
                          "Rp 25.000.000",
                        ),
                        _infoRow(
                          Icons.event_outlined,
                          "Jadwal",
                          "20 Juni 2025, 10.00 WIB",
                        ),
                        CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.leading,
                          value: agreed,
                          activeColor: CustomColors.primary,
                          onChanged: (v) => setSheet(() => agreed = v ?? false),
                          title: const Text(
                            "Saya menyetujui syarat dan ketentuan lelang.",
                            style: TextStyle(fontSize: 13),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Button(
                          text: "Konfirmasi Pendaftaran",
                          onPressed:
                              agreed
                                  ? () {
                                    Navigator.pop(sheetContext);
                                    _toast(
                                      "Berhasil terdaftar di lelang (demo)",
                                    );
                                  }
                                  : null,
                        ),
                      ],
                    ),
                  ),
                ),
          ),
    );
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg)));
  }

  Widget _circleButton(IconData icon, VoidCallback onTap, {Color? color}) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 3,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(icon, color: color ?? CustomColors.primaryDark),
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: CustomColors.secondary.withOpacity(0.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: CustomColors.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: CustomColors.textMuted,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tabButton(String label, int index) {
    final selected = _tab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _tab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? CustomColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: selected ? Colors.white : CustomColors.textMuted,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _detailTab() {
    return Column(
      key: const ValueKey('detail'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _infoRow(Icons.sell_outlined, "Harga limit", widget.price),
        _infoRow(Icons.category_outlined, "Kategori", widget.category),
        _infoRow(Icons.location_on_outlined, "Lokasi", widget.location),
        const Divider(height: 28),
        const Text(
          "Deskripsi",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        const Text(
          "Aset hasil lelang dengan kondisi sesuai data pada saat survei. "
          "Dokumen kepemilikan lengkap dan dapat dilihat langsung di lokasi. "
          "Ini adalah data contoh untuk keperluan demo.",
          style: TextStyle(
            fontSize: 13,
            height: 1.6,
            color: CustomColors.textMuted,
          ),
        ),
      ],
    );
  }

  Widget _scheduleTab() {
    return Column(
      key: const ValueKey('schedule'),
      children: [
        _infoRow(Icons.event_outlined, "Tanggal lelang", "20 Juni 2025"),
        _infoRow(Icons.schedule_outlined, "Waktu", "10.00 - 12.00 WIB"),
        _infoRow(
          Icons.place_outlined,
          "Tempat",
          "Kantor Lelang, ${widget.location}",
        ),
        _infoRow(Icons.payments_outlined, "Uang jaminan", "Rp 25.000.000"),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Image.asset(
                  imageForTitle(widget.title),
                  width: double.infinity,
                  height: 300,
                  fit: BoxFit.cover,
                  // Foto belum ditaruh: pakai gambar contoh.
                  errorBuilder:
                      (_, __, ___) => Image.asset(
                        fallbackAssetImage,
                        width: double.infinity,
                        height: 300,
                        fit: BoxFit.cover,
                      ),
                ),
                Positioned(
                  top: 44,
                  left: 16,
                  child: _circleButton(
                    Icons.arrow_back_rounded,
                    () => Navigator.pop(context),
                  ),
                ),
                Positioned(
                  top: 44,
                  right: 16,
                  child: ValueListenableBuilder<Set<String>>(
                    valueListenable: FavoritesStore.favorites,
                    builder: (context, favs, _) {
                      final fav = favs.contains(widget.title);
                      return _circleButton(
                        fav ? Icons.favorite : Icons.favorite_border,
                        () => FavoritesStore.toggle(widget.title),
                        color: fav ? Colors.red : null,
                      );
                    },
                  ),
                ),
              ],
            ),
            Transform.translate(
              offset: const Offset(0, -28),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                decoration: const BoxDecoration(
                  color: CustomColors.background,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: CustomColors.secondary.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        widget.category,
                        style: const TextStyle(
                          color: CustomColors.primaryDark,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.price,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: CustomColors.primary,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          _tabButton("Detail", 0),
                          _tabButton("Jadwal", 1),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: CustomColors.softShadow,
                      ),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: _tab == 0 ? _detailTab() : _scheduleTab(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Button(
            text: _tab == 0 ? "Daftar Lelang" : "Lihat Google Map",
            onPressed:
                () => _tab == 0 ? _register() : _toast("Membuka peta (demo)"),
          ),
        ),
      ),
    );
  }
}
