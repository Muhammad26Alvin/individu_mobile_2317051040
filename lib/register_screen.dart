import 'package:flutter/material.dart';
import 'login_screen.dart'; // Navigasi kembali ke Login Screen

// Palet Warna (dijaga konsisten dengan login screen)
const Color kPrimaryRed = Color(0xFFC81D1D);
const Color kOffWhite = Color(0xFFF5EEDF);
const Color kBlack = Color(0xFF000000);

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController(); // Field tambahan
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false; // State untuk visibility field baru

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose(); // Jangan lupa dispose controller baru
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Menggunakan struktur Stack yang sama untuk konsistensi tema
      body: Stack(
        children: [
          // Latar Belakang Dinamis Khas Persona 5
          _buildDynamicBackground(),

          // Konten Registrasi
          SafeArea(
            child: Container(
              margin: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                border: Border.all(color: kOffWhite, width: 3),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                // Menggunakan SingleChildScrollView agar tidak overflow saat keyboard muncul
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 40),
                      // Judul halaman
                      const Text(
                        'CREATE ACCOUNT',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Persona',
                          color: kOffWhite,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 50),
                      TextField(
                        controller: _usernameController,
                        style: const TextStyle(color: kOffWhite),
                        decoration: buildInputDecoration('Username'),
                      ),
                      const SizedBox(height: 25),
                      TextField(
                        controller: _passwordController,
                        obscureText: !_isPasswordVisible,
                        style: const TextStyle(color: kOffWhite),
                        decoration: buildInputDecoration(
                          'Password',
                          suffixIcon: IconButton(
                            icon: Icon(
                              _isPasswordVisible
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: kOffWhite,
                            ),
                            onPressed: () {
                              setState(() {
                                _isPasswordVisible = !_isPasswordVisible;
                              });
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 25),
                      // Input field untuk konfirmasi password
                      TextField(
                        controller: _confirmPasswordController,
                        obscureText: !_isConfirmPasswordVisible,
                        style: const TextStyle(color: kOffWhite),
                        decoration: buildInputDecoration(
                          'Confirm Password',
                          suffixIcon: IconButton(
                            icon: Icon(
                              _isConfirmPasswordVisible
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: kOffWhite,
                            ),
                            onPressed: () {
                              setState(() {
                                _isConfirmPasswordVisible =
                                    !_isConfirmPasswordVisible;
                              });
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 50),
                      ElevatedButton(
                        onPressed: () {
                          // TODO: Tambahkan validasi dan logika registrasi di sini
                          // Setelah registrasi berhasil, kembali ke halaman login
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                                builder: (context) => const LoginScreen()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kOffWhite,
                          foregroundColor: kBlack,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                            side: const BorderSide(color: kBlack, width: 2),
                          ),
                        ),
                        child: const Text(
                          'Register', // Teks tombol diubah
                          style: TextStyle(
                            fontFamily: 'Persona',
                            color: kBlack,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Tombol untuk kembali ke halaman login
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const LoginScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'Already have an account? Login',
                          style: TextStyle(color: kOffWhite, fontFamily: 'Persona'),
                        ),
                      ),
                       const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget dan fungsi helper di-copy dari login_screen agar tampilan sama persis
  Widget _buildDynamicBackground() {
    return Container(
      color: kPrimaryRed,
      child: Stack(
        children: [
          CustomPaint(
            painter: DiagonalPainter(
              color: kBlack.withOpacity(0.5),
            ),
            child: Container(),
          ),
          CustomPaint(
            painter: DiagonalPainter(
              color: kBlack.withOpacity(0.4),
              isReversed: true,
            ),
            child: Container(),
          ),
        ],
      ),
    );
  }

  InputDecoration buildInputDecoration(String label, {Widget? suffixIcon}) {
    return InputDecoration(
      filled: true,
      fillColor: kBlack,
      label: Text(label, style: const TextStyle(color: kOffWhite)),
      suffixIcon: suffixIcon,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: kOffWhite, width: 2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: kOffWhite, width: 2.5),
      ),
    );
  }
}

// Class CustomPainter juga di-copy untuk menggambar background
class DiagonalPainter extends CustomPainter {
  final Color color;
  final bool isReversed;

  DiagonalPainter({required this.color, this.isReversed = false});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path();

    if (isReversed) {
      path.moveTo(size.width, 0);
      path.lineTo(size.width * 0.7, 0);
      path.lineTo(0, size.height);
      path.lineTo(size.width, size.height);
    } else {
      path.moveTo(0, 0);
      path.lineTo(size.width * 0.3, 0);
      path.lineTo(size.width, size.height);
      path.lineTo(0, size.height);
    }

    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
