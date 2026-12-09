import 'package:bjbauction/main.dart';
import 'package:bjbauction/utils/color.dart';
import 'package:bjbauction/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileAdmin extends StatelessWidget {
  const ProfileAdmin({super.key});

  // Fungsi logout: kembali ke Home sebagai tamu
  Future<void> _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (!context.mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const MainScreen(isAdmin: false)),
      (route) => false,
    );
  }

  void _toast(BuildContext context, String msg) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text("$msg (demo)")));
  }

  Widget _card({required Widget child, EdgeInsets? padding}) => Container(
    width: double.infinity,
    padding: padding ?? const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: CustomColors.softShadow,
    ),
    child: child,
  );

  Widget _stat(String value, String label, IconData icon, Color color) {
    return Expanded(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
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

  Widget _menuItem(
    BuildContext context,
    IconData icon,
    String label,
    Color color,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => _toast(context, label),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 20, color: color),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: CustomColors.textMuted,
            ),
          ],
        ),
      ),
    );
  }

  Widget _activity(String text, String time, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: color.withOpacity(0.12),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
          Text(
            time,
            style: const TextStyle(fontSize: 11, color: CustomColors.textMuted),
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
          Container(
            padding: const EdgeInsets.fromLTRB(20, 64, 20, 36),
            decoration: const BoxDecoration(
              gradient: CustomColors.headerGradient,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
            ),
            child: Row(
              children: [
                Container(
                  height: 68,
                  width: 68,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: CustomColors.tertiary, width: 3),
                  ),
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.admin_panel_settings_rounded,
                    size: 34,
                    color: CustomColors.primary,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Administrator",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 22,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: CustomColors.tertiary,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          "Admin LelangKu",
                          style: TextStyle(
                            color: CustomColors.primaryDark,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _card(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  child: Row(
                    children: [
                      _stat(
                        "7",
                        "Aset aktif",
                        Icons.inventory_2_rounded,
                        CustomColors.primary,
                      ),
                      _stat(
                        "3",
                        "Lelang berjalan",
                        Icons.gavel_rounded,
                        const Color(0xffE08A00),
                      ),
                      _stat(
                        "24",
                        "Peserta",
                        Icons.groups_rounded,
                        const Color(0xff1FA37F),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  "Aktivitas Terbaru",
                  style: TextStyle(
                    color: CustomColors.primaryDark,
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 10),
                _card(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Column(
                    children: [
                      _activity(
                        "Peserta baru mendaftar lelang",
                        "5 mnt",
                        Icons.person_add_alt_1_rounded,
                        const Color(0xff1FA37F),
                      ),
                      _activity(
                        "Aset Ruko 2 Lantai ditambahkan",
                        "1 jam",
                        Icons.add_business_rounded,
                        CustomColors.primary,
                      ),
                      _activity(
                        "Lelang Avanza 2018 dimulai",
                        "Kemarin",
                        Icons.gavel_rounded,
                        const Color(0xffE08A00),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  "Pengaturan",
                  style: TextStyle(
                    color: CustomColors.primaryDark,
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 10),
                _card(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: Column(
                    children: [
                      _menuItem(
                        context,
                        Icons.manage_accounts_rounded,
                        "Kelola Pengguna",
                        const Color(0xff7B5CD6),
                      ),
                      _menuItem(
                        context,
                        Icons.bar_chart_rounded,
                        "Laporan Lelang",
                        CustomColors.primary,
                      ),
                      _menuItem(
                        context,
                        Icons.settings_rounded,
                        "Pengaturan Aplikasi",
                        CustomColors.textMuted,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Button(text: "Keluar", onPressed: () => _logout(context)),
                const SizedBox(height: 16),
                const Center(
                  child: Text(
                    "LelangKu Admin v1.0.0 (demo)",
                    style: TextStyle(
                      fontSize: 11,
                      color: CustomColors.textMuted,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
