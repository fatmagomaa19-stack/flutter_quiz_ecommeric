class ProductsModel {
  final List<Products> productitem;

  ProductsModel({required this.productitem});
  factory ProductsModel.fromJson(Map json) {
    final templist = json["data"].map<Products>((item) {
      return Products(
        name: item["name"],
        imageUrl: item["image"],
        des: item["description"],
        price: item["price"],
        id: item["id"],
      );
    }).toList();
    return ProductsModel(productitem: templist);
  }
}

class Products {
  final String name;
  final String imageUrl;
  final String des;
  final num price;
  final int id;

  Products({
    required this.name,
    required this.imageUrl,
    required this.des,
    required this.price,
    required this.id,
  });
}
