import 'package:bjbauction/main.dart';
import 'package:bjbauction/utils/color.dart';
import 'package:bjbauction/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:bjbauction/pages/signupscreen.dart';
import 'package:bjbauction/services/auth_service.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _showPassword = false;
  bool _isError = false;
  String _errorMessage = '';
  bool _isLoading = false;

  // Initialize auth service
  final AuthService _authService = AuthService();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Mengisi form dengan akun demo (login demo menerima password apa saja)
  void _fillDemo(String email, String password) {
    setState(() {
      _emailController.text = email;
      _passwordController.text = password;
      _isError = false;
    });
  }

  Widget _demoTile({
    required IconData icon,
    required Color color,
    required String role,
    required String email,
    required String password,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => _fillDemo(email, password),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.25)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 20, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    role,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: color,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    "$email  |  $password",
                    style: const TextStyle(
                      fontSize: 12,
                      color: CustomColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.touch_app_outlined, size: 18, color: color),
          ],
        ),
      ),
    );
  }

  Widget _demoAccounts() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: CustomColors.softShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  size: 18,
                  color: CustomColors.primary,
                ),
                SizedBox(width: 8),
                Text(
                  "Akun Demo",
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: 4),
            const Text(
              "Ini hanya demo. Ketuk salah satu akun di bawah untuk mengisi form otomatis.",
              style: TextStyle(
                fontSize: 12,
                color: CustomColors.textMuted,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),
            _demoTile(
              icon: Icons.person_rounded,
              color: CustomColors.primary,
              role: "User",
              email: "user@demo.com",
              password: "user123",
            ),
            const SizedBox(height: 10),
            _demoTile(
              icon: Icons.admin_panel_settings_rounded,
              color: const Color(0xff7B5CD6),
              role: "Admin",
              email: "admin@demo.com",
              password: "admin123",
            ),
            const SizedBox(height: 10),
            const Text(
              "Email apa pun dengan '@' juga bisa. Email yang mengandung kata \"admin\" masuk sebagai admin.",
              style: TextStyle(
                fontSize: 11,
                color: CustomColors.textMuted,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.background,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 72, 24, 40),
              decoration: const BoxDecoration(
                gradient: CustomColors.headerGradient,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(36),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        fontFamily: "PlusJakartaSans",
                      ),
                      children: [
                        TextSpan(
                          text: 'Lelang',
                          style: TextStyle(color: Colors.white),
                        ),
                        TextSpan(
                          text: 'Ku',
                          style: TextStyle(color: CustomColors.tertiary),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  const Text(
                    'Masuk',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Hai! Selamat datang kembali.\nTemukan aset pilihanmu bersama kami.',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: CustomColors.softShadow,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _label('Email'),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        hintText: 'Masukkan email',
                        prefixIcon: Icon(
                          Icons.email_outlined,
                          color: CustomColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    _label('Password'),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: !_showPassword,
                      onFieldSubmitted: (_) => _validateAndLogin(),
                      decoration: InputDecoration(
                        hintText: 'Masukkan password',
                        prefixIcon: const Icon(
                          Icons.lock_outline,
                          color: CustomColors.primary,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _showPassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: Colors.grey,
                          ),
                          onPressed:
                              () => setState(
                                () => _showPassword = !_showPassword,
                              ),
                        ),
                      ),
                    ),
                    if (_isError)
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.error_outline,
                              color: Colors.red,
                              size: 16,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                _errorMessage,
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 28),
                    _isLoading
                        ? const Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 8),
                            child: CircularProgressIndicator(strokeWidth: 3),
                          ),
                        )
                        : Button(text: 'Masuk', onPressed: _validateAndLogin),
                  ],
                ),
              ),
            ),
            _demoAccounts(),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Belum memiliki akun? ',
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignUpScreen()),
                    );
                  },
                  child: const Text(
                    'Daftar Akun',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: CustomColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  void _validateAndLogin() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      setState(() {
        _isError = true;
        _errorMessage = 'Email dan password tidak boleh kosong';
      });
      return;
    }

    if (!_emailController.text.contains('@')) {
      setState(() {
        _isError = true;
        _errorMessage = 'Email tidak valid';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _isError = false;
    });

    // Call API login
    final result = await _authService.login(
      _emailController.text.trim(),
      _passwordController.text,
    );

    if (!mounted) return;
    setState(() {
      _isLoading = false;
    });

    if (result['success'] && result['data'] != null) {
      String token = result['data']['access_token'];

      // Decode token to get role
      Map<String, dynamic> decodedToken = JwtDecoder.decode(token);
      String role = decodedToken['role']; // Extract role from JWT

      // Save token and role in SharedPreferences
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', token);
      await prefs.setString('role', role);
      await prefs.setString('email', _emailController.text.trim());

      if (!mounted) return;
      // Navigate to MainScreen with role
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder:
              (context) => MainScreen(isAdmin: role == "admin" ? true : false),
        ),
        (route) => false, // Removes previous routes (LoginScreen)
      );
    } else {
      setState(() {
        _isError = true;
        _errorMessage = result['message'] ?? 'Login gagal';
      });
    }
  }
}
