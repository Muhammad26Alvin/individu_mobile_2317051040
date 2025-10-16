import 'package:flutter/material.dart';

// Palet Warna yang konsisten dengan tema
const Color kPrimaryRed = Color(0xFFC81D1D);
const Color kOffWhite = Color(0xFFFFECCE);
const Color kBlack = Color(0xFF000000);

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. Latar belakang disamakan dengan halaman lain
      backgroundColor: kPrimaryRed,
      // AppBar kustom agar menyatu dengan tema
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(
            fontFamily: 'Persona1',
            color: kOffWhite,
            fontSize: 28,
          ),
        ),
        backgroundColor: kBlack,
        elevation: 0,
        iconTheme: const IconThemeData(color: kOffWhite), // Agar tombol kembali berwarna putih
      ),
      body: SafeArea(
        child: Container(
          // 2. Border putih khas Persona
          margin: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            border: Border.all(color: kOffWhite, width: 3),
            color: kBlack.withOpacity(0.2), // Sedikit transparan
          ),
          // --- PERBAIKAN DI SINI ---
          // 'const' dihapus dari Padding dan Column
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            // 3. Menggunakan Column untuk menata konten
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: const [ // 'const' di sini tidak masalah karena isinya bisa di-evaluasi
                // Avatar/Foto Profil
                CircleAvatar(
                  radius: 60,
                  backgroundColor: kOffWhite,
                  child: Icon(
                    Icons.person,
                    size: 80,
                    color: kBlack,
                  ),
                ),
                SizedBox(height: 24),

                // Nama Pengguna
                Text(
                  'Phantom Thief', // Ganti dengan nama user asli
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Persona1',
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: kOffWhite,
                  ),
                ),
                SizedBox(height: 8),

                // Email Pengguna
                Text(
                  'joker@phantom-thieves.jp', // Ganti dengan email user asli
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Persona',
                    fontSize: 18,
                    color: kOffWhite,
                  ),
                ),
                SizedBox(height: 32),

                // --- Widget yang menyebabkan error jika parent-nya const ---
                // Divider tidak memiliki constructor 'const', jadi parent-nya tidak boleh const.
                Divider(color: kOffWhite, thickness: 2),
                SizedBox(height: 16),

                // Bio/Deskripsi
                Text(
                  'Stealing hearts to make the world a better place.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontStyle: FontStyle.italic,
                    color: kOffWhite,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

