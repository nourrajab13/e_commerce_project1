import 'package:e_commerce_store/core/const/apptext.dart';
import 'package:flutter/material.dart';

class AuthTextformfield {

  static  Padding textFormFieldWidget(double verNum,TextEditingController controller,TextInputType keyboardType, String label,void Function(String)? onChanged) {
    return Padding(
            padding: EdgeInsets.symmetric(horizontal: 30, vertical: verNum),
            child: TextFormField(
              onChanged: onChanged,
              controller: controller,
              keyboardType: keyboardType,
              decoration: InputDecoration(
                label: Apptext.primeryText(label, 16, Color.fromARGB(255, 67, 52, 117)),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8),borderSide: BorderSide(color: Colors.white)),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8),borderSide: BorderSide(color: Colors.white)),
                fillColor: Colors.white,
                filled: true
              ),
            ),
          );
  }
}