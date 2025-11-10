class CategoryClass {
  int id;
  String name;
  String image;
  int categoryCount;
  CategoryClass({required this.id,required this.name,required this.image,required this.categoryCount,});

  factory CategoryClass.fromJson(Map<String,dynamic>json){
    return CategoryClass(
      id: json["id"], 
      name: json["name"], 
      image: json["image"], 
      categoryCount: json["categories_count"]
    );
  }

  static List<CategoryClass>fromJsonList(Map<String,dynamic>json)
  {
    List<CategoryClass>list=[];

    json["data"].forEach((e)=>list.add(CategoryClass.fromJson(e)));

    return list;
  }
}