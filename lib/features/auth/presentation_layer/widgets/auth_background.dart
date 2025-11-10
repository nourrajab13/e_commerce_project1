import 'package:e_commerce_store/core/const/appcolors.dart';
import 'package:e_commerce_store/core/const/apptext.dart';
import 'package:flutter/material.dart';

class AuthBackground {
  static Container authBackGround(BuildContext context,String firstText, String secondText, double height) {
    return Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height*height,
            alignment: Alignment.bottomCenter,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [
                Appcolors.primeryColor, Appcolors.secondColor
              ],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft
              ),
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(70))
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Apptext.primeryText(firstText, 40, Appcolors.whiteColor),
                Apptext.primeryText(secondText, 20, Appcolors.whiteColor),
                SizedBox(height: 50,)
              ],
            ),
          );
  }
}