import 'package:e_commerce_store/features/cart/data_layer/models/cart_class.dart';
import 'package:e_commerce_store/features/cart/data_layer/source/cart_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartController extends GetxController{
  CartService cartService = CartService();
  RxList <CartClass> cartProducts = <CartClass>[].obs;
  Rx<num> sum = (0.0).obs;

  RxBool isLoading = false.obs;

  Future <void> loadCartProducts()async{
    try{
      isLoading.value=true;
      cartProducts.value = await cartService.getCartProducts();
      isLoading.value=false;

    }catch (e) {
      isLoading.value = false;
      Get.snackbar(
        'Cart Product loading Failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    }

  }

  @override
  void onInit() {
    loadCartProducts();
    super.onInit();
  }

  Future <void> addToCart (int productId, int quantity) async{
    try{
      isLoading.value=true;
      bool success = await cartService.addToCart(productId, quantity);
      if(success){
        isLoading.value=false;
        Get.snackbar('Added to cart', '');
      }
      else{

      }
    }catch(e){
      isLoading.value=false;
      Get.snackbar('Failed', e.toString());
    }
  }

  Future <void> removeCart (int cartId) async 
  {
    try{
      isLoading.value=true;
      bool success = await cartService.removeCart(cartId);
      if(success)
      {
        isLoading.value=false;
        Get.snackbar('remove cart', '');
      }
      else{

      }
    }catch(e){
      isLoading.value=false;
      Get.snackbar('Failed', e.toString());
    }
  }

}