import 'dart:io';
import 'dart:math';

void main() {
  // a. Inisialisasi List<int> penjualan (minimal 8 angka acak positif)
  // Jumlah buku terjual per transaksi
  List<int> penjualan = [12, 5, 8, 2, 15, 7, 3, 10];
  
  print("====================================");
  print("        REKAP PENJUALAN HARIAN      ");
  print("====================================");
  print("Data Awal Transaksi: $penjualan");

  // --- Bagian D: Simulasi Tambah Transaksi (do-while) ---
  print("\n--- D. Simulasi Tambah Transaksi ---");
  String ulangi;
  
  do {
    // 1) Minta user memasukkan jumlah buku terjual (>=0)
    stdout.write("Masukkan jumlah buku terjual baru (>= 0): ");
    String? inputBuku = stdin.readLineSync();
    int? jumlahBuku = int.tryParse(inputBuku?.trim() ?? '');

    if (jumlahBuku != null && jumlahBuku >= 0) {
      // 2) Tambahkan ke list
      penjualan.add(jumlahBuku);
      print("-> Transaksi berhasil ditambahkan: $jumlahBuku buku.");
    } else {
      print("Input tidak valid (harus angka positif). Transaksi dibatalkan.");
    }

    // 3) Tanya "lagi? (y/n)"
    stdout.write("Tambah transaksi lagi? (y/n): ");
    ulangi = stdin.readLineSync()?.trim().toLowerCase() ?? 'n';
    
  } while (ulangi == 'y');
  
  print("List transaksi setelah penambahan: $penjualan");
  print("----------------------------------");

  // Variabel untuk perhitungan
  int totalBukuTerjual = 0;
  int nilaiMaksimum = penjualan[0];
  int nilaiMinimum = penjualan[0];

  // --- Bagian B: Hitung Total Buku Terjual (for) ---
  // Perhitungan total pada list final
  for (int jumlah in penjualan) {
    totalBukuTerjual += jumlah;
  }
  
  // Hitung rata-rata
  double rataRata = totalBukuTerjual / penjualan.length;

  // --- Bagian C: Cari Nilai Maksimum dan Minimum (while) ---
  // Cari min/max pada list final
  int i = 0;
  while (i < penjualan.length) {
    // Cari nilai maksimum
    if (penjualan[i] > nilaiMaksimum) {
      nilaiMaksimum = penjualan[i];
    }
    // Cari nilai minimum
    if (penjualan[i] < nilaiMinimum) {
      nilaiMinimum = penjualan[i];
    }
    i++;
  }

  // --- Bagian E: Tampilkan Ringkasan ---
  print("\n--- E. Ringkasan Penjualan Akhir ---");
  print("Jumlah Total Transaksi (Count) : ${penjualan.length}");
  print("Total Buku Terjual (Sum)       : $totalBukuTerjual buku");
  print("Rata-rata Buku per Transaksi   : ${rataRata.toStringAsFixed(2)} buku");
  print("Nilai Maksimum per Transaksi   : $nilaiMaksimum buku");
  print("Nilai Minimum per Transaksi    : $nilaiMinimum buku");

  // Tampilkan 3 transaksi terakhir
  print("\n--- 3 Transaksi Terakhir ---");
  if (penjualan.length >= 3) {
    // Menggunakan .sublist()
    List<int> tigaTerakhir = penjualan.sublist(penjualan.length - 3);
    print("Transaksi (3 terakhir)         : $tigaTerakhir");
  } else if (penjualan.isNotEmpty) {
    print("Transaksi (semua)             : $penjualan");
  } else {
    print("Tidak ada transaksi untuk ditampilkan.");
  }
  print("====================================");
}

