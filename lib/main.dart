import 'package:bjbauction/pages/homeAdmin.dart';
import 'package:bjbauction/pages/profileAdmin.dart';
import 'package:flutter/material.dart';
import 'package:bjbauction/pages/auction.dart';
import 'package:bjbauction/pages/home.dart';
import 'package:bjbauction/pages/profile.dart';
import 'package:bjbauction/pages/wishlist.dart';
import 'package:bjbauction/pages/splashscreen.dart';
import 'package:bjbauction/utils/color.dart';
import 'package:bjbauction/utils/favorites.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FavoritesStore.load();
  runApp(const LelangKuApp());
}

class LelangKuApp extends StatelessWidget {
  const LelangKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LelangKu',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: "PlusJakartaSans",
        colorScheme: ColorScheme.fromSeed(
          seedColor: CustomColors.primary,
          primary: CustomColors.primary,
          secondary: const Color(0xFFFFCB05),
        ),
        scaffoldBackgroundColor: CustomColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: CustomColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: false,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.blueGrey.shade100),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.blueGrey.shade100),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: CustomColors.primary,
              width: 1.6,
            ),
          ),
        ),
        snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      // Batasi lebar di layar besar (web/desktop) agar tampilan tetap seperti HP.
      builder:
          (context, child) => Container(
            color: Colors.grey.shade300,
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: child,
            ),
          ),
      home: SplashScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  final bool isAdmin;

  const MainScreen({super.key, required this.isAdmin});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // Gunakan getter agar halaman selalu dibuat ulang saat build()
  List<Widget> get _pages =>
      widget.isAdmin
          ? [const HomeAdmin(), const ProfileAdmin()]
          : [const Home(), const Auction(), const Wishlist(), const Profile()];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages, // Setiap build, ini akan dipanggil ulang
      ),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          backgroundColor: Colors.white,
          elevation: 12,
          height: 68,
          indicatorColor: CustomColors.secondary.withOpacity(0.7),
          labelTextStyle: WidgetStateProperty.resolveWith(
            (states) => TextStyle(
              fontSize: 12,
              fontWeight:
                  states.contains(WidgetState.selected)
                      ? FontWeight.w700
                      : FontWeight.w500,
              color:
                  states.contains(WidgetState.selected)
                      ? CustomColors.primary
                      : CustomColors.textMuted,
            ),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: _onItemTapped,
          destinations:
              widget.isAdmin
                  ? const [
                    NavigationDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(
                        Icons.home_rounded,
                        color: CustomColors.primary,
                      ),
                      label: 'Home',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.person_outline),
                      selectedIcon: Icon(
                        Icons.person_rounded,
                        color: CustomColors.primary,
                      ),
                      label: 'Akun',
                    ),
                  ]
                  : const [
                    NavigationDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(
                        Icons.home_rounded,
                        color: CustomColors.primary,
                      ),
                      label: 'Home',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.category_outlined),
                      selectedIcon: Icon(
                        Icons.category_rounded,
                        color: CustomColors.primary,
                      ),
                      label: 'Aset',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.favorite_border),
                      selectedIcon: Icon(
                        Icons.favorite_rounded,
                        color: CustomColors.primary,
                      ),
                      label: 'Favorite',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.person_outline),
                      selectedIcon: Icon(
                        Icons.person_rounded,
                        color: CustomColors.primary,
                      ),
                      label: 'Akun',
                    ),
                  ],
        ),
      ),
    );
  }
}
