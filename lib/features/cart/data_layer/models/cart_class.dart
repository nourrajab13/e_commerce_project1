import 'package:e_commerce_store/features/home/data_layer/models/product_class.dart';

class CartClass {
  int id;
  int quantity;
  ProductClass productClass;

  CartClass({required this.id, required this.quantity, required this.productClass});

  factory CartClass.fromJson(Map<String,dynamic>json)
  {
    return CartClass(
      id: json["id"], 
      quantity: json["quantity"], 
      productClass: ProductClass.fromJson(json["product"])
      );
  }

  static List<CartClass>fromCartJsonList(Map<String,dynamic>json){
    List <CartClass> list=[];

    json["data"].forEach((e)=>list.add(CartClass.fromJson(e)));

    return list;
    
  }

}