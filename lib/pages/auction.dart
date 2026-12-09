import 'package:bjbauction/pages/detailAuction.dart';
import 'package:bjbauction/pages/filterAuction.dart';
import 'package:bjbauction/utils/color.dart';
import 'package:bjbauction/utils/dummy_data.dart';
import 'package:bjbauction/widgets/homeCard.dart';
import 'package:flutter/material.dart';

class Auction extends StatefulWidget {
  final String? initialCategory;

  const Auction({super.key, this.initialCategory});

  @override
  State<Auction> createState() => _AuctionState();
}

class _AuctionState extends State<Auction> {
  static const _categories = [
    'Semua',
    'Kendaraan',
    'Properti',
    'Elektronik',
    'Lainnya',
  ];

  String? selectedCategory;
  String? selectedLocation;
  String _query = '';

  bool get isFiltered =>
      selectedCategory != null || selectedLocation != null || _query.isNotEmpty;

  @override
  void initState() {
    super.initState();
    selectedCategory = widget.initialCategory;
  }

  List<DummyAsset> get displayAssets =>
      dummyAssets.where((a) {
        final okCategory =
            selectedCategory == null || a.category == selectedCategory;
        final okLocation =
            selectedLocation == null || a.location.contains(selectedLocation!);
        final okQuery =
            _query.isEmpty ||
            a.title.toLowerCase().contains(_query.toLowerCase());
        return okCategory && okLocation && okQuery;
      }).toList();

  Future<void> _openFilter() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const FilterAuction()),
    );
    if (result != null) {
      setState(() {
        selectedCategory = result["category"];
        selectedLocation = result["location"];
      });
    }
  }

  Widget _searchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
      child: TextField(
        onChanged: (v) => setState(() => _query = v),
        decoration: InputDecoration(
          hintText: "Cari aset lelang...",
          prefixIcon: const Icon(Icons.search_rounded),
          suffixIcon: IconButton(
            tooltip: "Filter lanjutan",
            icon: const Icon(Icons.tune_rounded, color: CustomColors.primary),
            onPressed: _openFilter,
          ),
        ),
      ),
    );
  }

  Widget _categoryChips() {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final c = _categories[i];
          final selected =
              (c == 'Semua' && selectedCategory == null) ||
              c == selectedCategory;
          return GestureDetector(
            onTap:
                () =>
                    setState(() => selectedCategory = c == 'Semua' ? null : c),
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
                c,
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
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = displayAssets;
    return Scaffold(
      backgroundColor: CustomColors.background,
      appBar: AppBar(
        toolbarHeight: 80,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Aset Lelang",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 20,
              ),
            ),
            Text(
              "Temukan aset pilihanmu",
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          _searchBar(),
          _categoryChips(),
          if (selectedLocation != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: InputChip(
                  label: Text(selectedLocation!),
                  avatar: const Icon(Icons.location_on, size: 16),
                  onDeleted: () => setState(() => selectedLocation = null),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "${items.length} aset ditemukan",
                style: const TextStyle(
                  fontSize: 12,
                  color: CustomColors.textMuted,
                ),
              ),
            ),
          ),
          Expanded(
            child:
                items.isEmpty
                    ? const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.search_off_rounded,
                            size: 64,
                            color: CustomColors.textMuted,
                          ),
                          SizedBox(height: 12),
                          Text(
                            "Tidak ada hasil",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: CustomColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    )
                    : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                      itemCount: items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 18),
                      itemBuilder: (context, index) {
                        final a = items[index];
                        return GestureDetector(
                          onTap:
                              () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => DetailAuction(
                                        category: a.category,
                                        title: a.title,
                                        price: a.price,
                                        location: a.location,
                                      ),
                                ),
                              ),
                          child: HomeCard(
                            imageUrl: a.image,
                            category: a.category,
                            title: a.title,
                            price: a.price,
                            location: a.location,
                          ),
                        );
                      },
                    ),
          ),
        ],
      ),
    );
  }
}
