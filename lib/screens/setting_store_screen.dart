import 'package:flutter/material.dart';
import '../theme.dart';
import '../routes.dart';
import '../widgets/kasmini_header.dart';
import 'queue_setting_dialog.dart';

class SettingsStoreScreen extends StatelessWidget {
  const SettingsStoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          KasminiHeader(title: "Pengaturan Toko", onBack: () => Navigator.pop(context)),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(14),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Stack(
                        children: [
                          Container(
                            width: 140,
                            height: 120,
                            decoration: BoxDecoration(color: Colors.black12, borderRadius: BorderRadius.circular(14)),
                            child: const Center(child: Icon(Icons.handyman, size: 44)),
                          ),
                          Positioned(
                            right: -6,
                            top: -6,
                            child: CircleAvatar(
                              radius: 16,
                              backgroundColor: Colors.red,
                              child: const Icon(Icons.close, size: 18, color: Colors.white),
                            ),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    _label("Nama Toko"),
                    _field("Toko Alat Bangunan"),
                    const SizedBox(height: 10),
                    _label("Alamat Toko"),
                    _field("Desa Menur"),
                    const SizedBox(height: 10),
                    _label("Catatan Kepada Pembeli"),
                    _field("Terimakasih telah berbelanja!"),
                    const SizedBox(height: 12),
                    _label("Setting Profit"),
                    Container(
                      height: 46,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(color: KasminiTheme.bg, borderRadius: BorderRadius.circular(14)),
                      child: Row(
                        children: const [
                          Text("\$ Profit =  Omzet -  Modal", style: TextStyle(fontWeight: FontWeight.w900)),
                          Spacer(),
                          Icon(Icons.chevron_right),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text("Pengaturan Lainnya", style: TextStyle(fontWeight: FontWeight.w900)),
                    const Divider(),
                    Row(
                      children: [
                        const Expanded(child: Text("Metode Pembayaran", style: TextStyle(fontWeight: FontWeight.w900))),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: KasminiTheme.green, elevation: 0),
                          onPressed: () => Navigator.pushNamed(context, Routes.managePayMethods),
                          child: const Text("Kelola Data", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Expanded(child: Text("Antrian", style: TextStyle(fontWeight: FontWeight.w900))),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: KasminiTheme.green, elevation: 0),
                          onPressed: () => showDialog(context: context, builder: (_) => const QueueSettingsDialog()),
                          child: const Text("Kelola Antrian", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: SizedBox(
              height: 60,
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: KasminiTheme.green, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28))),
                onPressed: () => Navigator.pop(context),
                child: const Text("Simpan", style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w900)),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _label(String t) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(t, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: KasminiTheme.text)),
      );

  Widget _field(String hint) => TextField(
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: KasminiTheme.bg,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
        ),
      );
}
