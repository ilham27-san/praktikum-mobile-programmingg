import 'dart:io';

void main() {
  // Deklarasi harga dasar tiket
  const double HARGA_PELAJAR = 100000.0;
  const double HARGA_DEWASA = 150000.0;
  const double HARGA_LANSIA = 80000.0;
  const double MINIMUM_CHARGE = 30000.0;

  // Variabel untuk menampung input dan hasil perhitungan
  int usia = 0;
  bool isAkhirPekan = false;
  bool punyaMemberCard = false;
  
  double hargaDasar = 0.0;
  double hargaAwal = 0.0;
  double hargaAkhir = 0.0;
  double diskonMember = 0.0;
  String kategori = "Invalid";

  print("=========================================");
  print("  APLIKASI PENGHITUNG HARGA TIKET SERULAND");
  print("=========================================");

  // 1. Minta input dari user

  // Input Usia
  stdout.write("Masukkan usia pengunjung (tahun): ");
  usia = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;

  // Input Akhir Pekan
  stdout.write("Apakah hari ini akhir pekan? (y/n): ");
  isAkhirPekan = (stdin.readLineSync()?.trim().toLowerCase() == 'y');

  // Input Member Card
  stdout.write("Apakah pengunjung memiliki MemberCard? (y/n): ");
  punyaMemberCard = (stdin.readLineSync()?.trim().toLowerCase() == 'y');

  print("\n--- Proses Perhitungan Harga ---");

  // 2. & 3. Tentukan kategori, terapkan kenaikan, diskon, dan minimum charge
  bool isGratis = false;

  // --- NESTED IF: LEVEL 1 (Usia & Kategori Harga) ---
  if (usia < 6) {
    hargaDasar = 0.0;
    kategori = "Gratis";
    isGratis = true;

    // Kategori Gratis: Harga akhir selalu 0
    hargaAkhir = 0.0; 
  } else {
    // Kategori Berbayar
    if (usia >= 6 && usia <= 17) {
      hargaDasar = HARGA_PELAJAR;
      kategori = "Pelajar";
    } else if (usia >= 18 && usia <= 60) {
      hargaDasar = HARGA_DEWASA;
      kategori = "Dewasa";
    } else { // Usia > 60
      hargaDasar = HARGA_LANSIA;
      kategori = "Lansia (Diskon Khusus)";
    }
    
    hargaAwal = hargaDasar;
    hargaAkhir = hargaDasar;

    // --- NESTED IF: LEVEL 2 (Kenaikan Akhir Pekan) ---
    if (isAkhirPekan) {
      // Harga bertambah +20% saat akhir pekan
      hargaAkhir *= 1.20;
      print("-> Kenaikan Akhir Pekan (20%) diterapkan.");
    }
    
    hargaAwal = hargaAkhir; // Harga setelah kenaikan akhir pekan
    
    // --- NESTED IF: LEVEL 3 (Diskon Member) ---
    if (punyaMemberCard) {
      // Pemegang MemberCard mendapat diskon 10%
      diskonMember = hargaAkhir * 0.10;
      hargaAkhir -= diskonMember;
      print("-> Diskon Member (10%) diterapkan: -Rp${diskonMember.toStringAsFixed(0)}");
    }

    // --- NESTED IF: LEVEL 4 (Minimum Charge) ---
    if (hargaAkhir < MINIMUM_CHARGE) {
      // Jika setelah diskon total < 30.000, naikkan ke minimum charge 30.000
      print("-> Total di bawah batas minimum (Rp${MINIMUM_CHARGE.toStringAsFixed(0)}). Disesuaikan ke Minimum Charge.");
      hargaAkhir = MINIMUM_CHARGE;
    }
  }

  // 4. Cetak Rincian Akhir
  print("\n=========================================");
  print("            RINCIAN TIKET SERULAND       ");
  print("=========================================");
  print("Usia Pengunjung          : $usia tahun");
  print("Kategori Harga           : $kategori");
  print("Hari Kunjungan           : ${isAkhirPekan ? 'Akhir Pekan' : 'Hari Biasa'}");
  print("MemberCard               : ${punyaMemberCard ? 'Ya' : 'Tidak'}");
  print("-----------------------------------------");
  
  if (isGratis) {
    print("TOTAL HARGA              : GRATIS");
  } else {
    print("Harga Dasar Kategori     : Rp${hargaDasar.toStringAsFixed(0)}");
    print("Harga Setelah Kenaikan   : Rp${hargaAwal.toStringAsFixed(0)}");
    if (diskonMember > 0) {
      print("Total Diskon Member      : -Rp${diskonMember.toStringAsFixed(0)}");
    }
    print("-----------------------------------------");
    print("TOTAL HARGA AKHIR        : Rp${hargaAkhir.toStringAsFixed(0)}");
  }
  print("=========================================");
}
