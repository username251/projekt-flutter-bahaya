import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileInfo extends StatelessWidget {
  final bool isNeon;
  const ProfileInfo({super.key, this.isNeon = false});

  @override
  Widget build(BuildContext context) {
    final textColor = isNeon ? Colors.cyanAccent : Colors.white;

    return Column(
      children: [
        Text(
          "John Lennon",
          style: GoogleFonts.orbitron(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: textColor,
            shadows: isNeon
                ? [
                    Shadow(
                      color: Colors.cyanAccent.withOpacity(0.8),
                      blurRadius: 20,
                    ),
                  ]
                : [],
          ),
        ),
        Text(
          "Guru SMK Airlangga",
          style: GoogleFonts.orbitron(
            fontSize: 15,
            fontWeight: FontWeight.w400,
            color: Colors.redAccent,
            shadows: isNeon
                ? [
                    Shadow(
                      color: Colors.pinkAccent.withOpacity(0.8),
                      blurRadius: 15,
                    ),
                  ]
                : [],
          ),
        ),
      ],
    );
  }
}
