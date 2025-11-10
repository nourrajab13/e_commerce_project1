import 'dart:developer';

import 'package:e_commerce_store/features/auth/data_layer/source/auth_service.dart';
import 'package:e_commerce_store/features/auth/presentation_layer/screens/otp_screen.dart';
import 'package:e_commerce_store/features/home/presentation_layer/screens/super_home.dart';
import 'package:get/get.dart';

class AuthController extends GetxController{

  final AuthService _authService = AuthService();
  RxBool isLoading = false.obs;

  Future <void> login (String phone) async
  {
    try{
    isLoading.value=true;
    bool success = await _authService.login(phone: phone);
    if(success)
    {
      isLoading.value=false;
      Get.snackbar('phone is exsisted', 'you will resive a code message');
      Get.off(OtpScreen(phone: phone,));

    }
    else{
      log('Failed');
    }
    }catch(e){
      isLoading.value=false;
       Get.snackbar('Login Failed', e.toString());
    }

  }

   Future <void> otp (String phone,String otp) async
  {
    try{
    isLoading.value=true;
    bool success = await _authService.otp(phone: phone,otp: otp);
    if(success)
    {
      isLoading.value=false;
      Get.snackbar('Login successfuly', 'Welcome!');
      Get.off(SuperHome());

    }
    else{
      log('Failed');
    }
    }catch(e){
      isLoading.value=false;
       Get.snackbar('Login Failed', e.toString());
    }


  }

  Future <void> signup (String phone,String email, String name) async
  {
    try{
    isLoading.value=true;
    bool success = await _authService.signup(name: name,phone: phone,email: email);
    if(success)
    {
      isLoading.value=false;
      Get.snackbar('Your information accepted', 'you will resive a code message');
      Get.off(OtpScreen(phone: phone,));

    }
    else{
      log('Failed');
    }
    }catch(e){
      isLoading.value=false;
       Get.snackbar('Signup Failed', e.toString());
    }


  }
}