import 'package:e_commerce_store/core/const/appcolors.dart';
import 'package:e_commerce_store/features/auth/business_logic_layer/auth_controller.dart';
import 'package:e_commerce_store/features/auth/presentation_layer/widgets/auth_background.dart';
import 'package:e_commerce_store/features/auth/presentation_layer/widgets/auth_elevatedbutton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

// ignore: must_be_immutable
class OtpScreen extends StatelessWidget {
  OtpScreen({super.key,required this.phone});

  String phone;
   
   TextEditingController otpcontroller=TextEditingController();
   AuthController authController = Get.put(AuthController());

   final defaultPinTheme = PinTheme(
      width: 60,
      height: 60,
      textStyle: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Appcolors.primeryColor,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: Appcolors.primeryColor),
      ),
    );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.whiteColor,
      body: SingleChildScrollView(
        child: Column(
          spacing: 70,
          children: [
            AuthBackground.authBackGround(context, 'OTP Verfing', 'Enter your verfing code!', 0.5),
            Pinput(
              length: 5,
              defaultPinTheme: defaultPinTheme,
              controller: otpcontroller,
            ),
             Obx(() {
              if(authController.isLoading.value)
              {
                return const CircularProgressIndicator();
              }
              else{
                return AuthElevatedbutton.authElevatedButton(context,'Submit',() {
                  authController.otp(phone, otpcontroller.text);
                },);
              }
            },),
          ],
        ),
      ),
    );
  }
}