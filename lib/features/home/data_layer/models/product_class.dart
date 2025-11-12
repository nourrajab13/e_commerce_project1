import 'package:e_commerce_store/features/home/data_layer/models/category_class.dart';

class ProductClass {
  int id;
  String name;
  String description;
  num price;
  bool isfavorite;
  String image;
  int quantity;
  CategoryClass categoryClass;

  ProductClass({
    required this.id, 
    required this.name, 
    required this.description, 
    required this.image, 
    required this.isfavorite, 
    required this.price,
    required this.quantity,
    required this.categoryClass
  });

  factory ProductClass.fromJson(Map<String,dynamic>json)
  {
    return ProductClass(
      id: json["id"], 
      name: json["name"], 
      description: json["description"], 
      image: json["image"], 
      isfavorite: json["is_favorite"],
      price: json["price"],
      quantity: 1,
      categoryClass:json["category"]!=null?
       CategoryClass.fromJson(json["category"])
       :CategoryClass(id: 0, name:'', image: '')
    );
  }
  

  static List<ProductClass>fromJsonList(Map<String,dynamic>json)
  {
    List<ProductClass>list=[];

    json["data"].forEach((e)=>list.add(ProductClass.fromJson(e)));
    
    return list;
  }

}