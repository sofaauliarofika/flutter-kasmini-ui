import 'package:flutter/material.dart';
import '../theme.dart';
import '../app_state.dart';
import '../models/product.dart';

class ProductPickerScreen extends StatefulWidget {
  const ProductPickerScreen({super.key});

  @override
  State<ProductPickerScreen> createState() => _ProductPickerScreenState();
}

class _ProductPickerScreenState extends State<ProductPickerScreen> {
  String q = "";
  String tab = "Product"; // "Product" / "Kategori"

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KasminiTheme.bg,
      body: SafeArea(
        child: Column(
          children: [
            // header hijau rounded
            Container(
              height: 92,
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
              decoration: const BoxDecoration(
                color: KasminiTheme.green,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(36)),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        "Kelola Product",
                        style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900),
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // tab pill
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(28),
                        onTap: () => setState(() => tab = "Product"),
                        child: Container(
                          margin: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: tab == "Product" ? Colors.white : Colors.transparent,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            "Product",
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              color: tab == "Product" ? Colors.black : Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(28),
                        onTap: () => setState(() => tab = "Kategori"),
                        child: Container(
                          margin: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: tab == "Kategori" ? Colors.white : Colors.transparent,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            "Kategori",
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              color: tab == "Kategori" ? Colors.black : Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            // search
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Container(
                height: 48,
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
                child: TextField(
                  onChanged: (v) => setState(() => q = v),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: "Search",
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // list products
            Expanded(
              child: ValueListenableBuilder<List<Product>>(
                valueListenable: AppState.products,
                builder: (_, list, __) {
                  List<Product> filtered = list;

                  if (tab == "Kategori") {
                    // kalau tab kategori, tampilkan semua tapi grouping sederhana lewat search
                    // (biar tidak merubah UI dulu)
                  }

                  if (q.trim().isNotEmpty) {
                    final qq = q.toLowerCase();
                    filtered = filtered.where((p) {
                      return p.name.toLowerCase().contains(qq) || p.category.toLowerCase().contains(qq);
                    }).toList();
                  }

                  if (filtered.isEmpty) {
                    return const Center(
                      child: Text("Produk belum ada", style: TextStyle(fontWeight: FontWeight.w800)),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(14, 4, 14, 14),
                    itemCount: filtered.length,
                    itemBuilder: (_, i) {
                      final p = filtered[i];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: InkWell(
                          onTap: () => Navigator.pop(context, p),
                          child: Container(
                            height: 86,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Row(
                              children: [
                                // kiri blok hijau + photo
                                Container(
                                  width: 110,
                                  height: double.infinity,
                                  decoration: const BoxDecoration(
                                    color: KasminiTheme.green,
                                    borderRadius: BorderRadius.horizontal(left: Radius.circular(18)),
                                  ),
                                  child: Center(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(Icons.camera_alt_outlined, color: Colors.black, size: 22),
                                        const SizedBox(height: 6),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(14),
                                          ),
                                          child: const Text("Photo", style: TextStyle(fontWeight: FontWeight.w900)),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 12),

                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        p.name.toUpperCase(),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                                      ),
                                      const SizedBox(height: 4),
                                      Text("Stok : ${p.stock}", style: const TextStyle(fontWeight: FontWeight.w700)),
                                      const SizedBox(height: 2),
                                      Text("Rp. ${p.price}", style: const TextStyle(fontWeight: FontWeight.w900)),
                                    ],
                                  ),
                                ),

                                const SizedBox(width: 8),
                                // kanan icon delete (UI aja)
                                Padding(
                                  padding: const EdgeInsets.only(right: 12),
                                  child: Icon(Icons.delete, color: Colors.red.shade400),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            // tombol bawah (tetap gaya kamu)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
              child: SizedBox(
                height: 56,
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: KasminiTheme.green,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                    elevation: 0,
                  ),
                  onPressed: () {},
                  child: const Text(
                    "Tambah Product",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
