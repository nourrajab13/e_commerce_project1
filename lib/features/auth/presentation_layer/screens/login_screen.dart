import 'package:e_commerce_store/core/const/appcolors.dart';
import 'package:e_commerce_store/core/const/apptext.dart';
import 'package:e_commerce_store/features/auth/business_logic_layer/auth_controller.dart';
import 'package:e_commerce_store/features/auth/presentation_layer/screens/signup_screen.dart';
import 'package:e_commerce_store/features/auth/presentation_layer/widgets/auth_background.dart';
import 'package:e_commerce_store/features/auth/presentation_layer/widgets/auth_elevatedbutton.dart';
import 'package:e_commerce_store/features/auth/presentation_layer/widgets/auth_textformfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  TextEditingController phoneController = TextEditingController();
  AuthController authController = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.whiteColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            AuthBackground.authBackGround(context,'Login','Welcome back!',0.5),
            AuthTextformfield.textFormFieldWidget(60,phoneController,TextInputType.phone,'phone',(value) {
              
            },),
            Obx(() {
              if(authController.isLoading.value)
              {
                return const CircularProgressIndicator();
              }
              else{
                return AuthElevatedbutton.authElevatedButton(context,'Login',() {
                  authController.login(phoneController.text);
                },);
              }
            },),
            SizedBox(height: 40,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Apptext.secondText('Don\'t have an account? ', 16, Colors.black),
                InkWell(
                  onTap: () {
                    Get.off(SignupScreen());
                  },
                  child: Apptext.primeryText('Signup', 16, Appcolors.yellowColor))
              ],
            )
          ],
        ),
      ),
    );
  }

}