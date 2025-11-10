import 'package:e_commerce_store/core/const/appcolors.dart';
import 'package:e_commerce_store/core/const/apptext.dart';
import 'package:flutter/material.dart';

class AuthElevatedbutton {

  static   ElevatedButton authElevatedButton(BuildContext context,String text,void Function() onPressed) {
    return ElevatedButton(
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(Appcolors.yellowColor),
              fixedSize: WidgetStatePropertyAll(Size(MediaQuery.of(context).size.width*0.85, 50))
            ),
            onPressed: onPressed, child: Apptext.primeryText(text, 22, Appcolors.whiteColor));
  }
}