import 'package:flutter/material.dart';
import 'profile_avatar.dart';
import 'profile_info.dart';
import 'profile_socials.dart';

class ProfileCard extends StatefulWidget {
  const ProfileCard({super.key});

  @override
  State<ProfileCard> createState() => _ProfileCardState();
}

class _ProfileCardState extends State<ProfileCard>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 200),
        scale: _isPressed ? 1.05 : 1.0,
        child: Container(
          width: 360,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.purpleAccent.withOpacity(0.4),
                Colors.blueAccent.withOpacity(1),
                Colors.pinkAccent.withOpacity(0.4),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.purpleAccent.withOpacity(0.9),
                blurRadius: 25,
                spreadRadius: 2,
              ),
              BoxShadow(
                color: Colors.blueAccent.withOpacity(1),
                blurRadius: 40,
                spreadRadius: -5,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              ProfileAvatar(),
              SizedBox(height: 30),
              ProfileInfo(isNeon: true),
              SizedBox(height: 30),
              ProfileSocials(isNeon: true),
            ],
          ),
        ),
      ),
    );
  }
}
