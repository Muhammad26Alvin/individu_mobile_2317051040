import 'package:flutter/material.dart';
import 'dashboard_screen.dart'; // File tujuan setelah login
import 'register_screen.dart'; // <-- IMPORT HALAMAN REGISTER DI SINI

// Palet Warna
const Color kPrimaryRed = Color(0xFFC81D1D);
const Color kOffWhite = Color(0xFFFFECCE);
const Color kBlack = Color(0xFF000000);

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // --- FUNGSI BARU UNTUK VALIDASI LOGIN ---
  void _login() {
    final String username = _usernameController.text.trim();
    final String password = _passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      // Tampilkan SnackBar jika ada field yang kosong
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: kBlack,
          content: Text(
            'Username and Password cannot be empty!',
            style: TextStyle(color: kOffWhite, fontFamily: 'Persona'),
          ),
        ),
      );
    } else {
      // Navigasi ke DashboardScreen jika semua field terisi
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const DashboardScreen()),
      );
    }
  }
  // -----------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryRed,
      // Menggunakan Stack untuk menumpuk latar belakang dinamis dan konten login
      body: Stack(
        children: [
          // Konten Login
          SafeArea(
            child: Container(
              margin: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                border: Border.all(color: kOffWhite, width: 3),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Image.asset(
                      'images/logo.png', // Path aset yang benar
                      height: 200,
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
                    const SizedBox(height: 50),
                    ElevatedButton(
                      // Panggil fungsi _login saat tombol ditekan
                      onPressed: _login,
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
                        'Login',
                        style: TextStyle(
                          fontFamily: 'Persona',
                          color: kBlack,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    // -- WIDGET BARU DITAMBAHKAN DI SINI --
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: () {
                        // Navigasi ke RegisterScreen
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const RegisterScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        'Don\'t have an account? Register',
                        style:
                            TextStyle(color: kOffWhite, fontFamily: 'Persona'),
                      ),
                    ),
                    // ------------------------------------
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Fungsi helper untuk dekorasi input field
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

// Class CustomPainter untuk menggambar bentuk diagonal
class DiagonalPainter extends CustomPainter {
  final Color color;
  final bool isReversed;

  DiagonalPainter({required this.color, this.isReversed = false});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path();

    if (isReversed) {
      // Menggambar dari kanan ke kiri bawah
      path.moveTo(size.width, 0);
      path.lineTo(size.width * 0.7, 0);
      path.lineTo(0, size.height);
      path.lineTo(size.width, size.height);
    } else {
      // Menggambar dari kiri ke kanan bawah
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

