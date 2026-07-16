import 'package:flutter/material.dart';
import 'home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Menghilangkan pita "debug" di pojok kanan atas
      title: 'Navigation App',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: const FirstScreen(),
    );
  }
}

class FirstScreen extends StatelessWidget {
  const FirstScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50], // Memberikan warna latar belakang yang lembut
      appBar: AppBar(
        title: const Text('Layar Utama', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Memposisikan konten di tengah
          children: [
            const Icon(Icons.rocket_launch, size: 80, color: Colors.indigo), // Menambah ikon roket
            const SizedBox(height: 20), // Memberi jarak kosong
            const Text(
              'Selamat Datang!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.indigo),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon( // Mengubah tombol biasa menjadi tombol berikon
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                );
              },
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Pergi ke Layar Kedua', style: TextStyle(fontSize: 16)),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12), // Membuat ujung tombol membulat
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}