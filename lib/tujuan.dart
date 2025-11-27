import 'package:flutter/material.dart';

class TujuanPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red,
      appBar: AppBar(
        title: Text("Ini Halaman Tujuan"),
        backgroundColor: Colors.red,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Gambar pulau di tengah
            Center(
              child: Image.asset(
                'assets/icon/summer-holidays.png',
                width: 150,
              ),
            ),
            SizedBox(height: 20),

            // Narasi
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  "Untuk berpindah ke halaman baru, gunakan metode Navigator.push(). "
                      "Metode push() akan menambahkan Route ke dalam tumpukan Route yang dikelola oleh Navigator. "
                      "Route ini dapat dibuat secara kustom atau menggunakan MaterialPageRoute, "
                      "yang memiliki animasi transisi sesuai dengan platform yang digunakan.\n\n"
                      "Untuk menutup halaman kedua dan kembali ke halaman pertama, gunakan metode Navigator.pop(). "
                      "Metode pop() akan menghapus Route saat ini dari tumpukan Route yang dikelola oleh Navigator.",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                  textAlign: TextAlign.justify,
                ),
              ),
            ),
            SizedBox(height: 20),

            // Tombol kembali ke home
            Align(
              alignment: Alignment.bottomCenter,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("< Kembali ke home"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
