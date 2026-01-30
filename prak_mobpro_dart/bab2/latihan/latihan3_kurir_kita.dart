import 'dart:io';

void main() {
  // Deklarasi variabel untuk menyimpan detail layanan
  String estimasiHari;
  String biayaTambahan;
  bool kodeValid = true;

  print("=== Aplikasi KurirKita ===");
  stdout.write("Masukkan kode layanan ('S', 'E', 'R', atau 'H'): ");
  
  // a. Minta input 1 karakter kode layanan
  String? input = stdin.readLineSync();
  
  // Pastikan input tidak null dan ambil karakter pertama, lalu ubah ke huruf besar
  String kodeLayanan = (input != null && input.isNotEmpty) ? input.trim().toUpperCase() : '';

  // b. & c. Gunakan switch untuk pemetaan dan tangani kasus default
  switch (kodeLayanan) {
    case 'S':
      // Same Day
      estimasiHari = "Same Day";
      biayaTambahan = "+Rp25.000";
      break;

    case 'E':
      // Express (1–2 hari)
      estimasiHari = "1–2 hari";
      biayaTambahan = "+Rp15.000";
      break;

    case 'R':
      // Reguler (2–4 hari)
      estimasiHari = "2–4 hari";
      biayaTambahan = "+Rp8.000";
      break;

    case 'H':
      // Hemat (3–7 hari)
      estimasiHari = "3–7 hari";
      biayaTambahan = "+Rp0";
      break;

    default:
      // Kasus default bila kode tidak dikenal
      print("\n⚠️ KODE LAYANAN TIDAK DIKENAL.");
      print("Mohon masukkan 'S', 'E', 'R', atau 'H'.");
      kodeValid = false;
      // Karena kode tidak valid, tidak perlu menampilkan detail
      return; 
  }

  // Tampilkan hasil hanya jika kode valid
  if (kodeValid) {
    print("\n--- Detail Layanan ---");
    print("Layanan yang dipilih: $kodeLayanan");
    print("Estimasi Waktu Pengiriman: $estimasiHari");
    print("Biaya Tambahan Tetap: $biayaTambahan");
    print("----------------------");
  }
}
