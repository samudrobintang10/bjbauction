import 'package:bjbauction/utils/color.dart';
import 'package:bjbauction/widgets/button.dart';
import 'package:bjbauction/widgets/formParts.dart';
import 'package:bjbauction/widgets/inputField.dart';
import 'package:flutter/material.dart';

class EditProfile extends StatelessWidget {
  const EditProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.background,
      appBar: AppBar(
        toolbarHeight: 80,
        title: const Text(
          "Edit Informasi Akun",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            FormCard(
              title: "Data Akun",
              icon: Icons.account_circle_outlined,
              children: [
                InputField(
                  label: "Email",
                  initialValue: 'user@demo.com',
                  keyboardType: TextInputType.emailAddress,
                  icon: Icons.email_outlined,
                ),
                InputField(
                  label: "Nomor Telepon",
                  initialValue: '081234567890',
                  keyboardType: TextInputType.phone,
                  icon: Icons.phone_outlined,
                ),
              ],
            ),
            const SizedBox(height: 16),
            FormCard(
              title: "Data Diri",
              icon: Icons.badge_outlined,
              children: [
                InputField(
                  label: "Nomor Induk Kependudukan (NIK)",
                  initialValue: '3273010101990001',
                  keyboardType: TextInputType.number,
                  icon: Icons.badge_outlined,
                ),
                InputField(
                  label: "Nama Lengkap",
                  initialValue: 'David Billy',
                  keyboardType: TextInputType.text,
                  icon: Icons.person_outline,
                ),
                InputField(
                  label: "Tanggal Lahir",
                  initialValue: '1998-05-12',
                  keyboardType: TextInputType.datetime,
                  isDatePicker: true,
                  icon: Icons.calendar_month_outlined,
                ),
                InputField(
                  label: "Jenis Kelamin",
                  initialValue: 'Laki-Laki',
                  keyboardType: TextInputType.none,
                  isDropdown: true,
                  dropdownItems: const ["Laki-Laki", "Perempuan"],
                  icon: Icons.wc_outlined,
                ),
                InputField(
                  label: "Lokasi",
                  initialValue: 'Kota Bandung',
                  keyboardType: TextInputType.text,
                  icon: Icons.location_city_outlined,
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
      bottomNavigationBar: BottomActionBar(
        child: Button(
          text: "Simpan",
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Perubahan disimpan (demo)")),
            );
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
