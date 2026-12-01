import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HitungVolume(),
    );
  }
}

class HitungVolume extends StatefulWidget {
  const HitungVolume({super.key});

  @override
  State<HitungVolume> createState() => _HitungVolumeState();
}

class _HitungVolumeState extends State<HitungVolume> {
  final panjangCtrl = TextEditingController();
  final lebarCtrl = TextEditingController();
  final tinggiCtrl = TextEditingController();

  String hasil = '';

  void hitung() {
    final p = double.tryParse(panjangCtrl.text);
    final l = double.tryParse(lebarCtrl.text);
    final t = double.tryParse(tinggiCtrl.text);

    if (p == null || l == null || t == null || p < 0 || l < 0 || t < 0) {
      setState(() {
        hasil = 'Masukkan angka yang benar!';
      });
      return;
    }

    final volume = p * l * t;

    setState(() {
      hasil = 'V = $p × $l × $t = $volume cm³';
    });
  }

  @override
  void dispose() {
    panjangCtrl.dispose();
    lebarCtrl.dispose();
    tinggiCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF1F8),
      appBar: AppBar(
        title: const Text('Menghitung Volume'),
        backgroundColor: const Color(0xFF263F5B),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 10),
            const Text(
              'Rumus: V = p × l × t',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF263F5B),
              ),
            ),
            const SizedBox(height: 25),
            TextField(
              controller: panjangCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Panjang (cm)',
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0xFF527DA5),
                    width: 2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: lebarCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Lebar (cm)',
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0xFF527DA5),
                    width: 2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: tinggiCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Tinggi (cm)',
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0xFF527DA5),
                    width: 2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: hitung,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF527DA5),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Hitung Volume',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),
            Text(
              hasil,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF263F5B),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
