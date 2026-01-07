import 'package:flutter/material.dart';
import '../theme.dart';
import '../routes.dart';

class ReceiptShareScreen extends StatelessWidget {
  const ReceiptShareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KasminiTheme.bg,
      body: SafeArea(
        child: Center(
          child: Container(
            width: 320,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(radius: 34, backgroundColor: Colors.green, child: Icon(Icons.check, color: Colors.white, size: 40)),
                const SizedBox(height: 14),
                const Text("Transaksi Berhasil Di simpan !!\nNo Antrian : 2",
                    textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: KasminiTheme.text)),
                const SizedBox(height: 14),
                const Text("Total Harga : Rp. 10,000", style: TextStyle(fontWeight: FontWeight.w800, color: KasminiTheme.text)),
                const SizedBox(height: 10),
                const Text("Jumlah Bayar : Rp. 50,000", style: TextStyle(fontWeight: FontWeight.w800, color: KasminiTheme.text)),
                const SizedBox(height: 10),
                const Text("Kembalian : Rp. 40,000", style: TextStyle(fontWeight: FontWeight.w800, color: KasminiTheme.text)),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _mini("Selesai", Icons.check, () => Navigator.pushNamedAndRemoveUntil(context, Routes.dashboard, (_) => false)),
                    _mini("Cetak", Icons.print, () {}),
                    _mini("Bagikan", Icons.share, () => Navigator.pushNamed(context, Routes.shareReceipt)),
                  ],
                ),
                const SizedBox(height: 18),
                SizedBox(
                  height: 54,
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFCED100), elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
                    onPressed: () => Navigator.pushNamedAndRemoveUntil(context, Routes.transactionAdd, (_) => false),
                    child: const Text("Buat Transaksi Baru", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20, color: Colors.black87)),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _mini(String t, IconData ic, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(radius: 22, backgroundColor: Colors.green.shade700, child: Icon(ic, color: Colors.black)),
          const SizedBox(height: 6),
          Text(t, style: const TextStyle(fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }
}
