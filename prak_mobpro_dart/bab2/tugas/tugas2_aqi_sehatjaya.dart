import 'dart:io';

void main() {
  // Deklarasi data mingguan (Senin -> Minggu)
  List<String> namaHari = ["Senin", "Selasa", "Rabu", "Kamis", "Jumat", "Sabtu", "Minggu"];
  
  // a. Siapkan List<int> aqiMingguan (7 nilai contoh)
  List<int> aqiMingguan = [45, 80, 115, 65, 160, 95, 30]; // Contoh data AQI
  
  // a. Siapkan List<bool> acaraLuarRuang (7 nilai sejajar)
  List<bool> acaraLuarRuang = [false, true, false, false, true, true, false]; // Contoh acara

  // Variabel untuk ringkasan (c)
  int totalAqi = 0;
  
  // Inisialisasi Map untuk menghitung jumlah hari per kategori
  Map<String, int> jumlahHariPerKategori = {
    "Baik": 0,
    "Sedang": 0,
    "Tidak Sehat bagi Kelompok Sensitif": 0,
    "Tidak Sehat": 0,
  };
  
  // Variabel untuk menghitung streak terpanjang hari "Baik" (f)
  int streakBaikSaatIni = 0;
  int streakBaikTerpanjang = 0;

  print("==================================================================");
  print("        LAPORAN KUALITAS UDARA MINGGUAN KOTA SEHATJAYA            ");
  print("==================================================================");
  
  print("Laporan Harian:");
  print("------------------------------------------------------------------");
  stdout.write(formatLaporan("Hari", "AQI", "Kategori", "Rekomendasi"));
  print("------------------------------------------------------------------");

  // b. Dengan loop (for), iterasi setiap hari
  for (int i = 0; i < aqiMingguan.length; i++) {
    int aqi = aqiMingguan[i];
    String hari = namaHari[i];
    String kategori;
    String rekomendasi = "-"; // Default rekomendasi, akan ditimpa di dalam if

    // Tambahkan AQI ke total untuk perhitungan rata-rata
    totalAqi += aqi;

    // Tentukan apakah hari adalah akhir pekan (Sabtu atau Minggu)
    bool isAkhirPekan = (hari == "Sabtu" || hari == "Minggu");
    bool adaAcara = acaraLuarRuang[i];

    // --- NESTED IF untuk penentuan kategori & rekomendasi ---
    // (Range nilai dan kebijakan tambahan)
    if (aqi <= 50) { // a. <= 50 → “Baik”
      kategori = "Baik";
      rekomendasi = "Aktivitas normal";
      
      // Update streak hari "Baik"
      streakBaikSaatIni++;
      if (streakBaikSaatIni > streakBaikTerpanjang) {
        streakBaikTerpanjang = streakBaikSaatIni;
      }
    } else {
      // Reset streak jika hari tidak "Baik"
      streakBaikSaatIni = 0;
      
      if (aqi <= 100) { // b. 51–100 → “Sedang”
        kategori = "Sedang";
        rekomendasi = "Monitor kondisi pernapasan"; // Rekomendasi umum Sedang
        
        // Tambahan kebijakan a: Jika “Sedang” dan ada acara luar ruang
        if (adaAcara) {
          rekomendasi = "Masker dianjurkan (Acara)"; // Rekomendasi ditimpa
        }
      } else if (aqi <= 150) { // c. 101–150 → “Tidak Sehat bagi Kelompok Sensitif”
        kategori = "Tidak Sehat bagi Kelompok Sensitif";
        rekomendasi = "Batasi aktivitas luar";
      } else { // d. > 150 → “Tidak Sehat”
        kategori = "Tidak Sehat";
        rekomendasi = "Hindari semua aktivitas luar"; // Rekomendasi umum Tidak Sehat

        // Tambahan kebijakan b: Jika “Tidak Sehat” dan hari akhir pekan
        if (isAkhirPekan) {
          rekomendasi = "Pertimbangkan di rumah (Akhir Pekan)"; // Rekomendasi ditimpa
        }
      }
    }

    // Update jumlah hari per kategori (d)
    // Gunakan operator null-aware ?? untuk memastikan nilai awal 0
    jumlahHariPerKategori[kategori] = (jumlahHariPerKategori[kategori] ?? 0) + 1;
    
    // Tampilkan laporan harian
    stdout.write(formatLaporan(hari, aqi.toString(), kategori, rekomendasi));
  }
  
  print("------------------------------------------------------------------");

  // --- RINGKASAN MINGGUAN ---
  
  // e. Rata-rata AQI mingguan
  double rataRataAqi = totalAqi / aqiMingguan.length;

  print("\n--- RINGKASAN MINGGUAN ---");
  print("Rata-rata AQI Mingguan     : ${rataRataAqi.toStringAsFixed(2)}");
  print("Streak Hari 'Baik' Terpanjang: $streakBaikTerpanjang hari");
  
  print("\n--- Jumlah Hari per Kategori ---");
  jumlahHariPerKategori.forEach((kategori, jumlah) {
    print("Jumlah hari Kategori '$kategori': $jumlah");
  });
  
  print("==================================================================");
  }

// Fungsi pembantu untuk memformat output laporan agar rata
String formatLaporan(String hari, String aqi, String kategori, String rekomendasi) {
  return "${hari.padRight(9)} | ${aqi.padRight(4)} | ${kategori.padRight(40)} | $rekomendasi\n";
}

