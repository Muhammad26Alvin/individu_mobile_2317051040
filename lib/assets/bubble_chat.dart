import 'package:flutter/material.dart';
import 'custom_paint.dart'; // Impor custom painters untuk gelembung dan avatar
import '../chat_screen.dart';

const Color kPrimaryRed = Color(0xFFC81D1D);
const Color kOffWhite = Color(0xFFF5EEDF);
const Color kBlack = Color(0xFF000000);

class MessageBubble extends StatelessWidget {
  final Message message;

  const MessageBubble({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: message.isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start, // Avatar dan bubble sejajar di atas
      children: [
        if (!message.isMe) ...[
          PersonaAvatar(imagePath: message.avatarImage, seed: message.avatarImage.hashCode),
          const SizedBox(width: 8),
        ],
        
        Flexible(
          child: CustomPaint(
            // Menggambar gelembung pesan kustom
            painter: MessageBubblePainter(
              isMe: message.isMe,
              bubbleColor: message.isMe ? kBlack : kOffWhite,
              borderColor: message.isMe ? kOffWhite : kBlack,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              margin: message.isMe
                  ? const EdgeInsets.only(left: 20, top: 8, bottom: 8) // Margin kiri untuk pesan saya
                  : const EdgeInsets.only(right: 20, top: 8, bottom: 8), // Margin kanan untuk pesan orang lain
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.7, // Batasi lebar bubble
              ),
              child: Text(
                message.text,
                style: TextStyle(
                  fontFamily: 'PersonaMenu',
                  color: message.isMe ? kOffWhite : kBlack,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ),

        if (message.isMe) ...[
          const SizedBox(width: 8),
          PersonaAvatar(imagePath: message.avatarImage, seed: message.avatarImage.hashCode),
        ],
      ],
    );
  }
}

class PersonaAvatar extends StatelessWidget {
  final String imagePath;
  final int seed; // Untuk variasi bentuk avatar

  const PersonaAvatar({
    super.key,
    required this.imagePath,
    required this.seed,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: PersonaAvatarPainter(seed: seed), // Avatar kustom
      child: Container(
        width: 50,
        height: 50,
        alignment: Alignment.center,
        child: ClipPath(
          clipper: PersonaAvatarClipper(seed: seed), // Memotong gambar agar sesuai bentuk kustom
          child: Image.asset(
            imagePath,
            width: 46, // Sedikit lebih kecil dari container agar ada border
            height: 46,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}