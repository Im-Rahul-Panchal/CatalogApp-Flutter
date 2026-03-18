import '../models/item_model.dart';

abstract class CatalogService {
  Future<List<Item>> getProducts();
  Future<Item?> getProductById(String id);
}

class MockCatalogService implements CatalogService {
  static final List<Item> _products = [
    Item(
      id: "img001",
      name: "iPhone 12",
      desc: "Apple iPhone 12 with A14 Bionic chip",
      price: 999,
      color: "Black",
      image: "assets/images/iphone_12.png",
      category: CatalogCategory.phones,
    ),
    Item(
      id: "img002",
      name: "Samsung Galaxy S21",
      desc: "Samsung Galaxy S21 with Exynos 2100",
      price: 899.0,
      color: "Silver",
      image: "assets/images/samsung_galaxy_s21.png",
      category: CatalogCategory.phones,
    ),
    Item(
      id: "img003",
      name: "Google Pixel 6",
      desc: "Google Pixel 6 with Google Tensor chip",
      price: 799,
      color: "Black",
      image: "assets/images/google_pixel_6.png",
      category: CatalogCategory.phones,
    ),
    Item(
      id: "img004",
      name: "OnePlus 9 Pro",
      desc: "OnePlus 9 Pro with Snapdragon 888",
      price: 969,
      color: "Green",
      image: "assets/images/oneplus_9_pro.png",
      category: CatalogCategory.phones,
    ),
    Item(
      id: "img005",
      name: "Xiaomi Mi 11",
      desc: "Xiaomi Mi 11 flagship smartphone",
      price: 749,
      color: "Blue",
      image: "assets/images/xiaomi_mi_11.png",
      category: CatalogCategory.phones,
    ),
    Item(
      id: "img006",
      name: "MacBook Air M1",
      desc: "Apple MacBook Air with M1 chip",
      price: 999,
      color: "Gray",
      image: "assets/images/macbook_air_m1.png",
      category: CatalogCategory.laptops,
    ),
    Item(
      id: "img007",
      name: "Dell XPS 13",
      desc: "Dell XPS 13 ultrabook laptop",
      price: 1199,
      color: "Silver",
      image: "assets/images/dell_xps_13.png",
      category: CatalogCategory.laptops,
    ),
    Item(
      id: "img008",
      name: "HP Spectre x360",
      desc: "HP Spectre x360 convertible laptop",
      price: 1099,
      color: "Black",
      image: "assets/images/hp_spectre_x360.png",
      category: CatalogCategory.laptops,
    ),
    Item(
      id: "img009",
      name: "Sony WH-1000XM5",
      desc: "Sony noise cancelling headphones",
      price: 399,
      color: "Black",
      image: "assets/images/sony_wh_1000xm5.png",
      category: CatalogCategory.headphones,
    ),
    Item(
      id: "img010",
      name: "Apple AirPods Pro",
      desc: "Apple wireless earbuds with ANC",
      price: 249,
      color: "White",
      image: "assets/images/apple_airpods_pro.png",
      category: CatalogCategory.headphones,
    ),
    Item(
      id: "img011",
      name: "Apple Watch Series 8",
      desc: "Apple Watch Series 8 smartwatch",
      price: 399,
      color: "Black",
      image: "assets/images/apple_watch_series_8.png",
      category: CatalogCategory.watches,
    ),
    Item(
      id: "img012",
      name: "Samsung Galaxy Watch 5",
      desc: "Samsung smartwatch for Android",
      price: 329,
      color: "Gray",
      image: "assets/images/samsung_galaxy_watch_5.png",
      category: CatalogCategory.watches,
    ),
    Item(
      id: "img013",
      name: "iPad Pro",
      desc: "Apple iPad Pro with M2 chip",
      price: 999,
      color: "Silver",
      image: "assets/images/ipad_pro.png",
      category: CatalogCategory.tablets,
    ),
    Item(
      id: "img014",
      name: "Samsung Galaxy Tab S8",
      desc: "Samsung Galaxy Tab S8 Android tablet",
      price: 799,
      color: "Gray",
      image: "assets/images/samsung_galaxy_tab_s8.png",
      category: CatalogCategory.tablets,
    ),
    Item(
      id: "img015",
      name: "Canon EOS R6",
      desc: "Canon mirrorless professional camera",
      price: 2499,
      color: "Black",
      image: "assets/images/canon_eos_r6.png",
      category: CatalogCategory.cameras,
    ),
    Item(
      id: "img016",
      name: "Sony A7 IV",
      desc: "Sony full frame mirrorless camera",
      price: 2499,
      color: "Black",
      image: "assets/images/sony_a7_iv.png",
      category: CatalogCategory.cameras,
    ),
    Item(
      id: "img017",
      name: "Logitech MX Master 3",
      desc: "Logitech premium wireless mouse",
      price: 99,
      color: "Black",
      image: "assets/images/logitech_mx_master_3.png",
      category: CatalogCategory.accessories,
    ),
    Item(
      id: "img018",
      name: "Mechanical Keyboard",
      desc: "RGB mechanical gaming keyboard",
      price: 129,
      color: "Black",
      image: "assets/images/mechanical_keyboard.png",
      category: CatalogCategory.accessories,
    ),
    Item(
      id: "img019",
      name: "LG Ultragear Monitor",
      desc: "27 inch LG Ultragear gaming monitor",
      price: 399,
      color: "Black",
      image: "assets/images/lg_ultragear_monitor.png",
      category: CatalogCategory.accessories,
    ),
    Item(
      id: "img020",
      name: "PlayStation 5",
      desc: "Sony PlayStation 5 gaming console",
      price: 499,
      color: "White",
      image: "assets/images/playstation_5.png",
      category: CatalogCategory.gaming,
    ),
  ];

  @override
  Future<List<Item>> getProducts() async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate network
    return List.unmodifiable(_products);
  }

  @override
  Future<Item?> getProductById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      return _products.firstWhere((item) => item.id == id);
    } catch (e) {
      return null;
    }
  }
}
