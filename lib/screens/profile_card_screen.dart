import 'package:flutter/material.dart';
import '../../widgets/profile_card.dart';

class ProfileCardScreen extends StatelessWidget {
  const ProfileCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.black87,
      body: Center(
        child: ProfileCard(),
      ),
    );
  }
}
