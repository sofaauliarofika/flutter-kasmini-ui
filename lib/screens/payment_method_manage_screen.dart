import 'package:flutter/material.dart';
import '../theme.dart';

class PaymentMethodManageScreen extends StatefulWidget {
  const PaymentMethodManageScreen({super.key});

  @override
  State<PaymentMethodManageScreen> createState() => _PaymentMethodManageScreenState();
}

class _PaymentMethodManageScreenState extends State<PaymentMethodManageScreen> {
  String q = "";
  final methods = ["Cash", "Transfer", "Belum Bayar"];

  @override
  Widget build(BuildContext context) {
    final filtered = methods.where((m) => m.toLowerCase().contains(q.toLowerCase())).toList();

    return Scaffold(
      backgroundColor: KasminiTheme.bg,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 80,
              decoration: const BoxDecoration(color: KasminiTheme.green),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                children: [
                  const Expanded(
                    child: Center(
                      child: Text("Kelola Metode Bayar", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22)),
                    ),
                  ),
                  IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close, color: Colors.white)),
                ],
              ),
            ),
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
                itemCount: filtered.length,
                itemBuilder: (_, i) {
                  final name = filtered[i];
                  final deletable = name != "Cash";
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    child: Container(
                      height: 64,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: Row(
                        children: [
                          Text(name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: KasminiTheme.text)),
                          const Spacer(),
                          if (deletable)
                            const Icon(Icons.delete, color: Colors.red, size: 28),
                        ],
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
                  onPressed: () {},
                  child: const Text("Tambah Metode Bayar", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
