import 'package:flutter/material.dart';
import 'dart:math';
import 'profile_screen.dart';
import 'chat_screen.dart';
import 'login_screen.dart';

// Palet Warna
const Color kPrimaryRed = Color(0xFFC81D1D);
const Color kOffWhite = Color(0xFFFFECCE);
const Color kBlack = Color(0xFF000000);

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryRed,
      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            border: Border.all(color: kOffWhite, width: 3),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header
              Container(
                color: kBlack,
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      'images/locolored.png', // Pastikan path ini benar
                      height: 50,
                    ),
                    const SizedBox(width: 16),
                    const Text(
                      'Dashboard',
                      style: TextStyle(
                        fontFamily: 'Persona1',
                        fontSize: 32,
                        color: kOffWhite,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 2. Daftar Tombol Menu dengan Navigasi
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    DashboardButton(
                      iconWidget: const Icon(
                        Icons.person,
                        color: kOffWhite,
                        size: 24,
                      ),
                      text: 'Profile',
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (context) => const ProfileScreen()),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    DashboardButton(
                      iconWidget: const Icon(
                        Icons.chat_bubble,
                        color: kOffWhite,
                        size: 24,
                      ),
                      text: 'Chat',
                      onTap: () {
                        // Navigasi ke ChatScreen yang baru
                        Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (context) => const ChatScreen()),
                        );
                      },
                    ),
                    const SizedBox(height: 20),

                    // --- 2. TOMBOL LOGOUT DITAMBAHKAN DI SINI ---
                    DashboardButton(
                      iconWidget: const Icon(
                        Icons.logout, // Icon untuk logout
                        color: kOffWhite,
                        size: 24,
                      ),
                      text: 'Logout',
                      onTap: () {
                        // 3. Logika untuk kembali ke Login Screen
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                              builder: (context) => const LoginScreen()),
                          (Route<dynamic> route) => false,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget Tombol Kustom dengan Painter yang sudah diperbaiki
class DashboardButton extends StatelessWidget {
  final Widget iconWidget;
  final String text;
  final VoidCallback onTap;

  const DashboardButton({
    super.key,
    required this.iconWidget,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CustomPaint(
        painter: PersonaButtonPainter(seed: text.hashCode),
        child: Container(
          height: 60,
          padding: const EdgeInsets.only(left: 40, right: 24),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                iconWidget,
                const SizedBox(width: 16),
                Text(
                  text,
                  style: const TextStyle(
                    fontFamily: 'Persona1',
                    color: kOffWhite,
                    fontSize: 22,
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

// CustomPainter untuk Tombol (yang sudah diperbaiki)
class PersonaButtonPainter extends CustomPainter {
  final int seed;

  PersonaButtonPainter({required this.seed});

  @override
  void paint(Canvas canvas, Size size) {
    final random = Random(seed);
    final fillPaint = Paint()
      ..color = kBlack
      ..style = PaintingStyle.fill;
    final borderPaint = Paint()
      ..color = kOffWhite
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(0, size.height * 0.8);
    path.quadraticBezierTo(
        size.width * 0.05, size.height * 0.4, size.width * 0.15, size.height * 0.1);
    path.lineTo(size.width * 0.8, 0);
    path.quadraticBezierTo(
        size.width * 0.95, size.height * 0.1, size.width, size.height * 0.4);
    final randomOffset = random.nextDouble() * 15;
    path.lineTo(size.width * 0.9, size.height - randomOffset);
    path.quadraticBezierTo(
        size.width * 0.5, size.height * 0.9, size.width * 0.15, size.height);
    path.close();

    canvas.drawPath(path, fillPaint);
    canvas.drawPath(path, borderPaint);
  }

  @override
  bool shouldRepaint(covariant PersonaButtonPainter oldDelegate) {
    return oldDelegate.seed != seed;
  }
}
