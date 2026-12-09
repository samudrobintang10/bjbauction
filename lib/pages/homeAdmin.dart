import 'dart:convert';
import 'package:bjbauction/pages/addAsset.dart';
import 'package:bjbauction/pages/updateAsset.dart';
import 'package:bjbauction/services/api_config.dart';
import 'package:bjbauction/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class HomeAdmin extends StatefulWidget {
  const HomeAdmin({super.key});

  @override
  State<HomeAdmin> createState() => _HomeAdminState();
}

class _HomeAdminState extends State<HomeAdmin> {
  bool _isLoading = false;
  List<dynamic> _assets = [];
  String _filter = 'Semua';
  String _query = '';

  static const _filters = ['Semua', 'Properti', 'Kendaraan', 'Elektronik'];

  Future<void> fetchData() async {
    setState(() {
      _isLoading = true;
    });

    if (ApiConfig.useMock) {
      await Future.delayed(const Duration(milliseconds: 300));
      if (!mounted) return;
      setState(() {
        _assets = [
          {
            'name': 'Tanah Pekarangan 500 m²',
            'category': 'properti',
            'price': 'Rp 230.000.000',
          },
          {
            'name': 'Toyota Avanza 2018',
            'category': 'kendaraan',
            'price': 'Rp 120.000.000',
          },
          {
            'name': 'Laptop Lenovo ThinkPad',
            'category': 'elektronik',
            'price': 'Rp 6.500.000',
          },
          {
            'name': 'Rumah Subsidi Tipe 36',
            'category': 'properti',
            'price': 'Rp 300.000.000',
          },
          {
            'name': 'Honda Vario 150',
            'category': 'kendaraan',
            'price': 'Rp 14.500.000',
          },
          {
            'name': 'Ruko 2 Lantai',
            'category': 'properti',
            'price': 'Rp 850.000.000',
          },
          {
            'name': 'Suzuki Ertiga 2017',
            'category': 'kendaraan',
            'price': 'Rp 135.000.000',
          },
        ];
        _isLoading = false;
      });
      return;
    }

    final url = Uri.parse('${ApiConfig.baseUrl}/assets');
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      final response = await http.get(
        url,
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          _assets = data['data'];
        });
      } else {
        setState(() {
          _assets = [];
        });
      }
    } catch (e) {
      setState(() {
        _assets = [];
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  int _count(String category) =>
      _assets
          .where((a) => a['category'].toString().toLowerCase() == category)
          .length;

  List<dynamic> get _visible =>
      _assets.where((a) {
        final cat = capitalize(a['category'].toString());
        final okCat = _filter == 'Semua' || cat == _filter;
        final okQuery =
            _query.isEmpty ||
            a['name'].toString().toLowerCase().contains(_query.toLowerCase());
        return okCat && okQuery;
      }).toList();

  // Status palsu agar daftar terlihat hidup.
  ({String label, Color color}) _status(String name) {
    switch (name.length % 3) {
      case 0:
        return (label: 'Aktif', color: const Color(0xff1FA37F));
      case 1:
        return (label: 'Terjadwal', color: const Color(0xffE08A00));
      default:
        return (label: 'Draft', color: CustomColors.textMuted);
    }
  }

  Color _categoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'kendaraan':
        return CustomColors.primary;
      case 'properti':
        return const Color(0xffE08A00);
      case 'elektronik':
        return const Color(0xff1FA37F);
      default:
        return const Color(0xff7B5CD6);
    }
  }

  IconData _categoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'kendaraan':
        return Icons.directions_car_rounded;
      case 'properti':
        return Icons.home_work_rounded;
      case 'elektronik':
        return Icons.devices_rounded;
      default:
        return Icons.inventory_2_rounded;
    }
  }

  Future<void> _confirmDelete(dynamic asset) async {
    final name = asset['name'];
    final ok = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: const Text("Hapus aset?"),
            content: Text("$name akan dihapus dari daftar."),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text("Batal"),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text("Hapus", style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
    );
    if (ok == true) {
      setState(() => _assets.remove(asset));
    }
  }

  // ---------- UI ----------

  Widget _summaryCard(
    String value,
    String label,
    IconData icon,
    List<Color> colors,
  ) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.last.withOpacity(0.35),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -8,
            bottom: -8,
            child: Icon(icon, size: 56, color: Colors.white.withOpacity(0.2)),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summary() {
    return SizedBox(
      height: 100,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          _summaryCard(
            "${_assets.length}",
            "Total aset",
            Icons.inventory_2_rounded,
            const [Color(0xff0F3556), Color(0xff1B6CA8)],
          ),
          const SizedBox(width: 12),
          _summaryCard(
            "${_count('properti')}",
            "Properti",
            Icons.home_work_rounded,
            const [Color(0xffB86E00), Color(0xffE0A100)],
          ),
          const SizedBox(width: 12),
          _summaryCard(
            "${_count('kendaraan')}",
            "Kendaraan",
            Icons.directions_car_rounded,
            const [Color(0xff0B5D4B), Color(0xff1FA37F)],
          ),
          const SizedBox(width: 12),
          _summaryCard(
            "${_count('elektronik')}",
            "Elektronik",
            Icons.devices_rounded,
            const [Color(0xff4B2FA8), Color(0xff7B5CD6)],
          ),
        ],
      ),
    );
  }

  Widget _searchAndFilters() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: const InputDecoration(
              hintText: "Cari nama aset...",
              prefixIcon: Icon(Icons.search_rounded),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 38,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: _filters.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, i) {
              final f = _filters[i];
              final selected = f == _filter;
              return GestureDetector(
                onTap: () => setState(() => _filter = f),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected ? CustomColors.primary : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color:
                          selected
                              ? CustomColors.primary
                              : Colors.blueGrey.shade100,
                    ),
                  ),
                  child: Text(
                    f,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: selected ? Colors.white : CustomColors.textMuted,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _assetTile(dynamic asset) {
    final name = asset['name'].toString();
    final category = capitalize(asset['category'].toString());
    final price = asset['price']?.toString() ?? '-';
    final color = _categoryColor(category);
    final status = _status(name);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: CustomColors.softShadow,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(_categoryIcon(category), color: color),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  price,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                    color: CustomColors.primary,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: color,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      height: 7,
                      width: 7,
                      decoration: BoxDecoration(
                        color: status.color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      status.label,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: status.color,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            children: [
              IconButton(
                visualDensity: VisualDensity.compact,
                tooltip: "Ubah",
                icon: const Icon(
                  Icons.edit_outlined,
                  color: CustomColors.primary,
                ),
                onPressed:
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const UpdateAsset(),
                      ),
                    ),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                tooltip: "Hapus",
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                onPressed: () => _confirmDelete(asset),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _visible;
    return Scaffold(
      backgroundColor: CustomColors.background,
      appBar: AppBar(
        toolbarHeight: 80,
        title: Row(
          children: const [
            Text(
              "Lelang",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 20,
              ),
            ),
            SizedBox(width: 4),
            Text(
              "Ku",
              style: TextStyle(
                color: CustomColors.tertiary,
                fontWeight: FontWeight.w800,
                fontSize: 20,
              ),
            ),
            SizedBox(width: 8),
            Text(
              "Admin",
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ],
        ),
      ),
      body: RefreshIndicator(
        onRefresh: fetchData,
        child:
            _isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView(
                  padding: const EdgeInsets.only(top: 20, bottom: 100),
                  children: [
                    _summary(),
                    const SizedBox(height: 20),
                    _searchAndFilters(),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        "Daftar Aset (${items.length})",
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                          color: CustomColors.primaryDark,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (items.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 48),
                        child: Column(
                          children: [
                            Icon(
                              Icons.inbox_outlined,
                              size: 56,
                              color: CustomColors.textMuted,
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Tidak ada aset",
                              style: TextStyle(color: CustomColors.textMuted),
                            ),
                          ],
                        ),
                      )
                    else
                      for (final a in items)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                          child: _assetTile(a),
                        ),
                  ],
                ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddAsset()),
          );
        },
        backgroundColor: CustomColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          "Tambah Aset",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
