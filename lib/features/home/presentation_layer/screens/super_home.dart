import 'package:e_commerce_store/core/const/appcolors.dart';
import 'package:e_commerce_store/core/const/apptext.dart';
import 'package:e_commerce_store/features/home/business_logic_layer/navigation_bar_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class SuperHome extends StatelessWidget {
  SuperHome({super.key});

  NavigationBarController navigationBarController = Get.put(NavigationBarController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.whiteColor,
      body: Obx((){
          return navigationBarController.pages[navigationBarController.pageIndex.value];
        }
      ),
      bottomNavigationBar: Obx((){
        int index =navigationBarController.pageIndex.value;
          return BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: navigationBarController.pageIndex.value,
            onTap: (value) {
              navigationBarController.pageIndex.value=value;
            },
            showSelectedLabels: false,
            showUnselectedLabels: false,
            backgroundColor: Appcolors.whiteColor,
            items: [
              BottomNavigationBarItem(icon:
              AnimatedContainer(
                duration: Duration(milliseconds: 350),
                curve: Curves.fastOutSlowIn,
                height: 40,
                margin: EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  color: index==0? Appcolors.forthColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(20)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 4,
                  children: [
                    Icon(Icons.home),
                      AnimatedSwitcher(
        duration: Duration(milliseconds: 300),
        transitionBuilder: (child, animation) =>
            FadeTransition(opacity: animation, child: child),
        child: index == 0
            ? Apptext.secondText('Home', 16, Appcolors.primeryColor)
            : SizedBox(),
      ),
                  ],
                ),
              )
               ,label: ''),
              BottomNavigationBarItem(icon:  AnimatedContainer(
                duration: Duration(milliseconds: 350),
                curve: Curves.fastOutSlowIn,
                height: 40,
                margin: EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  color: index==1? Appcolors.forthColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(20)
                ),
                child: Row(
                  spacing: 4,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.search),
                      AnimatedSwitcher(
        duration: Duration(milliseconds: 300),
        transitionBuilder: (child, animation) =>
            FadeTransition(opacity: animation, child: child),
        child: index == 1
            ? Apptext.secondText('Search', 16, Appcolors.primeryColor)
            : SizedBox(),
      ),
                  ],
                ),
              ),label: ''),
              BottomNavigationBarItem(icon:  AnimatedContainer(
                duration: Duration(milliseconds: 350),
                curve: Curves.fastOutSlowIn,
                height: 40,
                margin: EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  color: index==2? Appcolors.forthColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(20)
                ),
                child: Row(
                  spacing: 4,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shopping_cart),
                      AnimatedSwitcher(
        duration: Duration(milliseconds: 300),
        transitionBuilder: (child, animation) =>
            FadeTransition(opacity: animation, child: child),
        child: index == 2
            ? Apptext.secondText('Cart', 16, Appcolors.primeryColor)
            : SizedBox(),
      ),
                  ],
                ),
              ),label: ''),
              BottomNavigationBarItem(icon:  AnimatedContainer(
                 duration: Duration(milliseconds: 350),
                curve: Curves.fastOutSlowIn,
                height: 40,
                margin: EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  color: index==3? Appcolors.forthColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(20)
                ),
                child: Row(
                  spacing: 4,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.person),
                     AnimatedSwitcher(
        duration: Duration(milliseconds: 300),
        transitionBuilder: (child, animation) =>
            FadeTransition(opacity: animation, child: child),
        child: index == 3
            ? Apptext.secondText('Profile', 16, Appcolors.primeryColor)
            : SizedBox(),
      ),
                  ],
                ),
              ),label: ''),
            ]
          );
        }
      ),
    );
  }
}