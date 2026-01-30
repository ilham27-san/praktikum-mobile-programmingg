import 'dart:io';

const double harga_espresso = 25000.0;
const double harga_latte = 35000.0;
const double harga_teh = 18000.0;

const double tarif_pajak = 0.10;

void main(){
  final DateTime WaktuCetak = DateTime.now();

  int getInput(String menu){
    int? quantity;
    String? input;

    do{
      stdout.write('Masukkan jumlah gelas $menu: ');
      input = stdin.readLineSync();
      quantity  = int.tryParse(input ?? '');

      if(quantity == null || quantity < 0 ){
        print('input tidak valid. harap masukan angka bulat non-negatif.');
      }
    }while(quantity == null || quantity < 0);
    return quantity;
  }

  final int jumlahEspresso = getInput('Espresso');
  final int jumlahLatte = getInput('Latte');
  final int jumlahTeh = getInput('Teh');

  final double subtotalEspresso =  jumlahEspresso * harga_espresso;
  final double subtotalLatte = jumlahLatte * harga_latte;
  final double subtotalTeh = jumlahTeh * harga_teh;

  final double subtotalKeseluruhan = subtotalEspresso + subtotalLatte + subtotalTeh;

  final double jumlahPajak = subtotalKeseluruhan * tarif_pajak;

  final double totalAkhir = subtotalKeseluruhan + jumlahPajak;

  String formatRupiah(double amount){
    String s = amount.toStringAsFixed(0);
    String result = '';
    int counter = 0;
    for (int i = s.length - 1; i >= 0; i--){
      result = s[i] + result;
      counter++;
      if(counter % 3 == 0 && i != 0){
        result = '.' + result;
      }
    }
    return 'Rp' + result;
  }

  String garis= '=' * 40;
  print('\n$garis');
  print('      Kopi Kita - Struk Belanja');
  print('$garis');

  print('Menu Detail: ');
  print(' - Espresso  (${jumlahEspresso}x): ${formatRupiah(subtotalEspresso)}');
  print(' - Latte     (${jumlahLatte}x : ${formatRupiah(subtotalLatte)})');
  print(' - Teh       (${jumlahTeh}x  : ${formatRupiah(subtotalTeh)})');

  print('-'*40);

  print('Ringkasan Harga: ');
  print('  Subtotal Harga : ${formatRupiah(subtotalKeseluruhan)}');
  print('  Pajak (10%)    : ${formatRupiah(jumlahPajak)}');
  print('$garis');

  print(' Total Akhir       : ${formatRupiah(totalAkhir)}');
  print('$garis');

  String waktuFormatted = WaktuCetak.toLocal().toString().substring(0, 9);
  print('Waktu Cetak Struk: $waktuFormatted');
  print(garis);
  }
