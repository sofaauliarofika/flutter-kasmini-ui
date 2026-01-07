class MockProduct {
  final String id;
  final String name;
  final int stock;
  final int price;
  final String category;

  const MockProduct({
    required this.id,
    required this.name,
    required this.stock,
    required this.price,
    required this.category,
  });
}

class MockExpense {
  final String name;
  final String note;
  final int nominal;
  final String date;

  const MockExpense({required this.name, required this.note, required this.nominal, required this.date});
}

class MockTransactionItem {
  final MockProduct product;
  int qty;

  MockTransactionItem({required this.product, required this.qty});
}

class MockDB {
  static List<String> categories = ["CAT", "PRALON"];
  static List<MockProduct> products = const [
    MockProduct(id: "p1", name: "NAMA PRODUCT", stock: 10, price: 5000, category: "CAT"),
    MockProduct(id: "p2", name: "NAMA PRODUCT", stock: 20, price: 10000, category: "CAT"),
    MockProduct(id: "p3", name: "NAMA PRODUCT", stock: 7, price: 20000, category: "PRALON"),
  ];

  static List<String> payMethods = ["Cash", "Transfer", "Belum Bayar"];

  static List<MockExpense> expenses = const [];

  static List<Map<String, dynamic>> history = const [
    {
      "queue": 1,
      "cashier": "Ika",
      "date": "Senin, 01/10/2025",
      "items": 5,
      "total": 100000,
      "statusTab": "Selesai",
    }
  ];
}
