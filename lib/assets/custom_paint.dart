import 'package:flutter/material.dart';
import 'dart:math'; // Untuk Random
import '../chat_screen.dart'; // Untuk mengakses kelas Message

// Palet Warna (diimpor dari main.dart, atau definisikan ulang jika perlu)
const Color kPrimaryRed = Color(0xFFC81D1D);
const Color kOffWhite = Color(0xFFF5EEDF);
const Color kBlack = Color(0xFF000000);

// --- 1. Custom Painter untuk Gelembung Pesan ---
class MessageBubblePainter extends CustomPainter {
  final bool isMe;
  final Color bubbleColor;
  final Color borderColor;

  MessageBubblePainter({
    required this.isMe,
    required this.bubbleColor,
    required this.borderColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final fillPaint = Paint()..color = bubbleColor..style = PaintingStyle.fill;
    final borderPaint = Paint()..color = borderColor..strokeWidth = 2.0..style = PaintingStyle.stroke;
    final path = Path();

    // Bentuk gelembung pesan yang asimetris dan 'sobek'
    if (isMe) {
      // Pesan dari 'saya' (kanan)
      path.moveTo(size.width * 0.1, 0);
      path.lineTo(size.width, 0);
      path.lineTo(size.width * 0.9, size.height * 0.8);
      path.quadraticBezierTo(size.width * 0.85, size.height, size.width * 0.7, size.height);
      path.lineTo(size.width * 0.15, size.height);
      path.quadraticBezierTo(size.width * 0.05, size.height * 0.9, 0, size.height * 0.6);
      path.close();
    } else {
      // Pesan dari 'orang lain' (kiri)
      path.moveTo(size.width * 0.9, 0);
      path.lineTo(0, 0);
      path.lineTo(size.width * 0.1, size.height * 0.8);
      path.quadraticBezierTo(size.width * 0.15, size.height, size.width * 0.3, size.height);
      path.lineTo(size.width * 0.85, size.height);
      path.quadraticBezierTo(size.width * 0.95, size.height * 0.9, size.width, size.height * 0.6);
      path.close();
    }

    canvas.drawPath(path, fillPaint);
    canvas.drawPath(path, borderPaint);
  }

  @override
  bool shouldRepaint(covariant MessageBubblePainter oldDelegate) {
    return oldDelegate.isMe != isMe ||
           oldDelegate.bubbleColor != bubbleColor ||
           oldDelegate.borderColor != borderColor;
  }
}

// --- 2. Custom Painter untuk Avatar ---
class PersonaAvatarPainter extends CustomPainter {
  final int seed;

  PersonaAvatarPainter({required this.seed});

  @override
  void paint(Canvas canvas, Size size) {
    final random = Random(seed);
    final borderPaint = Paint()..color = kOffWhite..strokeWidth = 2.0..style = PaintingStyle.stroke;
    final fillPaint = Paint()..color = kBlack..style = PaintingStyle.fill;
    final path = Path();

    // Bentuk avatar asimetris dengan sedikit keacakan
    path.moveTo(size.width * 0.2, size.height * 0.05);
    path.quadraticBezierTo(size.width * 0.05, size.height * 0.2, 0, size.height * 0.5);
    path.lineTo(0, size.height * (0.8 + random.nextDouble() * 0.1)); // Keacakan di sisi kiri bawah
    path.quadraticBezierTo(size.width * 0.2, size.height, size.width * 0.5, size.height);
    path.lineTo(size.width * (0.8 + random.nextDouble() * 0.1), size.height); // Keacakan di sisi kanan bawah
    path.quadraticBezierTo(size.width, size.height * 0.8, size.width, size.height * 0.5);
    path.quadraticBezierTo(size.width * 0.95, size.height * 0.2, size.width * 0.8, 0);
    path.close();

    canvas.drawPath(path, fillPaint);
    canvas.drawPath(path, borderPaint);
  }

  @override
  bool shouldRepaint(covariant PersonaAvatarPainter oldDelegate) {
    return oldDelegate.seed != seed;
  }
}

// --- 3. Clipper untuk Memotong Gambar Avatar Sesuai Bentuk Kustom ---
class PersonaAvatarClipper extends CustomClipper<Path> {
  final int seed;

  PersonaAvatarClipper({required this.seed});

  @override
  Path getClip(Size size) {
    final random = Random(seed);
    final path = Path();

    path.moveTo(size.width * 0.2, size.height * 0.05);
    path.quadraticBezierTo(size.width * 0.05, size.height * 0.2, 0, size.height * 0.5);
    path.lineTo(0, size.height * (0.8 + random.nextDouble() * 0.1));
    path.quadraticBezierTo(size.width * 0.2, size.height, size.width * 0.5, size.height);
    path.lineTo(size.width * (0.8 + random.nextDouble() * 0.1), size.height);
    path.quadraticBezierTo(size.width, size.height * 0.8, size.width, size.height * 0.5);
    path.quadraticBezierTo(size.width * 0.95, size.height * 0.2, size.width * 0.8, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant PersonaAvatarClipper oldClipper) {
    return oldClipper.seed != seed;
  }
}

// --- 4. Custom Painter untuk Latar Belakang Cipratan ---
class SplatterBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = kOffWhite.withOpacity(0.15)..style = PaintingStyle.fill;
    final random = Random(42); // Seed tetap agar splatter tidak berubah

    // Beberapa bentuk cipratan acak
    _drawSplatter(canvas, size, paint, random, Offset(size.width * 0.1, size.height * 0.2), 50);
    _drawSplatter(canvas, size, paint, random, Offset(size.width * 0.8, size.height * 0.1), 70);
    _drawSplatter(canvas, size, paint, random, Offset(size.width * 0.3, size.height * 0.6), 60);
    _drawSplatter(canvas, size, paint, random, Offset(size.width * 0.9, size.height * 0.8), 80);
  }

  void _drawSplatter(Canvas canvas, Size size, Paint paint, Random random, Offset center, double baseRadius) {
    final path = Path();
    path.moveTo(center.dx + baseRadius, center.dy);

    for (int i = 0; i < 10; i++) {
      final angle = (i * 36.0) * (pi / 180);
      final radius = baseRadius + (random.nextDouble() * 20 - 10); // Variasi radius
      final x = center.dx + radius * cos(angle);
      final y = center.dy + radius * sin(angle);
      path.lineTo(x, y);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant SplatterBackgroundPainter oldDelegate) => false;
}

// --- 5. Custom Painter untuk Garis Penghubung Avatar (Versi Sederhana) ---
class ConnectingLinePainter extends CustomPainter {
  final List<Message> messages;

  ConnectingLinePainter({required this.messages});

  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = kOffWhite
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke;
    
    final path = Path();
    
    // Titik awal garis (misal, sedikit di bawah header)
    double currentY = 80; // Sesuaikan ini agar garis dimulai lebih akurat

    // Asumsi: setiap pesan punya tinggi sekitar 80-100 unit
    // Ini adalah versi statis. Untuk versi dinamis, Anda perlu mengukur posisi widget
    // yang sebenarnya (misal dengan GlobalKey)
    for (int i = 0; i < messages.length; i++) {
      final message = messages[i];
      final random = Random(message.hashCode); // Seed unik per pesan

      double avatarCenterX = message.isMe ? size.width - 16 - 25 : 16 + 25; // x-posisi tengah avatar
      double lineOffset = 30 + random.nextDouble() * 20; // Offset acak untuk zig-zag

      if (i == 0) {
        // Mulai garis dari avatar pertama
        path.moveTo(avatarCenterX, currentY);
      } else {
        // Garis zig-zag ke avatar berikutnya
        if (message.isMe) { // Dari kiri ke avatar kanan
          path.quadraticBezierTo(
            avatarCenterX - lineOffset, currentY + 40, // Control point
            avatarCenterX, currentY + 80 // End point
          );
        } else { // Dari kanan ke avatar kiri
          path.quadraticBezierTo(
            avatarCenterX + lineOffset, currentY + 40, // Control point
            avatarCenterX, currentY + 80 // End point
          );
        }
      }
      currentY += 80; // Perkiraan tinggi satu baris pesan + padding
    }

    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant ConnectingLinePainter oldDelegate) => true; // Agar selalu repaint saat data pesan berubah
}