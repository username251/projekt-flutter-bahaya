import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ProfileSocials extends StatelessWidget {
  final bool isNeon;
  const ProfileSocials({super.key, this.isNeon = false});

  @override
  Widget build(BuildContext context) {
    final glow = [
      BoxShadow(
        color: Colors.cyanAccent.withOpacity(0.8),
        blurRadius: 20,
        spreadRadius: 2,
      ),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildIcon(FontAwesomeIcons.github, Colors.pinkAccent, glow),
        _buildIcon(FontAwesomeIcons.linkedin, Colors.purpleAccent, glow),
        _buildIcon(FontAwesomeIcons.twitter, Colors.pinkAccent, glow),
      ],
    );
  }

  Widget _buildIcon(IconData icon, Color color, List<BoxShadow> glow) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(shape: BoxShape.circle, boxShadow: glow),
      child: IconButton(
        icon: FaIcon(icon, color: color),
        onPressed: () {},
      ),
    );
  }
}
