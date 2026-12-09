import 'package:bjbauction/main.dart';
import 'package:bjbauction/pages/editprofile.dart';
import 'package:bjbauction/pages/loginScreen.dart';
import 'package:bjbauction/pages/signupscreen.dart';
import 'package:bjbauction/utils/color.dart';
import 'package:bjbauction/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  String? _email;
  bool _loaded = false;

  bool get _loggedIn => _email != null;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _email =
          prefs.getString('token') != null
              ? (prefs.getString('email') ?? 'user@demo.com')
              : null;
      _loaded = true;
    });
  }

  String get _name {
    final base = (_email ?? 'tamu').split('@').first;
    return base.isEmpty ? 'Tamu' : base[0].toUpperCase() + base.substring(1);
  }

  // Fungsi logout: kembali ke Home sebagai tamu
  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const MainScreen(isAdmin: false)),
      (route) => false,
    );
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text("$msg (demo)")));
  }

  void _go(Widget page) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));

  // ---------- potongan UI ----------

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

  Widget _sectionTitle(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 10, top: 4),
    child: Text(
      text,
      style: const TextStyle(
        color: CustomColors.primaryDark,
        fontWeight: FontWeight.w800,
        fontSize: 16,
      ),
    ),
  );

  Widget _menuItem(
    IconData icon,
    String label,
    VoidCallback onTap, {
    Color color = CustomColors.primary,
    String? trailing,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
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
            if (trailing != null)
              Container(
                margin: const EdgeInsets.only(right: 6),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: CustomColors.tertiary,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  trailing,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: CustomColors.primaryDark,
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

  Widget _stat(String value, String label, IconData icon) => Expanded(
    child: Column(
      children: [
        Icon(icon, color: CustomColors.primary),
        const SizedBox(height: 6),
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
          style: const TextStyle(fontSize: 11, color: CustomColors.textMuted),
        ),
      ],
    ),
  );

  Widget _benefit(String text) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        const Icon(
          Icons.check_circle_rounded,
          size: 18,
          color: CustomColors.tertiary,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 13),
          ),
        ),
      ],
    ),
  );

  Widget _header() {
    return Container(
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
            child:
                _loggedIn
                    ? Text(
                      _name.substring(0, 1),
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: CustomColors.primary,
                      ),
                    )
                    : const Icon(
                      Icons.person_outline,
                      size: 34,
                      color: CustomColors.primary,
                    ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _loggedIn ? _name : "Halo, Tamu",
                  style: const TextStyle(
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
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _loggedIn ? _email! : "Belum masuk akun",
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _guestPromo() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xff0F3556), Color(0xff1B6CA8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: CustomColors.softShadow,
      ),
      child: Stack(
        children: [
          Positioned(
            right: -10,
            top: -10,
            child: Icon(
              Icons.gavel_rounded,
              size: 110,
              color: Colors.white.withOpacity(0.12),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Gabung LelangKu",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "Nikmati semua fitur setelah masuk:",
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
              const SizedBox(height: 12),
              _benefit("Ikut lelang aset secara online"),
              _benefit("Simpan aset favoritmu"),
              _benefit("Dapat pengingat jadwal lelang"),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: CustomColors.tertiary,
                        foregroundColor: CustomColors.primaryDark,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () => _go(const LoginScreen()),
                      child: const Text(
                        "Masuk",
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white54),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () => _go(SignUpScreen()),
                      child: const Text(
                        "Daftar",
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _contactCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Butuh bantuan?",
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
          ),
          const SizedBox(height: 4),
          const Text(
            "Tim kami siap membantu setiap hari kerja, 08.00 - 17.00 WIB.",
            style: TextStyle(
              fontSize: 12,
              color: CustomColors.textMuted,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _contactButton(
                  Icons.call_rounded,
                  "Telepon",
                  const Color(0xff1FA37F),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _contactButton(
                  Icons.chat_rounded,
                  "WhatsApp",
                  const Color(0xff25A244),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _contactButton(
                  Icons.mail_rounded,
                  "Email",
                  CustomColors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _contactButton(IconData icon, String label, Color color) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => _toast("Hubungi via $label"),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      backgroundColor: CustomColors.background,
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          _header(),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_loggedIn)
                  _card(
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    child: Row(
                      children: [
                        _stat("3", "Favorit", Icons.favorite_rounded),
                        _stat("2", "Lelang diikuti", Icons.gavel_rounded),
                        _stat("1", "Menang", Icons.emoji_events_rounded),
                      ],
                    ),
                  )
                else
                  _guestPromo(),
                const SizedBox(height: 24),
                _sectionTitle("Aktivitas"),
                _card(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: Column(
                    children: [
                      _menuItem(
                        Icons.gavel_rounded,
                        "Lelang Saya",
                        () => _toast("Lelang Saya"),
                        color: const Color(0xff7B5CD6),
                      ),
                      _menuItem(
                        Icons.favorite_rounded,
                        "Aset Favorit",
                        () => _toast("Aset Favorit"),
                        color: Colors.red,
                      ),
                      _menuItem(
                        Icons.notifications_rounded,
                        "Notifikasi",
                        () => _toast("Notifikasi"),
                        color: const Color(0xffE08A00),
                        trailing: "2",
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _sectionTitle("Pengaturan"),
                _card(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: Column(
                    children: [
                      if (_loggedIn)
                        _menuItem(
                          Icons.edit_rounded,
                          "Edit Informasi Akun",
                          () => _go(const EditProfile()),
                        ),
                      _menuItem(
                        Icons.help_outline_rounded,
                        "Pusat Bantuan",
                        () => _toast("Pusat Bantuan"),
                        color: const Color(0xff1FA37F),
                      ),
                      _menuItem(
                        Icons.description_outlined,
                        "Syarat & Ketentuan",
                        () => _toast("Syarat & Ketentuan"),
                        color: CustomColors.textMuted,
                      ),
                      _menuItem(
                        Icons.info_outline_rounded,
                        "Tentang Aplikasi",
                        () => showAboutDialog(
                          context: context,
                          applicationName: "LelangKu",
                          applicationVersion: "1.0.0 demo",
                          children: const [
                            Text(
                              "Project contoh. Semua data adalah data palsu.",
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _contactCard(),
                if (_loggedIn) ...[
                  const SizedBox(height: 24),
                  Button(text: "Keluar", onPressed: _logout),
                ],
                const SizedBox(height: 20),
                const Center(
                  child: Text(
                    "LelangKu v1.0.0 (demo)",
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
