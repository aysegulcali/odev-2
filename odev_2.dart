import 'package:flutter/material.dart';

/// 1. Dikdörtgen alanını bulan fonksiyon
double dikdortgenAlani(double uzunKenar, double kisaKenar) {
  return uzunKenar * kisaKenar;
}

/// 2. İç içe fonksiyonlu carp
int carp(int a, int b) {
  // İç fonksiyon
  int multiplyByTwo(int x) {
    return x * 2;
  }

  int result = a;

  for (int i = 0; i < b - 1; i++) {
    result = multiplyByTwo(result);
  }

  return result;
}

/// 3. Listeden eleman silen fonksiyon
List<T> elemanSil<T>(List<T> liste, T veri) {
  liste.remove(veri);
  return liste;
}

/// 4. Şekiller class’ı
class Sekil {
  String adi;

  Sekil(this.adi);

  void ciz() {
    print("Bu bir $adi şeklidir.");
  }
}

void main() {
  runApp(const MyApp());

  // 1. Dikdörtgen alanı
  double alan = dikdortgenAlani(4.76, 9.54);
  print("Dikdörtgen Alanı: $alan");

  // 2. Carp fonksiyonu
  int sonuc = carp(5, 3);
  print("carp(5, 3) sonucu: $sonuc"); // Beklenen: 20

  // 3. Listeden veri silme
  List<String> meyveler = ["Elma", "Armut", "Muz", "Karpuz"];
  print("Orijinal liste: $meyveler");
  elemanSil(meyveler, "Muz");
  print("Muz silindikten sonra liste: $meyveler");

  // 4. Sekiller class
  Sekil kare = Sekil("Kare");
  Sekil dikdortgen = Sekil("Dikdörtgen");
  Sekil daire = Sekil("Daire");
  Sekil ucgen = Sekil("Üçgen");
  Sekil yamuk = Sekil("Yamuk");

  List<Sekil> sekiller = [kare, dikdortgen, daire, ucgen, yamuk];

  for (var sekil in sekiller) {
    sekil.ciz();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Text(
            "Konsola bak",
            style: TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }
}
