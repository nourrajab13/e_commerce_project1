import 'package:e_commerce_store/core/const/appcolors.dart';
import 'package:e_commerce_store/core/const/apptext.dart';
import 'package:e_commerce_store/features/auth/data_layer/source/auth_service.dart';
import 'package:e_commerce_store/features/auth/presentation_layer/screens/login_screen.dart';
import 'package:e_commerce_store/features/home/presentation_layer/screens/super_home.dart';
import 'package:e_commerce_store/features/splash/presentation_layer/widgets/custom_bg.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});

  AuthService authService =AuthService();

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 2),() {
      String? token =authService.box.read('token');
      if(token==null)
      {
        Get.off(LoginScreen());
      }
      else{
        Get.off(SuperHome());
      }
    },);
    return Scaffold(
      backgroundColor: Appcolors.primeryColor,
      body: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
              size: Size(MediaQuery.of(context).size.width, MediaQuery.of(context).size.height),
              painter: PurpleCirclesPainter(),
          ),
          Apptext.primeryText('NadKO Store', 40, Appcolors.whiteColor)
        ],
      ),
    );
  }
}