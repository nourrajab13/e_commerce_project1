import 'package:e_commerce_store/core/const/appcolors.dart';
import 'package:e_commerce_store/features/auth/presentation_layer/widgets/auth_background.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.whiteColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            AuthBackground.authBackGround(context, '', '', 0.5)
          ],
        ),
      ),
    );
  }
}