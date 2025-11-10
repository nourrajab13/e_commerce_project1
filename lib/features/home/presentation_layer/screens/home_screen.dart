import 'package:carousel_slider/carousel_slider.dart';
import 'package:e_commerce_store/core/const/appcolors.dart';
import 'package:e_commerce_store/core/const/apptext.dart';
import 'package:e_commerce_store/features/auth/data_layer/source/auth_service.dart';
import 'package:e_commerce_store/features/auth/presentation_layer/screens/login_screen.dart';
import 'package:e_commerce_store/features/auth/presentation_layer/widgets/auth_background.dart';
import 'package:e_commerce_store/features/favorite/business_logic_layer/favorite_controller.dart';
import 'package:e_commerce_store/features/favorite/presentation_layer/screens/favorite_screen.dart';
import 'package:e_commerce_store/features/home/business_logic_layer/product_controller.dart';
import 'package:e_commerce_store/features/home/presentation_layer/screens/details_screen.dart';
import 'package:e_commerce_store/features/home/presentation_layer/widgets/product_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  AuthService authService = AuthService();
  FavoriteController favoriteController = Get.put(FavoriteController());
  ProductController productController  = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.whiteColor,
        drawer: Drawer(
        backgroundColor: Appcolors.yellowColor,
        child: Column(
          children: [
            SizedBox(height: 30,),
            ListTile(
              trailing: Icon(Icons.logout,color: Appcolors.whiteColor,),
              onTap: () {
                authService.box.remove('token');
                Get.off(LoginScreen());
              },
            )
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Appcolors.whiteColor,
        automaticallyImplyLeading: false,
        flexibleSpace: AuthBackground.authBackGround(context, '  ', '  ', 0.2),
        toolbarHeight: 130,
       surfaceTintColor: Appcolors.whiteColor,
        leadingWidth: 70,
        actions: [IconButton(onPressed: () {
          favoriteController.loadFavProducts();
          Get.to(FavoriteScreen());
        }, icon: Icon(Icons.favorite,color: Appcolors.yellowColor,))],
    leading: Builder(
    builder: (context) {
      return IconButton(splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
        icon: Icon(Icons.menu, color: Appcolors.whiteColor, size: 30),
        onPressed: () {
          Scaffold.of(context).openDrawer();
        },
      );
    },
      ),
        title: Apptext.primeryText('Welcome Home!', 30, Appcolors.whiteColor),
      ),
      body: RefreshIndicator(
        onRefresh: ()async {
          productController.loadProducts();
        },
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20,),
              CarouselSlider.builder(
                itemCount: 5,
                 itemBuilder: (context, index, realIndex) {
                   return Container(
                    height: 200,
                    width: MediaQuery.of(context).size.width,
                    alignment: Alignment.bottomLeft,
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Appcolors.primeryColor
                    ),
                    child: Apptext.primeryText('Test',30, Appcolors.thirdColor),
                   );
                 },
                  options: CarouselOptions(
                    height: 200,
                    autoPlay: true,
                    autoPlayInterval: Duration(seconds: 3),
                    enlargeCenterPage: true,
                    viewportFraction: 0.8,
                    onPageChanged: (index, reason) {
                      productController.sliderCurrentIndex.value=index;
                    },
                  )
              ),
              Center(
                child: SizedBox(
                  height: 40,
                  child: ListView.builder(
                    itemCount: 5,
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.symmetric(vertical: 10),
                    itemBuilder: (context, index) {
                      return Obx((){
                          return Container(
                            height: 20,
                            width: 20,
                            margin: EdgeInsets.symmetric(vertical:productController.sliderCurrentIndex.value==index? 3:5),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Appcolors.primeryColor),
                              color:productController.sliderCurrentIndex.value==index? Appcolors.yellowColor : Appcolors.whiteColor
                            ),
                          );
                        }
                      );
                    },),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Apptext.primeryText('Special Offers', 20, Appcolors.primeryColor),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width,
                height: 240,
                child: Obx((){
                  if(productController.isloading.value)
                  {
                    return Center(child: CircularProgressIndicator());
                  }
                  else if(productController.products.isEmpty)
                  {
                    return Image.asset('assets/images/home.png',fit: BoxFit.fitHeight,);
                  }
                  else {
                     return ListView.builder(
                      itemCount: productController.products.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return Obx((){
                            return ProductWidget(product: productController.products[index],onPressed: () {
                              productController.products[index].isfavorite=!productController.products[index].isfavorite;
                              productController.products.refresh();
                              if(productController.products[index].isfavorite)
                              {
                                favoriteController.addToFav(productController.products[index].id);
                              }
                              else{
                                favoriteController.removeFav(productController.products[index].id);
                              }
                            },onTap: () {
                              productController.products[index].quantity=1;
                              Get.to(DetailsScreen(index: index));
                            },);
                          }
                        );
                      },);
                  }
                  }
                )),
            Padding(
                padding: const EdgeInsets.all(10),
                child: Apptext.primeryText('Just for you', 20, Appcolors.primeryColor),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width,
                height: 240,
                child: Obx((){
                  if(productController.isloading.value)
                  {
                    return Center(child: CircularProgressIndicator());
                  }
                    else if(productController.products.isEmpty)
                  {
                    return Image.asset('assets/images/home.png',fit: BoxFit.fitHeight,);
                  }
                  else {
                     return ListView.builder(
                      itemCount: productController.products.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return Obx((){
                            return ProductWidget(
                              product: productController.products[index],
                            onPressed: () {
                              productController.products[index].isfavorite=!productController.products[index].isfavorite;
                              productController.products.refresh();
                              if(productController.products[index].isfavorite)
                              {
                                favoriteController.addToFav(productController.products[index].id);
                              }
                              else{
                                favoriteController.removeFav(productController.products[index].id);
                              }
                            },onTap: () {
                              productController.products[index].quantity=1;
                              Get.to(DetailsScreen(index: index));
                            },);
                          }
                        );
                      },);
                  }
                  }
                )),
            ],
          ),
        ),
      ),
    );
  }
}