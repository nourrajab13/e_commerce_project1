import 'package:e_commerce_store/features/home/data_layer/models/product_class.dart';
import 'package:e_commerce_store/features/home/data_layer/source/product_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductController extends GetxController{
  final ProductService _productService = ProductService();
  RxBool isloading = false.obs;
  RxList <ProductClass> products = <ProductClass>[].obs;
  RxInt pivot =100.obs;
  RxInt all =0.obs;
  RxInt sliderCurrentIndex=0.obs;
  RxBool text=false.obs;

  Future<void> loadProducts({String? searchText, int? categoryId}) async {
    try {
      isloading.value = true;
      products.value = await _productService.getProducts(searchText: searchText, categoryId: categoryId);
      isloading.value = false;
    } catch (e) {
      isloading.value = false;
      Get.snackbar(
        'Product loading Failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    }
  }
  @override
  void onInit() {
    loadProducts();
    super.onInit();
  }
}