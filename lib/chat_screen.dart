import 'package:flutter/material.dart';
import 'assets/bubble_chat.dart';      // Widget untuk gelembung chat & avatar
import 'assets/custom_paint.dart';   // Painter untuk latar belakang dan garis

// Palet Warna
const Color kPrimaryRed = Color(0xFFC81D1D);
const Color kOffWhite = Color(0xFFF5EEDF);
const Color kBlack = Color(0xFF000000);

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<Message> _messages = [
    Message(text: 'Misi selanjutnya sudah siap.', isMe: false, avatarImage: 'images/avatar_ryuji.png'),
    Message(text: 'Oke, aku akan segera ke sana.', isMe: true, avatarImage: 'images/avatar_joker.png'),
    Message(text: 'Jangan lupa bawa peralatannya.', isMe: false, avatarImage: 'images/avatar_ryuji.png'),
    Message(text: 'Paham. Sampai jumpa di sana.', isMe: true, avatarImage: 'images/avatar_joker.png'),
  ];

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
            children: [
              // Header
              _buildHeader(context),
              
              // Daftar Pesan
              Expanded(
                child: Stack(
                  children: [
                    // Garis Penghubung (versi sederhana)
                    CustomPaint(
                      painter: ConnectingLinePainter(messages: _messages),
                      child: Container(),
                    ),
                    ListView.builder(
                      padding: const EdgeInsets.all(16.0),
                      itemCount: _messages.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: MessageBubble(message: _messages[index]),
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

  Widget _buildHeader(BuildContext context) {
    return Container(
      color: kBlack,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        children: [
          // Tambahkan tombol kembali
          IconButton(
            icon: const Icon(Icons.arrow_back, color: kOffWhite),
            onPressed: () => Navigator.of(context).pop(),
          ),
          Image.asset(
            'images/logo.png',
            height: 40,
          ),
          const SizedBox(width: 12),
          const Text(
            'CHAT ROOM',
            style: TextStyle(
              fontFamily: 'PersonaMenu',
              fontSize: 28,
              color: kOffWhite,
            ),
          ),
        ],
      ),
    );
  }
}

// Kelas data untuk pesan
class Message {
  final String text;
  final bool isMe;
  final String avatarImage;

  Message({required this.text, required this.isMe, required this.avatarImage});
}