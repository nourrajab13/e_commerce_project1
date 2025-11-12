class CategoryClass {
  int id;
  String name;
  String image;
  CategoryClass({required this.id,required this.name,required this.image,});

  factory CategoryClass.fromJson(Map<String,dynamic>json){
    return CategoryClass(
      id: json["id"], 
      name: json["name"], 
      image: json["image"], 
    );
  }

  static List<CategoryClass>fromJsonList(Map<String,dynamic>json)
  {
    List<CategoryClass>list=[];

    json["data"].forEach((e)=>list.add(CategoryClass.fromJson(e)));

    return list;
  }
}