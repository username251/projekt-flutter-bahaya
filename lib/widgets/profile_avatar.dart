import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle, 
        boxShadow: [
          BoxShadow(
            color: Colors.pinkAccent.withOpacity(0.8),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),
      child: const CircleAvatar(
        radius: 50,
        backgroundImage: AssetImage('assets/images/d8fee3f1-327f-49bf-a4a8-426e70a1aa74.webp')
      ),
    );
  }
}
