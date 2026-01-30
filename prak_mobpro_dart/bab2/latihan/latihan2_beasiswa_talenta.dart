import 'dart:io';

// Konstanta untuk syarat beasiswa
const int SYARAT_NILAI_MIN = 85;
const int SYARAT_PENDAPATAN_MAX = 5000000;

void main() {
  // Deklarasi variabel untuk hasil
  String statusBeasiswa = "Tidak Diterima";
  String alasanKeputusan = "";

  // --- Bagian A: Minta Input Pengguna ---
  
  // 1. Input Nilai Rata-rata
  stdout.write('Masukkan nilai rata-rata (Contoh: 88): ');
  int nilaiRata2 = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;

  // 2. Input Pendapatan Orang Tua
  stdout.write('Masukkan pendapatan orang tua (Rupiah, Contoh: 4500000): ');
  int pendapatanOrtu = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;

  // 3. Input Punya Prestasi
  stdout.write('Apakah memiliki prestasi tingkat kota/provinsi/nasional? (ya/tidak): ');
  String inputPrestasi = stdin.readLineSync()?.toLowerCase() ?? 'tidak';
  bool punyaPrestasi = (inputPrestasi == 'ya' || inputPrestasi == 'true');

  // 4. Input Tingkat Prestasi
  String tingkatPrestasi = "";
  if (punyaPrestasi) {
    stdout.write('Masukkan tingkat prestasi ("kota", "provinsi", atau "nasional"): ');
    tingkatPrestasi = stdin.readLineSync()?.toLowerCase() ?? '';
  }

  // Variabel penentu kriteria
  bool nilaiCukup = nilaiRata2 >= SYARAT_NILAI_MIN;
  bool pendapatanRendah = pendapatanOrtu < SYARAT_PENDAPATAN_MAX;
  
  // Variabel penentu tingkat prestasi
  bool prestasiProvinsiKeAtas = punyaPrestasi && (tingkatPrestasi == "provinsi" || tingkatPrestasi == "nasional");
  bool prestasiKota = punyaPrestasi && (tingkatPrestasi == "kota");
  
  // --- Bagian B & C: Logika Nested If-Else dan Penetapan Status/Alasan ---
  
  if (nilaiCukup) {
    // Kriteria 1: Syarat nilai terpenuhi
    if (prestasiProvinsiKeAtas) {
      // 1) "Diterima Penuh"
      statusBeasiswa = "Diterima Penuh";
      alasanKeputusan = "Nilai rata-rata ($nilaiRata2) memenuhi syarat dan memiliki prestasi minimal tingkat provinsi ($tingkatPrestasi).";
    } else {
      // Belum tentu Diterima Parsial, cek kriteria Parsial (pendapatan atau prestasi kota)
      bool syaratParsialTerpenuhi = pendapatanRendah || prestasiKota;

      if (syaratParsialTerpenuhi) {
        // 2) "Diterima Parsial"
        statusBeasiswa = "Diterima Parsial";
        
        // Menentukan alasan spesifik untuk diterima parsial
        List<String> alasanParsial = [];
        if (pendapatanRendah) {
          alasanParsial.add("pendapatan orang tua (${pendapatanOrtu.toStringAsFixed(0)} Rupiah) di bawah ambang batas ${SYARAT_PENDAPATAN_MAX}");
        }
        if (prestasiKota) {
          alasanParsial.add("memiliki prestasi tingkat kota");
        }
        
        alasanKeputusan = "Nilai rata-rata ($nilaiRata2) memenuhi syarat dan beasiswa diterima parsial karena ${alasanParsial.join(' dan ')}.";
        
      } else {
        // 3) "Tidak Diterima" (Nilai cukup, tapi tidak ada kriteria Parsial/Penuh lain yang terpenuhi)
        statusBeasiswa = "Tidak Diterima";
        alasanKeputusan = "Nilai rata-rata ($nilaiRata2) sudah mencukupi, namun pendapatan di atas ambang batas dan tidak memiliki prestasi tingkat kota/provinsi ke atas.";
      }
    }
  } else {
    // Kriteria 3: Syarat nilai tidak terpenuhi
    statusBeasiswa = "Tidak Diterima";
    alasanKeputusan = "Nilai rata-rata ($nilaiRata2) di bawah syarat minimal ($SYARAT_NILAI_MIN).";
  }

  // --- Bagian D: Tampilkan Hasil ---
  print('\n======================================');
  print('          HASIL BEASISWA TALENTA      ');
  print('======================================');
  print('Nilai Rata-rata: $nilaiRata2');
  print('Pendapatan Ortu: ${pendapatanOrtu.toStringAsFixed(0)} Rupiah');
  print('Prestasi: ${punyaPrestasi ? 'Ya ($tingkatPrestasi)' : 'Tidak'}');
  print('--------------------------------------');
  print('STATUS: $statusBeasiswa');
  print('ALASAN: $alasanKeputusan');
  print('======================================');
}
