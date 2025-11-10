import 'dart:developer';

import 'package:e_commerce_store/core/const/appcolors.dart';
import 'package:e_commerce_store/features/auth/presentation_layer/widgets/auth_background.dart';
import 'package:e_commerce_store/features/favorite/business_logic_layer/favorite_controller.dart';
import 'package:e_commerce_store/features/home/business_logic_layer/product_controller.dart';
import 'package:e_commerce_store/features/home/presentation_layer/screens/details_screen.dart';
import 'package:e_commerce_store/features/home/presentation_layer/widgets/product_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class FavoriteScreen extends StatelessWidget {
  FavoriteScreen({super.key});

  FavoriteController favoriteController=Get.put(FavoriteController());
  ProductController productController=Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.whiteColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                AuthBackground.authBackGround(context, 'Favorite', 'All your favorite products', 0.25),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 17),
                  child: IconButton(onPressed: () {
                    Get.back();
                  }, icon: Icon(Icons.arrow_back_ios_new,color: Appcolors.whiteColor,)),
                )
              ],
            ),
            Obx(() {
              if(favoriteController.isLoading.value)
              {
                return CircularProgressIndicator();
              }
              else if(favoriteController.favProducts.isEmpty)
              {
                log('message');
                return Image.asset('assets/images/fav.png',fit: BoxFit.fitHeight,);
              }
              else{
                return GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount:favoriteController.favProducts.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.8), 
                  itemBuilder: (context, index) {
                 //int productIndex = productController.products.indexWhere((element) => element.id==favoriteController.favProducts[index].productClass.id,);
                 log('productIndex');
                    return Obx((){
                        return ProductWidget(product: favoriteController.favProducts[index].productClass,onPressed: () {
                          favoriteController.removeFav(favoriteController.favProducts[index].productClass.id);
                          favoriteController.favProducts.refresh();
                        },onTap: () {
                          productController.products[index].quantity=1;
                          Get.to(DetailsScreen(index: index));
                        },favId: favoriteController.favProducts[index].productClass.id,);
                      }
                    );
                  },);
              }
            },)
          ],
        ),
      ),
    );
  }
}