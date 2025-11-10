import 'package:flutter/cupertino.dart';

class Apptext {

static Widget primeryText (String text, double fontSize, Color color){
  return Text(text,
  textAlign: TextAlign.center,
   style: 
  TextStyle(
    fontSize: fontSize,
    fontWeight: FontWeight.bold,
    color: color
  ),);
}

static Widget secondText (String text, double fontSize, Color color){
  return Text(text,
  textAlign: TextAlign.center,
   style: 
  TextStyle(
    fontSize: fontSize,
    color: color
  ),);
}

}