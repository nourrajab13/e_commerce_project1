import 'package:e_commerce_store/features/home/data_layer/models/product_class.dart';

class FavoriteClass {
  int id;
  ProductClass productClass;

  FavoriteClass({
    required this.id, 
    required this.productClass
  });

  factory FavoriteClass.fromJson(Map<String,dynamic>json)
  {
    return FavoriteClass(
      id: json["id"], 
      productClass: ProductClass.fromJson(json["product"])
    );
  }
  

   static List<FavoriteClass>fromFavJsonList(Map<String,dynamic>json)
  {
    List<FavoriteClass>list=[];

    json["data"].forEach((e)=>list.add(FavoriteClass.fromJson(e)));
    
    return list;
  }

}