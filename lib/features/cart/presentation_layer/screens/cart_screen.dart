import 'package:e_commerce_store/core/const/appcolors.dart';
import 'package:e_commerce_store/core/const/apptext.dart';
import 'package:e_commerce_store/features/auth/presentation_layer/widgets/auth_background.dart';
import 'package:e_commerce_store/features/cart/business_logic_layer/cart_controller.dart';
import 'package:e_commerce_store/features/favorite/business_logic_layer/favorite_controller.dart';
import 'package:e_commerce_store/features/home/business_logic_layer/product_controller.dart';
import 'package:e_commerce_store/features/home/presentation_layer/screens/details_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  ProductController productController = Get.put(ProductController());

  CartController cartController = Get.put(CartController());

  FavoriteController favoriteController = Get.put(FavoriteController());

  @override
  void initState() {
    cartController.loadCartProducts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    num price;
    return Scaffold(
      backgroundColor: Appcolors.whiteColor,
      body: RefreshIndicator(
        onRefresh: ()async {
        cartController.loadCartProducts();
      },
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height*0.35,
                    alignment: Alignment.bottomLeft,
                    decoration: BoxDecoration(
                      border: Border.all(color: Color.fromARGB(190, 75, 59, 124)),
                      color: Appcolors.yellowColor.withValues(alpha: 0.9),
                      borderRadius:BorderRadius.only(bottomLeft: Radius.circular(50))
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 25),
                      child: Obx((){
                        cartController.sum.value=0.0;
                      for(int i=0; i<cartController.cartProducts.length;i++)
                      {
                        price = cartController.cartProducts[i].quantity*cartController.cartProducts[i].productClass.price;
                        cartController.sum.value = cartController.sum.value + price;
                      }
                          return Apptext.primeryText('Total Price: ${cartController.sum.value}', 30, Color.fromARGB(190, 75, 59, 124));
                        }
                      ),
                    ),
                  ),
                  AuthBackground.authBackGround(context, 'Cart', 'Your cart information', 0.25),
                ],
              ),
              Obx(() {
                if(cartController.isLoading.value)
                {
                  return CircularProgressIndicator();
                }
                else if(cartController.cartProducts.isEmpty){
                  return Image.asset('assets/images/cart.png',fit: BoxFit.fitHeight,);
                }
                else{
                  return SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: cartController.cartProducts.length,
                      padding: EdgeInsets.symmetric(vertical: 20,horizontal: 28),
                    itemBuilder: (context, index) {
                    int productIndex = productController.products.indexWhere((element) => element.id==cartController.cartProducts[index].productClass.id,);
                    return Stack(
                      children: [
                        InkWell(
                          onTap: () {
                            productController.products[productIndex].quantity=1;
                          Get.to(DetailsScreen(index: productIndex));
                          },
                          child: Stack(
                            children: [
                              Container(
                                width: MediaQuery.of(context).size.width*0.85,
                                height: 150,
                                alignment: Alignment.centerRight,
                                margin: EdgeInsets.symmetric(vertical: 15),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(30)
                                ),
                                child: Container(
                                  width: MediaQuery.of(context).size.width*0.75,
                                  height: 150,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(400),
                                      bottomLeft: Radius.circular(30),
                                      bottomRight: Radius.circular(30),
                                      topRight: Radius.circular(30)),
                                    color: Appcolors.primeryColor
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 25),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      spacing: 10,
                                      children: [
                                        Apptext.primeryText(cartController.cartProducts[index].productClass.name, 18, Appcolors.whiteColor),
                                        Apptext.primeryText("Quantity: ${cartController.cartProducts[index].quantity}", 14, Appcolors.whiteColor),
                                        Apptext.secondText("${cartController.cartProducts[index].productClass.price*cartController.cartProducts[index].quantity} Syp", 14, Appcolors.whiteColor),
                                      ],
                                    ),
                                  ),
                                
                                ),
                              ),
                              Positioned(
                                top: 20,
                                left: 10,
                                child: SizedBox(
                                  height: 100,
                                  width: 100,
                                  child: Image.network(cartController.cartProducts[index].productClass.image,fit: BoxFit.cover,),
                                ),
                              )
                            ],
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          child: InkWell(
                            onTap: () {
                              cartController.removeCart(cartController.cartProducts[index].id);
                            },
                            child: Container(
                              height: 50,
                              width: 120,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: Appcolors.whiteColor,
                                border: Border.all(color: Colors.redAccent)
                              ),
                              child: Apptext.secondText('Remove from cart', 15, Colors.redAccent),
                            ),
                          ),
                        )
                      ],
                    );
                  },),
                  );
                }
              },)
              
            ],
          ),
        ),
      ),
    );
  }
}