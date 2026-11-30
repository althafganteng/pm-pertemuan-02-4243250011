import 'dart:io';

void main() {
  // Katalog produk toko oleh-oleh Medan
  final Map<String, ({String nama, String kategori, int harga})> katalog = {
    'P01': (nama: 'Kopi Sidikalang 250 g', kategori: 'Kopi', harga: 45000),
    'P02': (nama: 'Kopi Gayo 250 g', kategori: 'Kopi', harga: 55000),
    'P03': (nama: 'Teh Kayu Aro 100 g', kategori: 'Teh', harga: 25000),
    'P04': (nama: 'Gula Aren 500 g', kategori: 'Pemanis', harga: 30000),
    'P05': (nama: 'Bolu Meranti', kategori: 'Makanan', harga: 80000),
  };

  // Menampilkan judul aplikasi
  print('==============================================');
  print('         KASIR TOKO OLEH-OLEH MEDAN');
  print('==============================================');

  // Menampilkan katalog produk
  print('\nKATALOG PRODUK');
  print('----------------------------------------------');
  print('Kode'.padRight(8) + 'Nama Produk'.padRight(27) + 'Harga'.padLeft(10));
  print('----------------------------------------------');

  for (final entry in katalog.entries) {
    print(
      entry.key.padRight(8) +
          entry.value.nama.padRight(27) +
          entry.value.harga.toString().padLeft(10),
    );
  }

  print('----------------------------------------------');

  // Meminta input pesanan dari pengguna
  stdout.write('\nMasukkan pesanan (contoh: P01x2, P03x1): ');
  final String input = stdin.readLineSync() ?? '';

  // Menyimpan pesanan yang valid
  final List<
    ({String kode, String nama, String kategori, int harga, int jumlah})
  >
  pesanan = [];

  // Menyimpan pesanan yang ditolak
  final List<String> ditolak = [];

  // Memisahkan setiap pesanan berdasarkan koma
  for (final bagian in input.split(',')) {
    final String item = bagian.trim();

    // Mengabaikan bagian yang kosong
    if (item.isEmpty) {
      continue;
    }

    // Memisahkan kode produk dan jumlah
    final List<String> komponen = item.toLowerCase().split('x');

    // Memeriksa format pesanan
    if (komponen.length != 2) {
      ditolak.add('$item (format pesanan salah)');
      continue;
    }

    // Mengambil kode produk dan jumlah
    final String kode = komponen[0].trim().toUpperCase();
    final int? jumlah = int.tryParse(komponen[1].trim());

    // Mencari produk di dalam katalog
    final produk = katalog[kode];

    // Memeriksa apakah kode produk tersedia
    if (produk == null) {
      ditolak.add('$item (kode produk tidak ditemukan)');
      continue;
    }

    // Memeriksa apakah jumlah valid
    if (jumlah == null || jumlah <= 0) {
      ditolak.add('$item (jumlah tidak valid)');
      continue;
    }

    // Menyimpan pesanan yang valid
    pesanan.add((
      kode: kode,
      nama: produk.nama,
      kategori: produk.kategori,
      harga: produk.harga,
      jumlah: jumlah,
    ));
  }

  // Menghitung subtotal setiap produk menggunakan map
  final rincian = pesanan.map((item) {
    return (
      kode: item.kode,
      nama: item.nama,
      kategori: item.kategori,
      jumlah: item.jumlah,
      subtotal: item.harga * item.jumlah,
    );
  }).toList();

  // Menghitung total belanja menggunakan fold
  final int total = rincian.fold(
    0,
    (jumlahTotal, item) => jumlahTotal + item.subtotal,
  );

  // Menghitung diskon 10% jika total minimal Rp100.000
  final int diskon = total >= 100000 ? (total * 0.10).round() : 0;

  // Menghitung jumlah yang harus dibayar
  final int totalBayar = total - diskon;

  // Mengumpulkan kategori produk yang dibeli menggunakan Set
  final Set<String> kategoriDibeli = {
    for (final item in rincian) item.kategori,
  };

  // Menampilkan struk belanja
  print('\n==============================================');
  print('                 STRUK BELANJA');
  print('==============================================');

  if (rincian.isEmpty) {
    print('Tidak ada pesanan yang valid.');
  } else {
    print('Produk'.padRight(25) + 'Jumlah'.padLeft(7) + 'Subtotal'.padLeft(14));

    print('----------------------------------------------');

    for (final item in rincian) {
      print(
        item.nama.padRight(25) +
            item.jumlah.toString().padLeft(7) +
            item.subtotal.toString().padLeft(14),
      );
    }
  }

  print('----------------------------------------------');
  print('Total Belanja : Rp$total');
  print('Diskon        : Rp$diskon');
  print('Total Bayar   : Rp$totalBayar');

  print('==============================================');

  // Menampilkan kategori produk yang dibeli
  print('Kategori dibeli: $kategoriDibeli');

  // Menampilkan pesanan yang ditolak
  if (ditolak.isNotEmpty) {
    print('\nPESANAN DITOLAK');

    for (final item in ditolak) {
      print('- $item');
    }
  }

  print('\nTerima kasih telah berbelanja!');
  print('==============================================');
}
