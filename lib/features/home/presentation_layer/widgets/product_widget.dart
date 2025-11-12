import 'package:e_commerce_store/core/const/appcolors.dart';
import 'package:e_commerce_store/core/const/apptext.dart';
import 'package:e_commerce_store/features/favorite/business_logic_layer/favorite_controller.dart';
import 'package:e_commerce_store/features/home/business_logic_layer/product_controller.dart';
import 'package:e_commerce_store/features/home/data_layer/models/product_class.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class ProductWidget extends StatelessWidget {
  ProductWidget({super.key, required this.product,required this.onPressed,required this.onTap,this.favId});

  void Function() onPressed;
  void Function() onTap;
  ProductClass product;
  ProductController productController = Get.put(ProductController());
  FavoriteController favoriteController = Get.put(FavoriteController());
  int? favId;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Stack(
                          children: [
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Colors.white
                              ),
                            ),
                            Container(
                               width: 170,
                              height: 290,
                              alignment: Alignment.topLeft,
                              margin: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(150),
                                  bottomLeft: Radius.circular(20),
                                  bottomRight: Radius.circular(20),
                                  topRight: Radius.circular(20)),
                                color: Appcolors.primeryColor
                              ),
                              child: Column(
                                spacing: 10,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: 100,
                                        width: 100,
                                        child: Image.network(product.image,fit: BoxFit.fitHeight)
                                      ),
                                      IconButton(onPressed: onPressed, icon: Icon(product.isfavorite||favoriteController.favProducts.any((element) => element.productClass.id==product.id,)? Icons.favorite : Icons.favorite_border,
                                      color: product.isfavorite||favoriteController.favProducts.any((element) => element.productClass.id==product.id,)? Appcolors.yellowColor: Appcolors.forthColor,))
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Apptext.secondText(product.name, 16, Appcolors.whiteColor),
                                        Apptext.secondText(product.categoryClass.name, 16, Appcolors.whiteColor),
                                        Apptext.secondText('${product.price} SyP', 14, Appcolors.forthColor),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Positioned(
                              bottom: 10, 
                              right: 10,
                              child: Container(
                                height: 50,
                                width: 50,
                                alignment: Alignment.centerRight,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(100),
                                    bottomRight: Radius.circular(40)
                                  ),
                                  color: Appcolors.yellowColor.withValues(alpha: 0.9)
                                ),
                                child: Icon(Icons.arrow_forward_ios,size: 25,color: Appcolors.whiteColor,),
                              ))
                          ],
                        ),
    );
  }
}