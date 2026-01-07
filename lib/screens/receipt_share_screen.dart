import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/kasmini_header.dart';

class ReceiptShareScreen extends StatelessWidget {
  const ReceiptShareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          KasminiHeader(title: "Bagikan Struk Pembayaran"),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          children: [
                            Container(height: 80, width: 80, color: Colors.black12, child: const Center(child: Icon(Icons.handyman))),
                            const SizedBox(height: 10),
                            const Text("Toko Alat Bangunan\nDesa Menur",
                                textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 22, color: KasminiTheme.text)),
                            const SizedBox(height: 10),
                            _two("Antrian", "2"),
                            _two("Tanggal", "01/10/2025"),
                            _two("Kasir", "Ika"),
                            const Divider(),
                            _two("NAMA PRODUCT , pcs", "10,000"),
                            const Align(alignment: Alignment.centerLeft, child: Text("10,000 x 1", style: TextStyle(fontWeight: FontWeight.w800))),
                            const Divider(),
                            _two("Status", "Lunas"),
                            _two("Metode Bayar", "Cash"),
                            _two("SubTotal", "10,000"),
                            _two("Diskon", "0"),
                            _two("Total", "10,000"),
                            _two("Dibayar", "50,000"),
                            _two("Kembalian", "40,000"),
                            const Divider(),
                            const Align(alignment: Alignment.centerLeft, child: Text("Customer :", style: TextStyle(fontWeight: FontWeight.w900))),
                            const SizedBox(height: 10),
                            const Text("Terimakasih telah berbelanja !", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: KasminiTheme.text)),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 60,
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(backgroundColor: KasminiTheme.green, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28))),
                      onPressed: () {},
                      icon: const Icon(Icons.share, color: Colors.black),
                      label: const Text("Bagikan", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22)),
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _two(String a, String b) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(child: Text(a, style: const TextStyle(fontWeight: FontWeight.w900, color: KasminiTheme.text))),
          Text(b, style: const TextStyle(fontWeight: FontWeight.w900, color: KasminiTheme.text)),
        ],
      ),
    );
  }
}
