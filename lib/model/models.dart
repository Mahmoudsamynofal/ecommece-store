class Categories {
  String name;
  String image;
  Categories({this.name = " ", this.image = " "});
  Map<String, dynamic> toMap() {
    return {'name': name, 'image': image};
  }

  Categories fromMap(Map<String, dynamic> map) {
    return Categories(name: map['name'], image: map['image']);
  }
}

class Product {
  String name;
  List<String> images;
  String price;
  String description;
  String oldPrice;
  String brand;
  String category;
  String disCount;
  bool isOffer;
  

  Product({
    this.name = " ",
    this.images = const [],
    this.price = " ",
    this.description = " ",
    this.oldPrice = " ",
    this.brand = " ",
    this.category = " ",
    this.disCount = " ",
    this.isOffer = false,
   
  });
  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "images": images,
      "price": price,
      "description": description,
      "oldPrice": oldPrice,
      "brand": brand,
      "category": category,
      "disCount": disCount,
      "isOffer": isOffer,
     
    };
  }

  Product fromMap(Map<String, dynamic> map) {
    return Product(
      name: map['name'],
      images: List<String>.from(map['images']),
      price: map['price'],
      description: map['description'],
      oldPrice: map['oldPrice'],
      brand: map['brand'],
      category: map['category'],
      disCount: map['disCount'],
      isOffer: map['isOffer'],
      
    );
  }
}
