import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/kasmini_header.dart';

class ReportsMenuScreen extends StatelessWidget {
  const ReportsMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const KasminiHeader(title: "Laporan"),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: GridView.count(
                crossAxisCount: 3,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                children: const [
                  _ReportTile("Laporan\nTransaksi", Icons.receipt_long),
                  _ReportTile("Laporan\nProduk\nTerjual", Icons.table_chart),
                  _ReportTile("Laporan\nStok Produk", Icons.inventory_2),
                  _ReportTile("Laporan\nPengeluaran", Icons.wallet),
                  _ReportTile("Laporan\nKasir", Icons.calculate),
                  _ReportTile("Laporan\nMetode Bayar", Icons.payments),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReportTile extends StatelessWidget {
  final String label;
  final IconData icon;
  const _ReportTile(this.label, this.icon);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 46),
          const SizedBox(height: 10),
          Text(label, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w900, color: KasminiTheme.text)),
        ],
      ),
    );
  }
}
