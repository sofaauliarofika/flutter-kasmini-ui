class Product {
  final String id;
  String name;
  int price;      // harga jual
  int cost;       // modal (buat profit)
  int stock;
  String? photo;  // path asset / base64 / url (untuk sekarang asset)
  String category;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.cost,
    required this.stock,
    this.photo,
    this.category = "Umum",
  });

  int get profitPerItem => price - cost;

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "price": price,
        "cost": cost,
        "stock": stock,
        "photo": photo,
        "category": category,
      };

  static Product fromJson(Map<String, dynamic> j) => Product(
        id: j["id"],
        name: j["name"],
        price: (j["price"] ?? 0) as int,
        cost: (j["cost"] ?? 0) as int,
        stock: (j["stock"] ?? 0) as int,
        photo: j["photo"],
        category: (j["category"] ?? "Umum") as String,
      );
}
