import 'package:e_commerce_store/core/const/appcolors.dart';
import 'package:e_commerce_store/core/const/apptext.dart';
import 'package:e_commerce_store/features/auth/business_logic_layer/auth_controller.dart';
import 'package:e_commerce_store/features/auth/presentation_layer/screens/login_screen.dart';
import 'package:e_commerce_store/features/auth/presentation_layer/widgets/auth_background.dart';
import 'package:e_commerce_store/features/auth/presentation_layer/widgets/auth_elevatedbutton.dart';
import 'package:e_commerce_store/features/auth/presentation_layer/widgets/auth_textformfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  AuthController authController =Get.put(AuthController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.whiteColor,
      body: SingleChildScrollView(
        child: Column(
          spacing: 10,
          children: [
            AuthBackground.authBackGround(context,'Signup','Welcome!',0.3),
            SizedBox(height: 20,),
            AuthTextformfield.textFormFieldWidget(10,nameController,TextInputType.name,'name',(value) {
              
            },),
            AuthTextformfield.textFormFieldWidget(10,emailController,TextInputType.emailAddress,'email',(value) {
              
            },),
            AuthTextformfield.textFormFieldWidget(10,phoneController,TextInputType.phone,'phone',(value) {
              
            },),
            SizedBox(height: 30,),
            Obx(() {
              if(authController.isLoading.value)
              {
                return const CircularProgressIndicator();
              }
              else{
                return AuthElevatedbutton.authElevatedButton(context,'Signup',() {
                  authController.signup(phoneController.text, emailController.text, nameController.text);
                },);
              }
            },),
             SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Apptext.secondText('You have an account? ', 16, Colors.black),
                InkWell(
                  onTap: () {
                    Get.off(LoginScreen());
                  },
                  child: Apptext.primeryText('Login', 16, Appcolors.yellowColor))
              ],
            )

          ],
        ),
      ),
    );
  }
}