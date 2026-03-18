enum CatalogCategory {
  phones('Phones'),
  laptops('Laptops'),
  headphones('Headphones'),
  watches('Watches'),
  tablets('Tablets'),
  cameras('Cameras'),
  accessories('Accessories'),
  gaming('Gaming');

  const CatalogCategory(this.displayName);
  final String displayName;
}

class Item {
  final String id;
  final String name;
  final String desc;
  final double price;
  final String color;
  final String image;
  final CatalogCategory category;
  bool isFavorite;
  int cartQuantity;

  Item({
    required this.id,
    required this.name,
    required this.desc,
    required this.price,
    required this.color,
    required this.image,
    required this.category,
    this.isFavorite = false,
    this.cartQuantity = 0,
  });

  Item copyWith({
    String? id,
    String? name,
    String? desc,
    double? price,
    String? color,
    String? image,
    CatalogCategory? category,
    bool? isFavorite,
    int? cartQuantity,
  }) {
    return Item(
      id: id ?? this.id,
      name: name ?? this.name,
      desc: desc ?? this.desc,
      price: price ?? this.price,
      color: color ?? this.color,
      image: image ?? this.image,
      category: category ?? this.category,
      isFavorite: isFavorite ?? this.isFavorite,
      cartQuantity: cartQuantity ?? this.cartQuantity,
    );
  }
}
