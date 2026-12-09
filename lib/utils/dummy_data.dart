// Data contoh untuk demo (tanpa backend).
//
// Foto aset: taruh file di folder `assets/images/aset/` dengan nama persis
// seperti kolom `image` di bawah. Kalau file belum ada, aplikasi memakai
// `assets/images/exampleCard.png`.
const String fallbackAssetImage = 'assets/images/exampleCard.png';

class DummyAsset {
  final String category;
  final String title;
  final String price;
  final String location;
  final String image;

  const DummyAsset(
    this.category,
    this.title,
    this.price,
    this.location,
    this.image,
  );

  /// Sisa hari lelang (palsu, diturunkan dari judul agar stabil).
  int get daysLeft => title.length % 6 + 1;
}

const List<DummyAsset> dummyAssets = [
  DummyAsset(
    'Properti',
    'Tanah Pekarangan 500 m²',
    'Rp 230.000.000',
    'Kab. Bandung',
    'assets/images/aset/tanah-pekarangan.jpg',
  ),
  DummyAsset(
    'Kendaraan',
    'Toyota Avanza 2018',
    'Rp 120.000.000',
    'Bandung',
    'assets/images/aset/toyota-avanza.jpg',
  ),
  DummyAsset(
    'Elektronik',
    'Laptop Lenovo ThinkPad',
    'Rp 6.500.000',
    'Bandung',
    'assets/images/aset/laptop-thinkpad.jpg',
  ),
  DummyAsset(
    'Properti',
    'Rumah Subsidi Tipe 36',
    'Rp 300.000.000',
    'Bekasi',
    'assets/images/aset/rumah-subsidi.jpg',
  ),
  DummyAsset(
    'Kendaraan',
    'Honda Vario 150',
    'Rp 14.500.000',
    'Bandung',
    'assets/images/aset/honda-vario.jpg',
  ),
  DummyAsset(
    'Properti',
    'Ruko 2 Lantai',
    'Rp 850.000.000',
    'Bekasi',
    'assets/images/aset/ruko-2-lantai.jpg',
  ),
  DummyAsset(
    'Lainnya',
    'Mesin Fotokopi Industri',
    'Rp 18.000.000',
    'Bekasi',
    'assets/images/aset/mesin-fotokopi.jpg',
  ),
  DummyAsset(
    'Kendaraan',
    'Suzuki Ertiga 2017',
    'Rp 135.000.000',
    'Bekasi',
    'assets/images/aset/suzuki-ertiga.jpg',
  ),
];

/// Cari path foto berdasarkan judul aset (dipakai halaman detail).
String imageForTitle(String title) {
  for (final a in dummyAssets) {
    if (a.title == title) return a.image;
  }
  return fallbackAssetImage;
}
