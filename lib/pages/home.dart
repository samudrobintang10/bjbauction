import 'dart:async';

import 'package:bjbauction/pages/auction.dart';
import 'package:bjbauction/sections/homeView.dart';
import 'package:bjbauction/utils/color.dart';
import 'package:bjbauction/widgets/quickMenu.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _BannerData {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<Color> colors;

  const _BannerData(this.title, this.subtitle, this.icon, this.colors);
}

class _HomeState extends State<Home> {
  String _name = 'Tamu';

  final PageController _bannerController = PageController(
    viewportFraction: 0.92,
  );
  int _bannerIndex = 0;
  Timer? _bannerTimer;

  static const _banners = [
    _BannerData(
      'Lelang Aset Resmi',
      'Aman, transparan, dan terpercaya\ndi 30+ kota Jawa Barat',
      Icons.verified_rounded,
      [Color(0xff0F3556), Color(0xff1B6CA8)],
    ),
    _BannerData(
      'Properti Harga Terbaik',
      'Tanah, rumah, dan ruko dengan\nharga limit di bawah pasar',
      Icons.home_work_rounded,
      [Color(0xff7A4B00), Color(0xffE0A100)],
    ),
    _BannerData(
      'Kendaraan Siap Pakai',
      'Mobil dan motor hasil lelang\ndengan dokumen lengkap',
      Icons.directions_car_filled_rounded,
      [Color(0xff0B5D4B), Color(0xff1FA37F)],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadName();
    _bannerTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!_bannerController.hasClients) return;
      final next = (_bannerIndex + 1) % _banners.length;
      _bannerController.animateToPage(
        next,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  Future<void> _loadName() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString('email');
    if (prefs.getString('token') != null && email != null && email.isNotEmpty) {
      final base = email.split('@').first;
      if (base.isNotEmpty && mounted) {
        setState(() => _name = base[0].toUpperCase() + base.substring(1));
      }
    }
  }

  void _openCategory(String? category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Auction(initialCategory: category),
      ),
    );
  }

  Widget _header() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 56, 20, 24),
      decoration: const BoxDecoration(
        gradient: CustomColors.headerGradient,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: CustomColors.tertiary, width: 2),
                ),
                alignment: Alignment.center,
                child: Text(
                  _name.substring(0, 1),
                  style: const TextStyle(
                    color: CustomColors.primary,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Selamat datang,",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    Text(
                      _name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
              Stack(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.notifications_none_rounded,
                      color: Colors.white,
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      height: 9,
                      width: 9,
                      decoration: BoxDecoration(
                        color: CustomColors.tertiary,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: CustomColors.primary,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Kolom cari: menekan membuka halaman Aset Lelang
          GestureDetector(
            onTap: () => _openCategory(null),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search_rounded, color: CustomColors.textMuted),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Cari tanah, rumah, mobil, motor...",
                      style: TextStyle(
                        color: CustomColors.textMuted,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  Icon(Icons.tune_rounded, color: CustomColors.primary),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bannerCarousel() {
    return Column(
      children: [
        SizedBox(
          height: 172,
          child: PageView.builder(
            controller: _bannerController,
            itemCount: _banners.length,
            onPageChanged: (i) => setState(() => _bannerIndex = i),
            itemBuilder: (context, i) {
              final b = _banners[i];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: LinearGradient(
                      colors: b.colors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        right: -20,
                        bottom: -24,
                        child: Icon(
                          b.icon,
                          size: 150,
                          color: Colors.white.withOpacity(0.18),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              b.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              b.subtitle,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 12),
                            GestureDetector(
                              onTap: () => _openCategory(null),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 7,
                                ),
                                decoration: BoxDecoration(
                                  color: CustomColors.tertiary,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Text(
                                  "Lihat aset",
                                  style: TextStyle(
                                    color: CustomColors.primaryDark,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _banners.length,
            (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              height: 6,
              width: i == _bannerIndex ? 20 : 6,
              decoration: BoxDecoration(
                color:
                    i == _bannerIndex
                        ? CustomColors.primary
                        : CustomColors.secondary,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _stat(String value, String label, IconData icon) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: CustomColors.primary, size: 22),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: CustomColors.primaryDark,
            ),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, color: CustomColors.textMuted),
          ),
        ],
      ),
    );
  }

  Widget _stats() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: CustomColors.softShadow,
      ),
      child: Row(
        children: [
          _stat("120+", "Aset aktif", Icons.inventory_2_outlined),
          _stat("8", "Lelang hari ini", Icons.gavel_rounded),
          _stat("30+", "Kota", Icons.location_city_rounded),
        ],
      ),
    );
  }

  Widget _title(String text) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
    child: Text(
      text,
      style: const TextStyle(
        fontWeight: FontWeight.w800,
        color: CustomColors.primaryDark,
        fontSize: 17,
      ),
    ),
  );

  Widget _categories() {
    Widget item(IconData icon, String label, Color color) => GestureDetector(
      onTap: () => _openCategory(label),
      child: QuickMenu(icon: icon, text: label, color: color),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          item(Icons.directions_car_rounded, "Kendaraan", CustomColors.primary),
          item(Icons.home_work_rounded, "Properti", const Color(0xffE08A00)),
          item(Icons.devices_rounded, "Elektronik", const Color(0xff1FA37F)),
          item(Icons.apps_rounded, "Lainnya", const Color(0xff7B5CD6)),
        ],
      ),
    );
  }

  Widget _feature(IconData icon, String title, String desc) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: CustomColors.secondary.withOpacity(0.5),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: CustomColors.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  desc,
                  style: const TextStyle(
                    fontSize: 12,
                    color: CustomColors.textMuted,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _whyUs() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: CustomColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Kenapa LelangKu?",
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: CustomColors.primaryDark,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          _feature(
            Icons.verified_user_rounded,
            "Aman & terpercaya",
            "Seluruh aset melalui verifikasi dokumen resmi.",
          ),
          _feature(
            Icons.visibility_rounded,
            "Proses transparan",
            "Jadwal, harga limit, dan lokasi aset terlihat jelas.",
          ),
          _feature(
            Icons.touch_app_rounded,
            "Daftar mudah",
            "Cukup beberapa langkah untuk ikut lelang.",
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.background,
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          _header(),
          const SizedBox(height: 20),
          _bannerCarousel(),
          const SizedBox(height: 24),
          _title("Kategori Aset"),
          _categories(),
          const SizedBox(height: 24),
          _stats(),
          const SizedBox(height: 28),
          const HomeView(),
          const SizedBox(height: 12),
          _whyUs(),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
