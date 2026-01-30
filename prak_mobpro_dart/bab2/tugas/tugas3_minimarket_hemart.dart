import 'dart:io';

// Data inventaris menggunakan Map<String, Map<String, Object>>
// Kunci utama (String) adalah Kode Barang.
// Map dalam berisi detail: nama, stok, harga.
Map<String, Map<String, Object>> inventaris = {
  "A01": {"nama": "Earphone Bluetooth", "stok": 12, "harga": 99000},
  "B15": {"nama": "Power Bank 10000mAh", "stok": 5, "harga": 250000},
  "C02": {"nama": "Smartwatch V3", "stok": 20, "harga": 350000},
  "D20": {"nama": "Kabel Charger USB-C", "stok": 150, "harga": 35000},
  "E07": {"nama": "Mini Tripod", "stok": 3, "harga": 150000},
};

void main() {
  print("====================================");
  print("  APLIKASI MANAJEMEN GUDANG GAWAI   ");
  print("====================================");

  String pilihan;
  
  // Menu utama menggunakan do-while agar selalu tampil minimal sekali
  do {
    print("\n[ Menu Utama ]");
    print("1. Cari Barang (Kode)");
    print("2. Update Stok Barang");
    print("3. Daftar Barang Mahal (> Rp200.000)");
    print("4. Cetak Daftar Kode dan Nama");
    print("5. Keluar");
    stdout.write("Masukkan pilihan Anda (1-5): ");

    pilihan = stdin.readLineSync() ?? '5';

    switch (pilihan) {
      case '1':
        cariBarangBerdasarkanKode();
        break;
      case '2':
        updateStok();
        break;
      case '3':
        daftarBarangMahal();
        break;
      case '4':
        cetakKodeDanNama();
        break;
      case '5':
        print("\nTerima kasih, aplikasi GudangGawai ditutup.");
        break;
      default:
        print("\nPilihan tidak valid. Silakan coba lagi.");
    }
    
    // Memberi jeda kecuali jika keluar
    if (pilihan != '5') {
      stdout.write("Tekan ENTER untuk melanjutkan...");
      stdin.readLineSync();
    }
  } while (pilihan != '5');
}

// ------------------- FITUR 1: CARI BARANG BERDASARKAN KODE --------------------
void cariBarangBerdasarkanKode() {
  stdout.write("\nMasukkan Kode Barang yang dicari (misal: A01): ");
  String kode = stdin.readLineSync()?.trim().toUpperCase() ?? '';

  // c. Pastikan tidak menyebabkan error saat kunci tidak ditemukan (cek dengan containsKey)
  if (inventaris.containsKey(kode)) {
    // Akses data detail Map
    Map<String, Object> detail = inventaris[kode]!; 
    
    String nama = detail["nama"] as String;
    int stok = detail["stok"] as int;
    int harga = detail["harga"] as int;

    print("\n--- Detail Barang ($kode) ---");
    print("Nama   : $nama");
    print("Stok   : $stok unit");
    print("Harga  : Rp${harga.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}");
    print("----------------------------");
  } else {
    print("Kode barang '$kode' tidak ditemukan dalam inventaris.");
  }
}

// ------------------- FITUR 2: UPDATE STOK -------------------------------------
void updateStok() {
  stdout.write("\nMasukkan Kode Barang yang stoknya ingin diubah: ");
  String kode = stdin.readLineSync()?.trim().toUpperCase() ?? '';

  // c. Cek kunci
  if (!inventaris.containsKey(kode)) {
    print("Kode barang '$kode' tidak ditemukan. Gagal update.");
    return;
  }
  
  // Ambil data sebelum update
  Map<String, Object> detail = inventaris[kode]!;
  int stokLama = detail["stok"] as int;
  String nama = detail["nama"] as String;
  
  print("Barang terpilih: $nama. Stok saat ini: $stokLama.");
  stdout.write("Masukkan perubahan stok (positif untuk masuk, negatif untuk keluar): ");
  
  int? perubahan = int.tryParse(stdin.readLineSync() ?? '');

  if (perubahan == null) {
    print("Input perubahan stok tidak valid.");
    return;
  }

  int stokBaru = stokLama + perubahan;
  
  // Tolak update jika stok jadi negatif
  if (stokBaru < 0) {
    print("\n⚠️ GAGAL UPDATE: Stok tidak boleh menjadi negatif ($stokBaru).");
    print("Diperlukan ${stokLama} unit untuk transaksi ini.");
  } else {
    // Lakukan Update data via Map
    detail["stok"] = stokBaru;
    print("\n✅ Update berhasil!");
    print("Stok baru untuk $nama ($kode): $stokBaru unit.");
  }
}

// ------------------- FITUR 3: DAFTAR BARANG MAHAL -----------------------------
void daftarBarangMahal() {
  final int batasHarga = 200000;
  List<Map<String, Object>> barangMahal = [];

  print("\n--- Barang dengan Harga di Atas Rp${batasHarga.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')} ---");
  
  // Iterasi entries/values
  // Menggunakan forEach pada entries untuk mengakses kedua kunci (kode) dan nilai (detail)
  inventaris.forEach((kode, detail) {
    int harga = detail["harga"] as int;
    if (harga > batasHarga) {
      barangMahal.add({"kode": kode, ...detail});
    }
  });

  if (barangMahal.isEmpty) {
    print("Tidak ada barang yang harganya melebihi Rp${batasHarga.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}.");
  } else {
    for (var item in barangMahal) {
      String hargaFormatted = (item["harga"] as int).toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.');
      print("Kode: ${item['kode']} | Nama: ${item['nama']} | Stok: ${item['stok']} | Harga: Rp$hargaFormatted");
    }
  }
  print("-------------------------------------------------");
}

// ------------------- FITUR 4: CETAK KODE DAN NAMA -----------------------------
void cetakKodeDanNama() {
  print("\n--- Daftar Seluruh Kode Barang ---");
  
  // Menggunakan .keys
  inventaris.keys.forEach((kode) {
    stdout.write("$kode ");
  });
  print("\n---------------------------------");

  print("\n--- Daftar Seluruh Nama Barang ---");
  
  // Menggunakan .values
  inventaris.values.forEach((detail) {
    stdout.write("${detail['nama']} | ");
  });
  print("\n----------------------------------");
}

