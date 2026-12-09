import 'package:flutter/material.dart';
import 'package:bjbauction/services/auth_service.dart';
import 'package:bjbauction/pages/loginScreen.dart';
import 'package:bjbauction/utils/color.dart';
import 'package:bjbauction/widgets/button.dart';
import 'package:intl/intl.dart';

class SurveyFormScreen2 extends StatefulWidget {
  final String email;
  final String password;

  const SurveyFormScreen2({
    super.key,
    required this.email,
    required this.password,
  });

  @override
  State<SurveyFormScreen2> createState() => _SurveyFormScreen2State();
}

class _SurveyFormScreen2State extends State<SurveyFormScreen2> {
  final _nikController = TextEditingController();
  final _namaController = TextEditingController();
  final _tanggalLahirController = TextEditingController();
  final _teleponController = TextEditingController();
  String? _selectedJenisKelamin;
  String? _selectedLokasi;
  bool _isLoading = false;
  bool _isError = false;
  String _errorMessage = '';

  final AuthService _authService = AuthService();

  final List<String> jenisKelaminList = ['Laki-Laki', 'Perempuan'];
  final List<String> lokasiList = [
    'Kota Bandung',
    'Jakarta',
    'Surabaya',
    'Yogyakarta',
  ];

  @override
  void dispose() {
    _nikController.dispose();
    _namaController.dispose();
    _tanggalLahirController.dispose();
    _teleponController.dispose();
    super.dispose();
  }

  // Map UI values to API values
  String _mapGender(String uiGender) {
    return uiGender == 'Laki-Laki' ? 'male' : 'female';
  }

  String _mapCity(String uiCity) {
    final cityMap = {
      'Kota Bandung': 'bandung',
      'Jakarta': 'jakarta',
      'Surabaya': 'surabaya',
      'Yogyakarta': 'yogyakarta',
    };
    return cityMap[uiCity] ?? uiCity.toLowerCase();
  }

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
              padding: const EdgeInsets.fromLTRB(8, 48, 24, 36),
              decoration: const BoxDecoration(
                gradient: CustomColors.headerGradient,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(36),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: Colors.white,
                    ),
                    onPressed: () => Navigator.maybePop(context),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 16, top: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Data Diri',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Isilah data diri dengan benar dan lengkap.',
                          style: TextStyle(fontSize: 14, color: Colors.white70),
                        ),
                      ],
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
                    _buildLabelText('NIK'),
                    _buildTextField(
                      _nikController,
                      'Masukkan NIK',
                      TextInputType.number,
                      Icons.badge_outlined,
                    ),
                    const SizedBox(height: 16),
                    _buildLabelText('Nama Lengkap'),
                    _buildTextField(
                      _namaController,
                      'Masukkan nama lengkap',
                      TextInputType.text,
                      Icons.person_outline,
                    ),
                    const SizedBox(height: 16),
                    _buildLabelText('Tanggal Lahir'),
                    GestureDetector(
                      onTap: () => _selectDate(context),
                      child: AbsorbPointer(
                        child: _buildTextField(
                          _tanggalLahirController,
                          'YYYY-MM-DD',
                          TextInputType.text,
                          Icons.calendar_month_outlined,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildLabelText('Jenis Kelamin'),
                    _buildDropdown(
                      value: _selectedJenisKelamin,
                      hint: 'Pilih jenis kelamin',
                      icon: Icons.wc_outlined,
                      items: jenisKelaminList,
                      onChanged:
                          (v) => setState(() => _selectedJenisKelamin = v),
                    ),
                    const SizedBox(height: 16),
                    _buildLabelText('Lokasi'),
                    _buildDropdown(
                      value: _selectedLokasi,
                      hint: 'Pilih lokasi',
                      icon: Icons.location_city_outlined,
                      items: lokasiList,
                      onChanged: (v) => setState(() => _selectedLokasi = v),
                    ),
                    const SizedBox(height: 16),
                    _buildLabelText('Nomor Telepon'),
                    _buildTextField(
                      _teleponController,
                      'Masukkan nomor telepon',
                      TextInputType.phone,
                      Icons.phone_outlined,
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
                          child: CircularProgressIndicator(strokeWidth: 3),
                        )
                        : Button(
                          text: 'Simpan',
                          onPressed: _validateAndRegister,
                        ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildLabelText(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        label,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
      ),
    );
  }

  // Border dan warna isian mengikuti inputDecorationTheme di main.dart
  Widget _buildTextField(
    TextEditingController controller,
    String hintText,
    TextInputType keyboardType,
    IconData icon,
  ) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: Icon(icon, color: CustomColors.primary),
      ),
    );
  }

  Widget _buildDropdown({
    required String? value,
    required String hint,
    required IconData icon,
    required List<String> items,
    required void Function(String?) onChanged,
  }) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      isExpanded: true,
      hint: Text(hint),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: CustomColors.primary),
      ),
      onChanged: onChanged,
      items:
          items
              .map((v) => DropdownMenuItem<String>(value: v, child: Text(v)))
              .toList(),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        // Format date as YYYY-MM-DD for API
        _tanggalLahirController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  void _validateAndRegister() async {
    setState(() {
      _isError = false;
      _errorMessage = '';
    });

    if (_nikController.text.isEmpty ||
        _namaController.text.isEmpty ||
        _tanggalLahirController.text.isEmpty ||
        _selectedJenisKelamin == null ||
        _selectedLokasi == null ||
        _teleponController.text.isEmpty) {
      setState(() {
        _isError = true;
        _errorMessage = 'Semua field harus diisi';
      });
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final result = await _authService.register(
        email: widget.email,
        password: widget.password,
        name: _namaController.text.trim(),
        phoneNumber: _teleponController.text.trim(),
        nik: _nikController.text.trim(),
        dateOfBirth: _tanggalLahirController.text,
        gender: _mapGender(_selectedJenisKelamin!),
        city: _mapCity(_selectedLokasi!),
      );

      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });

      if (result['success']) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Registrasi berhasil, silakan masuk'),
            backgroundColor: CustomColors.primary,
          ),
        );

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
          (route) => false,
        );
      } else {
        setState(() {
          _isError = true;
          _errorMessage = result['message'];
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _isError = true;
        _errorMessage = 'Terjadi kesalahan. Silakan coba lagi.';
      });
    }
  }
}
