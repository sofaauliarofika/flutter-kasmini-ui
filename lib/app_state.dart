import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models/product.dart';

class AppState {
  // ===== Local storage keys =====
  static const String _kLastCashier = "last_cashier";
  static const String _kPins = "cashier_pins"; // "Ika:123456|Rangga:654321"
  static const String _kTotalPenjualan = "total_penjualan";
  static const String _kTotalProfit = "total_profit";
  static const String _kProducts = "products"; // JSON list

  static SharedPreferences? _prefs;

  // ===== Notifiers =====
  static final ValueNotifier<String> cashierName = ValueNotifier<String>("");
  static final ValueNotifier<int> totalPenjualan = ValueNotifier<int>(0);
  static final ValueNotifier<int> totalProfit = ValueNotifier<int>(0);

  static final ValueNotifier<List<Product>> products =
      ValueNotifier<List<Product>>(<Product>[]);

  // ===== PIN cache =====
  static final Map<String, String> cashierPin = {
    "Ika": "123456",
    "Rangga": "654321",
  };

  /// ✅ panggil ini di main() sebelum runApp()
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();

    // ===== Load pins =====
    final pinsStr = _prefs!.getString(_kPins);
    if (pinsStr != null && pinsStr.trim().isNotEmpty) {
      _decodePins(pinsStr);
    } else {
      await _prefs!.setString(_kPins, _encodePins(cashierPin));
    }

    // ===== Load last cashier (auto login) =====
    cashierName.value = _prefs!.getString(_kLastCashier) ?? "";

    // ===== Load realtime totals =====
    totalPenjualan.value = _prefs!.getInt(_kTotalPenjualan) ?? 0;
    totalProfit.value = _prefs!.getInt(_kTotalProfit) ?? 0;

    // ===== Load products =====
    final p = _prefs!.getString(_kProducts);
    if (p != null && p.trim().isNotEmpty) {
      try {
        final decoded = jsonDecode(p);
        if (decoded is List) {
          products.value = decoded
              .map((e) => Product.fromJson(Map<String, dynamic>.from(e)))
              .toList();
        }
      } catch (_) {
        products.value = <Product>[];
      }
    } else {
      // default contoh biar UI tidak kosong (boleh hapus kalau tidak mau)
      products.value = [
        Product(
          id: "p1",
          name: "NAMA PRODUCT",
          price: 5000,
          cost: 3000,
          stock: 10,
          photo: "assets/images/product.png",
          category: "Umum",
        ),
        Product(
          id: "p2",
          name: "NAMA PRODUCT",
          price: 10000,
          cost: 7000,
          stock: 8,
          photo: "assets/images/product.png",
          category: "Umum",
        ),
        Product(
          id: "p3",
          name: "NAMA PRODUCT",
          price: 20000,
          cost: 15000,
          stock: 5,
          photo: "assets/images/product.png",
          category: "Umum",
        ),
      ];
      await _saveProducts();
    }
  }

  // ===== Cashier session =====
  static Future<void> setCashier(String name) async {
    cashierName.value = name;
    await _prefs?.setString(_kLastCashier, name);
  }

  static Future<void> logout() async {
    cashierName.value = "";
    await _prefs?.remove(_kLastCashier);
  }

  static bool hasAutoLogin() => cashierName.value.trim().isNotEmpty;

  // ===== PIN per kasir =====
  static bool verifyPin(String cashier, String pin) {
    final saved = cashierPin[cashier];
    return saved != null && saved == pin;
  }

  static Future<void> updatePin(String cashier, String newPin) async {
    cashierPin[cashier] = newPin;
    await _prefs?.setString(_kPins, _encodePins(cashierPin));
  }

  // ===== Dashboard realtime =====
  static Future<void> addTransaction({
    required int harga,
    required int profit,
  }) async {
    totalPenjualan.value = totalPenjualan.value + harga;
    totalProfit.value = totalProfit.value + profit;

    await _prefs?.setInt(_kTotalPenjualan, totalPenjualan.value);
    await _prefs?.setInt(_kTotalProfit, totalProfit.value);
  }

  static Future<void> resetRealtime() async {
    totalPenjualan.value = 0;
    totalProfit.value = 0;
    await _prefs?.setInt(_kTotalPenjualan, 0);
    await _prefs?.setInt(_kTotalProfit, 0);
  }

  // ===== PRODUCTS storage =====
  static Future<void> _saveProducts() async {
    final list = products.value.map((e) => e.toJson()).toList();
    await _prefs?.setString(_kProducts, jsonEncode(list));
  }

  // ===== PRODUCTS helpers =====
  static Future<void> addProduct(Product p) async {
    products.value = [...products.value, p];
    await _saveProducts();
  }

  static Future<void> updateProduct(Product p) async {
    final list = [...products.value];
    final idx = list.indexWhere((x) => x.id == p.id);
    if (idx == -1) return;
    list[idx] = p;
    products.value = list;
    await _saveProducts();
  }

  static Future<void> deleteProduct(String id) async {
    products.value = [...products.value]..removeWhere((x) => x.id == id);
    await _saveProducts();
  }

  static Future<void> reduceStock(String productId, int qty) async {
    final idx = products.value.indexWhere((p) => p.id == productId);
    if (idx == -1) return;

    final list = [...products.value];
    final p = list[idx];

    final newStock = p.stock - qty;
    p.stock = newStock < 0 ? 0 : newStock;

    list[idx] = p;
    products.value = list;

    await _saveProducts();
  }

  // ===== Helpers PIN =====
  static String _encodePins(Map<String, String> map) {
    return map.entries.map((e) => "${e.key}:${e.value}").join("|");
  }

  static void _decodePins(String s) {
    final parts = s.split("|");
    for (final p in parts) {
      final kv = p.split(":");
      if (kv.length == 2) {
        final k = kv[0].trim();
        final v = kv[1].trim();
        if (k.isNotEmpty && v.isNotEmpty) {
          cashierPin[k] = v;
        }
      }
    }
  }
}
