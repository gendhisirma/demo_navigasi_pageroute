import 'package:flutter/material.dart';
import 'home.dart';
import 'tujuan.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Navigasi Antar Halaman',
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/tujuan': (context) => TujuanPage(),
      },
    );
  }
}
