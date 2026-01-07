import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/kasmini_header.dart';
import '../data.dart';

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() => _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  String q = "";
  String tab = "Selesai";
  final tabs = const ["Selesai", "Belum Lunas", "Belum Bayar", "Dibatalkan"];

  @override
  Widget build(BuildContext context) {
    final items = MockDB.history.where((h) => (h["statusTab"] == tab)).toList();

    return Scaffold(
      body: Column(
        children: [
          KasminiHeader(
            title: "Riwayat Transaksi",
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.delete, color: Colors.white),
                Text("Hapus\nTransaksi", textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 12)),
              ],
            ),
          ),
          Container(
            color: KasminiTheme.green,
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
            child: Row(
              children: tabs.map((t) {
                final selected = t == tab;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: InkWell(
                      onTap: () => setState(() => tab = t),
                      child: Container(
                        height: 36,
                        decoration: BoxDecoration(
                          color: selected ? Colors.green : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        alignment: Alignment.center,
                        child: Text(t, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 12)),
                      ),
                    ),
                  ),
                );
              }).toList(),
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
              itemCount: items.length,
              itemBuilder: (_, i) {
                final h = items[i];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  child: Container(
                    height: 80,
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                    child: Row(
                      children: [
                        Container(
                          width: 70,
                          decoration: const BoxDecoration(
                            color: KasminiTheme.green,
                            borderRadius: BorderRadius.only(topLeft: Radius.circular(14), bottomLeft: Radius.circular(14)),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.shopping_basket, color: Colors.black),
                              const SizedBox(height: 6),
                              const Text("Antrian", style: TextStyle(fontWeight: FontWeight.w900, color: Colors.black)),
                              Text("${h["queue"]}", style: const TextStyle(fontWeight: FontWeight.w900, color: Colors.white, fontSize: 18)),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(children: [const Icon(Icons.person, size: 16), const SizedBox(width: 6), Text("${h["cashier"]}", style: const TextStyle(fontWeight: FontWeight.w900))]),
                              const SizedBox(height: 6),
                              Row(children: [const Icon(Icons.calendar_month, size: 16), const SizedBox(width: 6), Expanded(child: Text("${h["date"]}", style: const TextStyle(fontWeight: FontWeight.w800)))]),
                              const SizedBox(height: 4),
                              Text("Jumlah Pesanan : ${h["items"]}", style: const TextStyle(fontWeight: FontWeight.w800)),
                              Text("Total Harga : Rp. ${h["total"]}", style: const TextStyle(fontWeight: FontWeight.w900)),
                            ],
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(right: 14),
                          child: Icon(Icons.delete, color: Colors.red, size: 28),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
