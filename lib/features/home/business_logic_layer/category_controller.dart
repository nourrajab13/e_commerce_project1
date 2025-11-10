import 'package:e_commerce_store/features/home/data_layer/models/category_class.dart';
import 'package:e_commerce_store/features/home/data_layer/source/category_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryController extends GetxController{

  final CategoryService _categoryService = CategoryService();
  RxBool isloading = false.obs;
  RxList <CategoryClass> categories = <CategoryClass>[].obs;

  Future<void> loadCategories() async {
    try {
      isloading.value = true;
      categories.value = await _categoryService.getCategories();
      isloading.value = false;
    } catch (e) {
      isloading.value = false;
      Get.snackbar(
        'Categories loading failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    }
  }
  @override
  void onInit() {
    loadCategories();
    super.onInit();
  }
}