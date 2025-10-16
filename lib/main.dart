import 'package:flutter/material.dart';
import 'login_screen.dart'; // Impor file login_screen.dart

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Persona 5 Style App',
      // Menggunakan font 'Persona' sebagai font default di seluruh aplikasi
      theme: ThemeData(
        fontFamily: 'Persona',
        // Atur warna hint agar lebih terlihat di latar belakang gelap
        hintColor: Colors.white54,
      ),
      home: const LoginScreen(),
    );
  }
}