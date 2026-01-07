import 'package:flutter/material.dart';
import '../theme.dart';
import '../routes.dart';
import '../app_state.dart';
import '../models/product.dart';
import '../models/cart_item.dart';
import 'product_picker_screen.dart';

class TransactionAddScreen extends StatefulWidget {
  const TransactionAddScreen({super.key});

  @override
  State<TransactionAddScreen> createState() => _TransactionAddScreenState();
}

class _TransactionAddScreenState extends State<TransactionAddScreen> {
  final List<CartItem?> rows = [null];

  Future<void> _pickProduct(int index) async {
    final Product? picked = await Navigator.push<Product>(
      context,
      MaterialPageRoute(builder: (_) => const ProductPickerScreen()),
    );

    if (!mounted) return;
    if (picked == null) return;

    setState(() {
      rows[index] = CartItem(product: picked, qty: 1);
    });
  }

  void _inc(int index) {
    final item = rows[index];
    if (item == null) return;
    setState(() {
      if (item.qty < item.product.stock) item.qty++;
    });
  }

  void _dec(int index) {
    final item = rows[index];
    if (item == null) return;
    setState(() {
      if (item.qty > 0) item.qty--;
    });
  }

  void _removeRow(int index) {
    setState(() {
      rows.removeAt(index);
      if (rows.isEmpty) rows.add(null);
    });
  }

  int get totalQty {
    int sum = 0;
    for (final r in rows) {
      if (r != null) sum += r.qty;
    }
    return sum;
  }

  int get totalHarga {
    int sum = 0;
    for (final r in rows) {
      if (r != null) sum += r.lineTotal;
    }
    return sum;
  }

  int get totalProfit {
    int sum = 0;
    for (final r in rows) {
      if (r != null) sum += r.lineProfit;
    }
    return sum;
  }

  Future<void> _checkout() async {
    // validasi: minimal ada 1 item dengan qty>0
    final valid = rows.whereType<CartItem>().where((e) => e.qty > 0).toList();
    if (valid.isEmpty) return;

    // reduce stock
    for (final c in valid) {
      await AppState.reduceStock(c.product.id, c.qty);
    }

    // update realtime dashboard
    await AppState.addTransaction(harga: totalHarga, profit: totalProfit);

    if (!mounted) return;
    Navigator.pushNamed(context, Routes.checkout);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KasminiTheme.bg,
      body: SafeArea(
        child: Column(
          children: [
            // ===== Header =====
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
                        "Tambah Transaksi",
                        style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900),
                      ),
                    ),
                  ),
                  const Icon(Icons.qr_code_2, color: Colors.black, size: 26),
                  const SizedBox(width: 6),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // ===== List rows =====
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(14, 6, 14, 12),
                itemCount: rows.length + 1, // + area plus button
                itemBuilder: (_, i) {
                  if (i == rows.length) {
                    // tombol plus tengah
                    return Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Center(
                        child: InkWell(
                          onTap: () => setState(() => rows.add(null)),
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: KasminiTheme.green,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.add, color: Colors.white, size: 30),
                          ),
                        ),
                      ),
                    );
                  }

                  final item = rows[i];
                  return _TransactionRow(
                    index: i,
                    item: item,
                    onPick: () => _pickProduct(i),
                    onDec: () => _dec(i),
                    onInc: () => _inc(i),
                    onRemove: () => _removeRow(i),
                  );
                },
              ),
            ),

            // ===== Footer =====
            Container(
              height: 86,
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
              decoration: const BoxDecoration(
                color: KasminiTheme.green,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Total Jumlah : $totalQty",
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                        const SizedBox(height: 4),
                        Text("Total Harga : Rp. $totalHarga",
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 44,
                    width: 118,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white.withOpacity(0.45),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        elevation: 0,
                      ),
                      onPressed: _checkout,
                      child: const Text(
                        "Checkout",
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TransactionRow extends StatelessWidget {
  final int index;
  final CartItem? item;
  final VoidCallback onPick;
  final VoidCallback onDec;
  final VoidCallback onInc;
  final VoidCallback onRemove;

  const _TransactionRow({
    required this.index,
    required this.item,
    required this.onPick,
    required this.onDec,
    required this.onInc,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final unitPrice = item?.product.price ?? 0;
    final qty = item?.qty ?? 0;
    final lineTotal = (item == null) ? 0 : item!.lineTotal;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
        child: Column(
          children: [
            // dropdown row (Pilih Produk + delete)
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: onPick,
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      height: 42,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.black12.withOpacity(0.10),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              item?.product.name ?? "Pilih Produk",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontWeight: FontWeight.w900, color: KasminiTheme.text),
                            ),
                          ),
                          const Icon(Icons.arrow_drop_down, color: Colors.black54),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                InkWell(
                  onTap: onRemove,
                  child: Container(
                    width: 44,
                    height: 42,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.red.shade200),
                    ),
                    child: Icon(Icons.delete, color: Colors.red.shade400),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // price + qty controls (Rp + - qty +)
            Row(
              children: [
                Container(
                  height: 34,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE6F0E8),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: Text(
                      "Rp. ${unitPrice.toString()}",
                      style: const TextStyle(fontWeight: FontWeight.w900, color: KasminiTheme.text),
                    ),
                  ),
                ),
                const SizedBox(width: 10),

                _MiniBtn(text: "-", color: const Color(0xFFE76262), onTap: onDec),
                const SizedBox(width: 8),

                Container(
                  width: 46,
                  height: 34,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE6F0E8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    "$qty",
                    style: const TextStyle(fontWeight: FontWeight.w900, color: KasminiTheme.text),
                  ),
                ),
                const SizedBox(width: 8),

                _MiniBtn(text: "+", color: const Color(0xFFE76262), onTap: onInc),
                const SizedBox(width: 8),

                // tombol minus kecil kanan (biar mirip mock)
                _MiniBtn(text: "-", color: Colors.black12, onTap: onDec),
              ],
            ),

            const SizedBox(height: 10),

            // total line
            Row(
              children: [
                const Text("Total", style: TextStyle(fontWeight: FontWeight.w900, color: KasminiTheme.text)),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    height: 34,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6F0E8),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Rp. $lineTotal",
                      style: const TextStyle(fontWeight: FontWeight.w900, color: KasminiTheme.text),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniBtn extends StatelessWidget {
  final String text;
  final Color color;
  final VoidCallback onTap;

  const _MiniBtn({required this.text, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            fontWeight: FontWeight.w900,
            color: (color == Colors.black12) ? Colors.black54 : Colors.white,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}
