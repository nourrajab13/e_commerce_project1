import 'package:e_commerce_store/features/favorite/data_layer/models/favorite_class.dart';
import 'package:e_commerce_store/features/favorite/data_layer/source/favorite_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavoriteController extends GetxController{

  FavoriteService favoriteService = FavoriteService();
  RxList <FavoriteClass> favProducts = <FavoriteClass>[].obs;

  @override
  void onInit() {
    loadFavProducts();
    super.onInit();
  }

  RxBool isLoading = false.obs;

   Future<void> loadFavProducts() async {
    try {
      isLoading.value = true;
      favProducts.value = await favoriteService.getFavProducts();
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar(
        'FavProduct loading Failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    }
  }

  Future <void>  addToFav(int productId) async
  {
    try{
    isLoading.value=true;
    bool success = await favoriteService.addToFav(productId);
    if(success)
    {
      isLoading.value=false;
      Get.snackbar('added to fav','');
    }
    else{
    }
    }catch(e){
      isLoading.value=false;
       Get.snackbar('Failed', e.toString());
    }

  }

  Future <void>  removeFav(int productId) async
  {
    try{
    isLoading.value=true;
    bool success = await favoriteService.removeFav(productId);
    if(success)
    {
      loadFavProducts();
      isLoading.value=false;
      Get.snackbar('remove favorite','');
    }
    else{
    }
    }catch(e){
      isLoading.value=false;
       Get.snackbar('Failed', e.toString());
    }

  }

}