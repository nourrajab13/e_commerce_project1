import 'package:e_commerce_store/core/const/appcolors.dart';
import 'package:e_commerce_store/core/const/apptext.dart';
import 'package:e_commerce_store/features/auth/data_layer/source/auth_service.dart';
import 'package:e_commerce_store/features/auth/presentation_layer/widgets/auth_background.dart';
import 'package:e_commerce_store/features/auth/presentation_layer/widgets/auth_textformfield.dart';
import 'package:e_commerce_store/features/favorite/business_logic_layer/favorite_controller.dart';
import 'package:e_commerce_store/features/home/business_logic_layer/category_controller.dart';
import 'package:e_commerce_store/features/home/business_logic_layer/product_controller.dart';
import 'package:e_commerce_store/features/home/presentation_layer/screens/details_screen.dart';
import 'package:e_commerce_store/features/home/presentation_layer/widgets/product_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class SearchScreen extends StatelessWidget {
  SearchScreen({super.key});

  TextEditingController searchController = TextEditingController();
  AuthService authService = AuthService();
  ProductController productController  = Get.put(ProductController());
  CategoryController categoryController=Get.put(CategoryController());
  FavoriteController favoriteController = Get.put(FavoriteController());
  String? name;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.whiteColor,
      body: RefreshIndicator(
        onRefresh: ()async {
          productController.loadProducts();
          categoryController.loadCategories();
        },
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height*0.25,
                child: Stack(
                  children: [
                    AuthBackground.authBackGround(context, '  ', '  ', 0.2),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 50,horizontal: 15),
                      child: Apptext.primeryText('Search Now!', 35, Appcolors.whiteColor),
                    ),
                    Positioned(
                      top: 120,
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: 100,
                        child: AuthTextformfield.textFormFieldWidget(10,searchController,TextInputType.webSearch,'Search here...',(value) {
                          if(productController.pivot.value==100)
                          {
                          productController.loadProducts(searchText: value);
                          }
                          else{
                          productController.loadProducts(searchText: value,categoryId: categoryController.categories[productController.pivot.value].id);
                          }
                        },),
                    )),
                  ],
                ),
              ),
              Row(
                children: [
                  SizedBox(width: 10,),
                  Apptext.primeryText('Categories', 20, Appcolors.primeryColor),
                ],
              ),
              Row(
                children: [
                  Obx((){
                    bool isSelected = productController.pivot.value==100;
                      return InkWell(
                        splashColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () {
                                    productController.pivot.value=100;
                                    productController.loadProducts();
                                  },
                                  child: AnimatedContainer(
                                    alignment: Alignment.center,
                            duration: Duration(milliseconds: 300), 
                            curve: Curves.easeOut, 
                            height: 60, 
                            width: isSelected ? 90 : 85,
                            margin: EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              border: Border.all(color: Appcolors.primeryColor),
                              color: isSelected ? Appcolors.secondColor : Appcolors.whiteColor,
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: [
                                if (isSelected)
                      BoxShadow(
                        color: Appcolors.secondColor,
                        blurRadius: 12,
                        offset: Offset(0, 4),
                      ),
                              ],
                            ),
                            child: Apptext.secondText('All',20,isSelected ? Appcolors.whiteColor : Appcolors.primeryColor,
                            ),
                          ),
                      );
                    }
                  ),
                  SizedBox(
                    height: 80,
                    width: MediaQuery.of(context).size.width*0.65,
                    child: Obx(() {
                      if(categoryController.isloading.value)
                      {
                        return Center(
                          child: SizedBox(
                            width: 10,
                            height: 10,
                            child: CircularProgressIndicator(strokeWidth: 3)),
                        );
                      }
                        else if(categoryController.categories.isEmpty)
                  {
                    return Image.asset('assets/images/home.png',fit: BoxFit.fitHeight,);
                  }
                      else{
                        return ListView.builder(
                      itemCount: categoryController.categories.length,
                      padding: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return Obx((){
                          bool isSelected = productController.pivot.value==index;
                            return InkWell(
                              splashColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                              onTap: () {
                                productController.pivot.value=index;
                                productController.loadProducts(categoryId: categoryController.categories[index].id);
                              },
                              child: AnimatedContainer(
                        duration: Duration(milliseconds: 300),
                        curve: Curves.easeOut, 
                        height: isSelected ? 70 : 60,
                        padding: EdgeInsets.symmetric(horizontal: isSelected?10:5),
                        margin: EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          border: Border.all(color: Appcolors.primeryColor),
                          color: isSelected ? Appcolors.secondColor : Appcolors.whiteColor,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            if (isSelected)
                  BoxShadow(
                    color: Appcolors.secondColor,
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                          ],
                        ),
                        child: Row(
                          spacing: 5,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                  height: 50, width: 50,
                  child: Image.network(categoryController.categories[index].image, fit: BoxFit.fitHeight),
                            ),
                            Apptext.secondText(
                  categoryController.categories[index].name,
                  15,
                  isSelected ? Appcolors.whiteColor : Appcolors.primeryColor,
                            )
                          ],
                        ),
                      ),
                            );
                          }
                        );
                      },
                      );
                      }
                    },)
                  ),
                ],
              ),
              Obx(() {
                if(productController.isloading.value)
                {
                  return CircularProgressIndicator();
                }
                  else if(productController.products.isEmpty)
                  {
                    return Image.asset('assets/images/search.png',fit: BoxFit.fitHeight,);
                  }
                else{
                  return  SizedBox(
                width: MediaQuery.of(context).size.width,
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,childAspectRatio: 0.8),
                  itemCount: productController.products.length,
                  padding: EdgeInsets.symmetric(vertical: 20,horizontal: 10),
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
                  },),
              );
                }
              },),
            ],
          ),
        ),
      ),
    );
  }
}