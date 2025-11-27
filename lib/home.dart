import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        title: Text("Ini Halaman Home"),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Gambar rumah di atas
            Center(
              child: Image.asset(
                'assets/icon/house.png',
                width: 150,
              ),
            ),
            SizedBox(height: 20),

            // Narasi
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  "Banyak aplikasi memiliki beberapa layar untuk "
                      "menampilkan informasi yang berbeda. Contohnya, ada layar produk, "
                      "dan ketika pengguna mengklik produk, akan muncul layar dengan detail produk tersebut.\n\n"
                      "Pertama, kita perlu membuat dua halaman atau 'routes' "
                      "yang ingin kita tampilkan. Selanjutnya, kita gunakan perintah "
                      "Navigator.push() untuk berpindah dari halaman pertama ke halaman kedua. "
                      "Ini seperti kita membuka halaman baru. Terakhir, kita bisa kembali dari "
                      "halaman kedua ke halaman pertama menggunakan Navigator.pop(). "
                      "Seperti menutup halaman kedua dan kembali ke halaman pertama.",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                  textAlign: TextAlign.justify,
                ),
              ),
            ),
            SizedBox(height: 20),

            // Tombol ke halaman tujuan
            Align(
              alignment: Alignment.bottomCenter,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/tujuan');
                },
                child: Text("Ke halaman tujuan >"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
