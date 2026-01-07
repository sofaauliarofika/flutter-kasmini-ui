import 'package:flutter/material.dart';
import '../theme.dart';
import '../routes.dart';
import '../widgets/kasmini_header.dart';
import '../data.dart';
import 'category_manage_screen.dart';

class ProductManageScreen extends StatefulWidget {
  const ProductManageScreen({super.key});

  @override
  State<ProductManageScreen> createState() => _ProductManageScreenState();
}

class _ProductManageScreenState extends State<ProductManageScreen> with SingleTickerProviderStateMixin {
  late TabController tab;
  String q = "";

  @override
  void initState() {
    super.initState();
    tab = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final products = MockDB.products.where((p) => p.name.toLowerCase().contains(q.toLowerCase())).toList();

    return Scaffold(
      body: Column(
        children: [
          const KasminiHeader(title: "Kelola Product"),
          Container(
            color: KasminiTheme.green,
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
            child: Container(
              height: 54,
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(18)),
              child: TabBar(
                controller: tab,
                indicator: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
                labelColor: KasminiTheme.text,
                unselectedLabelColor: Colors.white,
                labelStyle: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
                tabs: const [
                  Tab(text: "Product"),
                  Tab(text: "Kategori"),
                ],
              ),
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: tab,
              children: [
                // Product tab
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: TextField(
                        onChanged: (v) => setState(() => q = v),
                        decoration: InputDecoration(
                          hintText: "Search",
                          prefixIcon: const Icon(Icons.search),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: products.length,
                        itemBuilder: (_, i) {
                          final p = products[i];
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            child: InkWell(
                              onTap: () => Navigator.pushNamed(context, Routes.productForm, arguments: {"mode": "edit", "productId": p.id}),
                              child: Container(
                                height: 96,
                                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 110,
                                      decoration: const BoxDecoration(
                                        color: KasminiTheme.green,
                                        borderRadius: BorderRadius.only(topLeft: Radius.circular(14), bottomLeft: Radius.circular(14)),
                                      ),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          const Icon(Icons.camera_alt_outlined, color: Colors.black, size: 28),
                                          const SizedBox(height: 8),
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                                            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                                            child: const Text("Photo", style: TextStyle(fontWeight: FontWeight.w900)),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text("NAMA PRODUCT", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: KasminiTheme.text)),
                                          const SizedBox(height: 4),
                                          Text("Stok :", style: TextStyle(fontWeight: FontWeight.w800, color: KasminiTheme.text.withOpacity(0.9))),
                                          Text("Rp. ${p.price.toString()}", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: KasminiTheme.text)),
                                        ],
                                      ),
                                    ),
                                    const Padding(
                                      padding: EdgeInsets.only(right: 14),
                                      child: Icon(Icons.delete, color: Colors.red, size: 30),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: SizedBox(
                        height: 60,
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: KasminiTheme.green, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28))),
                          onPressed: () => Navigator.pushNamed(context, Routes.productForm, arguments: {"mode": "add"}),
                          child: const Text("Tambah Product", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
                        ),
                      ),
                    )
                  ],
                ),

                // Kategori tab
                const CategoryManageScreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
