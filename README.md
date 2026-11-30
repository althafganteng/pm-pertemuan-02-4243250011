# Tugas Rutin 2 — Aplikasi Console Kasir Sederhana

## Identitas Mahasiswa

| Keterangan | Data |
|---|---|
| Nama | Jatmiko Althaf Aziz |
| NIM | 4243250011 |
| Program Studi | Ilmu Komputer |
| Universitas | Universitas Negeri Medan |
| Mata Kuliah | Pemrograman Mobile |
| Tugas | Tugas Rutin 2 |

## Deskripsi Proyek
Program kasir berbasis terminal menggunakan bahasa pemrograman Dart untuk toko oleh-oleh di Medan. Program dapat menampilkan katalog produk, menerima pesanan, memvalidasi input, menghitung total belanja, memberikan diskon, dan mencetak struk.

## Identitas

- **Nama:** Jatmiko Althaf Aziz
- **NIM:** 4243250011
- **Program Studi:** Ilmu Komputer
- **Universitas:** Universitas Negeri Medan
- **Mata Kuliah:** Pemrograman Mobile
- **Tugas:** Tugas Rutin 2

## Fitur Aplikasi

1. Menampilkan katalog minimal lima produk.
2. Menerima pesanan dalam satu baris, misalnya `P01x2, P03x1`.
3. Memvalidasi kode produk dan jumlah pembelian.
4. Menghitung subtotal setiap produk dan total belanja.
5. Memberikan diskon 10% jika total belanja minimal Rp100.000.
6. Menampilkan struk belanja dan kategori produk yang dibeli.
7. Menampilkan daftar pesanan yang ditolak tanpa menghentikan program.

## Teknologi

- Bahasa pemrograman Dart
- Dart SDK
- Visual Studio Code

## Screenshot Pengujian

### 1. Pesanan Valid

![Pengujian pesanan valid](screenshots/pesanan-valid.png)

### 2. Pesanan dengan Kode Produk Salah

![Pengujian kode produk salah](screenshots/kode-salah.png)

## Penjelasan Konsep Dart

Dalam Dart, `var` digunakan untuk membuat variabel dengan tipe data yang disimpulkan otomatis oleh compiler. Variabel tersebut masih dapat diubah nilainya selama tipe datanya sesuai. `final` digunakan ketika variabel hanya boleh diberi nilai satu kali, sedangkan `const` digunakan untuk nilai konstan yang sudah diketahui saat kompilasi. Pada program ini, `final` digunakan pada deklarasi katalog dan beberapa variabel lain, misalnya di bagian katalog dan input pesanan (`bin/kasir.dart`, baris [sesuaikan]). `var` dan `const` tidak digunakan secara langsung karena kebutuhan program lebih sesuai dengan penggunaan `final`.

Null safety membantu mencegah kesalahan akibat penggunaan nilai `null`. Contohnya, input terminal menggunakan `stdin.readLineSync() ?? ''` agar input kosong atau null ditangani dengan string kosong. Selain itu, `int.tryParse()` menghasilkan nilai nullable sehingga program memeriksa hasil konversi sebelum digunakan. Hasil pencarian produk dari Map juga diperiksa dengan kondisi `produk == null`. Dengan pemeriksaan tersebut, input yang salah tidak menyebabkan program langsung crash.

## Penggunaan AI

Saya menggunakan ChatGPT sebagai alat bantu untuk memahami struktur program Dart, mempelajari penggunaan Map, Record, List, Set, serta membantu menyusun dan memeriksa kode. Saya tetap mempelajari, menjalankan, dan menguji program secara mandiri.

## Cara Menjalankan

Pastikan Dart SDK sudah terpasang, kemudian jalankan perintah berikut dari folder proyek:

```bash
dart pub get
dart run bin/kasir.dart
```

Untuk memeriksa kode:

```bash
dart format .
dart analyze
```


