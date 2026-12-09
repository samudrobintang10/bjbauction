import 'package:bjbauction/widgets/button.dart';
import 'package:bjbauction/widgets/formParts.dart';
import 'package:bjbauction/widgets/inputField.dart';
import 'package:flutter/material.dart';
import 'package:bjbauction/utils/color.dart';

class FilterAuction extends StatefulWidget {
  const FilterAuction({super.key});

  @override
  State<FilterAuction> createState() => _FilterAuctionState();
}

class _FilterAuctionState extends State<FilterAuction> {
  String? selectedCategory;
  String? selectedLocation;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.background,
      appBar: AppBar(
        toolbarHeight: 80,
        title: const Text(
          "Filter Aset",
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
              title: "Saring Aset",
              icon: Icons.tune_rounded,
              children: [
                InputField(
                  label: "Kategori Aset",
                  keyboardType: TextInputType.none,
                  isDropdown: true,
                  dropdownItems: const [
                    "Kendaraan",
                    "Properti",
                    "Elektronik",
                    "Lainnya",
                  ],
                  icon: Icons.category_outlined,
                  onChanged:
                      (value) => setState(() => selectedCategory = value),
                ),
                InputField(
                  label: "Lokasi Aset",
                  keyboardType: TextInputType.none,
                  isDropdown: true,
                  dropdownItems: const ["Bandung", "Bekasi"],
                  icon: Icons.location_city_outlined,
                  onChanged:
                      (value) => setState(() => selectedLocation = value),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomActionBar(
        child: Button(
          text: "Cari",
          onPressed: () {
            Navigator.pop(context, {
              "category": selectedCategory,
              "location": selectedLocation,
            });
          },
        ),
      ),
    );
  }
}
