import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/kasmini_header.dart';
import '../widgets/kasmini_button.dart';
import '../data.dart';

class ProductFormScreen extends StatelessWidget {
  const ProductFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = (ModalRoute.of(context)?.settings.arguments as Map?) ?? {};
    final mode = (args["mode"] ?? "add") as String;

    final productId = args["productId"];
    final product = productId == null
        ? null
        : MockDB.products.firstWhere((p) => p.id == productId, orElse: () => MockDB.products.first);

    final title = mode == "edit" ? "Ubah Product" : "Tambah Product";

    return Scaffold(
      body: Column(
        children: [
          KasminiHeader(title: title),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  Center(
                    child: Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(color: KasminiTheme.green, borderRadius: BorderRadius.circular(18)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.camera_alt_outlined, color: Colors.black, size: 36),
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
                            child: const Text("Photo", style: TextStyle(fontWeight: FontWeight.w900, color: KasminiTheme.text)),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  _label("Nama Produk"),
                  _field(product?.name ?? ""),
                  const SizedBox(height: 12),
                  _label("Barcode / Qrcode"),
                  Stack(
                    children: [
                      _field(""),
                      Positioned(
                        right: 12,
                        top: 10,
                        child: CircleAvatar(
                          radius: 22,
                          backgroundColor: KasminiTheme.green,
                          child: const Icon(Icons.qr_code_scanner, color: Colors.black),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 12),
                  _label("Stok"),
                  Row(
                    children: [
                      Expanded(child: _field(product?.stock.toString() ?? "")),
                      const SizedBox(width: 12),
                      Container(width: 28, height: 28, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.black12))),
                      const SizedBox(width: 10),
                      const Text("Tanpa Stok", style: TextStyle(fontWeight: FontWeight.w800)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _label("Satuan Produk"),
                  _field(""),
                  const SizedBox(height: 12),
                  _label("Harga Beli"),
                  _field("Rp. 0"),
                  const SizedBox(height: 12),
                  _label("Harga Jual"),
                  _field("Rp. 0"),
                  const SizedBox(height: 12),
                  _label("Kategori"),
                  _dropdown("Pilih Kategori"),
                  const SizedBox(height: 16),
                  KasminiButton(
                    label: mode == "edit" ? "Ubah Product" : "Simpan",
                    onTap: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _label(String t) => Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text(t, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: KasminiTheme.text)),
        ),
      );

  Widget _field(String hint) => SizedBox(
        height: 56,
        child: TextField(
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
          ),
        ),
      );

  Widget _dropdown(String hint) => SizedBox(
        height: 56,
        child: TextField(
          readOnly: true,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.white,
            suffixIcon: const Icon(Icons.expand_more),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
          ),
        ),
      );
}
