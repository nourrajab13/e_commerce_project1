import 'package:e_commerce_store/core/const/appcolors.dart';
import 'package:e_commerce_store/core/const/apptext.dart';
import 'package:e_commerce_store/features/cart/business_logic_layer/cart_controller.dart';
import 'package:e_commerce_store/features/home/business_logic_layer/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class DetailsScreen extends StatelessWidget {
  DetailsScreen({super.key, required this.index});

  int index;
  ProductController productController = Get.put(ProductController());
  CartController cartController = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.whiteColor,
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Stack(
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height*0.40,
              child: Image.network(productController.products[index].image,fit: BoxFit.cover,),
            ),
            Positioned(
              bottom: 0,
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height*0.65,
                decoration: BoxDecoration(
                  border: Border.all(color: Color.fromARGB(255, 75, 59, 124)),
                  color: Appcolors.forthColor,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(50)),
                  boxShadow: [
                  BoxShadow(blurRadius: 1,color: Appcolors.thirdColor)
                ]
                ),
                child: Column(
                  spacing: 20,
                  children: [
                    Expanded(
                      flex: 1,
                      child: Apptext.primeryText(productController.products[index].name, 25, Color.fromARGB(255, 75, 59, 124))),
                    Expanded(
                      flex: 3,
                      child: Apptext.secondText(productController.products[index].description, 16, Colors.black)),
                   
                    Expanded(flex: 3,child: SizedBox())
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              child: Container(
                 width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height*0.35,
                padding: EdgeInsets.only(top: 35),
                alignment: Alignment.topCenter,
                decoration: BoxDecoration(
                  border: Border.all(color: Color.fromARGB(255, 75, 59, 124)),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(50)),
                  color: Appcolors.newColor,
                  boxShadow: [
                    BoxShadow(blurRadius: 5,color: Appcolors.secondColor)
                  ]
                ),
                child:  Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: IconButton(onPressed: () {
                        if(productController.products[index].quantity>1)
                        {
                          productController.products[index].quantity=productController.products[index].quantity-1;
                          productController.products.refresh();
                        }
                      }, icon: Icon(Icons.remove,color: Color.fromARGB(255, 75, 59, 124),)),
                    ),
                    Expanded(
                      flex: 1,
                      child: Obx((){
                          return Apptext.primeryText('${productController.products[index].quantity}', 25, Appcolors.forthColor);
                        }
                      )),
                    Expanded(
                      flex: 1,
                      child: IconButton(onPressed: () {
                        if(productController.products[index].quantity<100)
                        {
                          productController.products[index].quantity=productController.products[index].quantity+1;
                          productController.products.refresh();
                        }
                      }, icon: Icon(Icons.add,color: Color.fromARGB(255, 75, 59, 124),)),
                    ),
                  ],
                ),
              )),
            Positioned(
              bottom: 0,
              right: MediaQuery.of(context).size.width*0.15,
              child: Container(
                width: MediaQuery.of(context).size.width*0.7,
                height: MediaQuery.of(context).size.height*0.22,
                decoration: BoxDecoration(
                  border: Border.all(color: Color.fromARGB(255, 75, 59, 124)),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(50)),
                  color: Appcolors.secondColor,
                  boxShadow: [
                    BoxShadow(blurRadius: 5,color: Appcolors.secondColor)
                  ]
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 30),
                  child: Obx((){
                      return Apptext.primeryText('${productController.products[index].price*productController.products[index].quantity} SyP', 20, Appcolors.forthColor);
                    }
                  ),
                ),
              )
            ),
            Positioned(
            bottom: 0,
            child: InkWell(
              onTap: () {
                cartController.addToCart(productController.products[index].id, productController.products[index].quantity);
              },
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height*0.12,
                decoration: BoxDecoration(
                  border: Border.all(color: Color.fromARGB(255, 75, 59, 124)),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(50)),
                  color: Appcolors.yellowColor.withValues(alpha: 0.9),
                  boxShadow: [
                    BoxShadow(blurRadius: 5,color: Appcolors.secondColor)
                  ]
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Apptext.primeryText('Add to Cart ', 25, Appcolors.whiteColor),
                    Icon(Icons.shopping_cart_rounded,color: Appcolors.whiteColor,)
                  ],
                ),
              ),
            ) )
          ],
        ),
      ),
    );
  }
}