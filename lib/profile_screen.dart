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
      backgroundColor: kPrimaryRed,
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
        iconTheme: const IconThemeData(color: kOffWhite),
      ),
      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            border: Border.all(color: kOffWhite, width: 3),
            color: kBlack.withOpacity(0.2),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: const [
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

                Text(
                  'Muhammad Alvin',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Persona1',
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: kOffWhite,
                  ),
                ),
                SizedBox(height: 8),

                Text(
                  'joker@phantom-thieves.jp',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Persona',
                    fontSize: 18,
                    color: kOffWhite,
                  ),
                ),
                SizedBox(height: 32),

                Divider(color: kOffWhite, thickness: 2),
                SizedBox(height: 16),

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

