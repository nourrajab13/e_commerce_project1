import 'package:e_commerce_store/features/cart/presentation_layer/screens/cart_screen.dart';
import 'package:e_commerce_store/features/home/presentation_layer/screens/home_screen.dart';
import 'package:e_commerce_store/features/home/presentation_layer/screens/search_screen.dart';
import 'package:e_commerce_store/features/profile/presentation_layer/screens/profile_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class NavigationBarController extends GetxController{
  RxInt pageIndex=0.obs;
  List <Widget>pages = [
    HomeScreen(),
    SearchScreen(),
    CartScreen(),
    ProfileScreen()
  ];
}