import 'package:flutter/material.dart';
import '../theme.dart';
import '../routes.dart';
import '../widgets/kasmini_header.dart';
import '../data.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String payMethod = "Cash";
  bool rupiah = true;

  void _pickPayMethod() async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _PayMethodPicker(),
    );
    if (selected != null) setState(() => payMethod = selected);
  }

  void _confirmPurchase() {
    showDialog(
      context: context,
      builder: (_) => _ConfirmPurchaseDialog(
        onSave: () {
          Navigator.pop(context);
          Navigator.pushReplacementNamed(context, Routes.success);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          KasminiHeader(
            title: "Checkout",
            trailing: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: const [
                Text("Antrian", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                SizedBox(width: 6),
                Icon(Icons.settings, color: Colors.white),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(14),
              children: [
                // card item
                Container(
                  height: 100,
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                  child: Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text("NAMA PRODUCT", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20, color: KasminiTheme.text)),
                              Divider(),
                              Text("1 pcs x 10,000", style: TextStyle(fontWeight: FontWeight.w800)),
                              Text("SubTotal Rp.10,000", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20)),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        width: 96,
                        decoration: BoxDecoration(color: KasminiTheme.green, borderRadius: BorderRadius.circular(14)),
                        margin: const EdgeInsets.all(10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.camera_alt_outlined, color: Colors.black, size: 28),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                              child: const Text("Photo", style: TextStyle(fontWeight: FontWeight.w900)),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  height: 44,
                  decoration: BoxDecoration(color: KasminiTheme.green, borderRadius: BorderRadius.circular(18)),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Row(
                    children: const [
                      Text("Subtotal Produk", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                      Spacer(),
                      Text("Rp.10,000", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // metode bayar + diskon
                Row(
                  children: [
                    const Text("Metode Bayar", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20)),
                    const SizedBox(width: 14),
                    Expanded(
                      child: InkWell(
                        onTap: _pickPayMethod,
                        child: Container(
                          height: 44,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
                          child: Row(
                            children: [
                              Text(payMethod, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 20)),
                              const Spacer(),
                              const Icon(Icons.expand_more),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(color: KasminiTheme.green, borderRadius: BorderRadius.circular(22)),
                      child: const Icon(Icons.percent, color: Colors.black),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        height: 46,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
                        child: const Align(
                          alignment: Alignment.centerLeft,
                          child: Text("Diskon / Rupiah\n0", style: TextStyle(fontWeight: FontWeight.w900)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 110,
                      height: 46,
                      decoration: BoxDecoration(color: KasminiTheme.green, borderRadius: BorderRadius.circular(18)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          InkWell(
                            onTap: () => setState(() => rupiah = true),
                            child: Text(
                              "Rupiah Rp",
                              style: TextStyle(
                                color: Colors.white.withOpacity(rupiah ? 1 : 0.7),
                                fontWeight: FontWeight.w900,
                              ),
                            ),

                          ),
                          const Divider(color: Colors.white54, height: 8),
                          InkWell(
                            onTap: () => setState(() => rupiah = false),
                            child: Text(
                              "Persen %",
                              style: TextStyle(
                                color: Colors.white.withOpacity(rupiah ? 0.7 : 1),
                                fontWeight: FontWeight.w900,
                              ),
                            ),

                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
          // bottom bar + bayar
          Container(
            color: KasminiTheme.green,
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Total Jumlah : 1", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                      Text("Total Harga : Rp. 10,000", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                      Text("Total Profit : Rp. 10,000", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                    ],
                  ),
                ),
                SizedBox(
                  height: 50,
                  width: 110,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE06565), elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
                    onPressed: _confirmPurchase,
                    child: const Text("Bayar", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20)),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _PayMethodPicker extends StatefulWidget {
  const _PayMethodPicker();

  @override
  State<_PayMethodPicker> createState() => _PayMethodPickerState();
}

class _PayMethodPickerState extends State<_PayMethodPicker> {
  String q = "";

  @override
  Widget build(BuildContext context) {
    final list = MockDB.payMethods.where((m) => m.toLowerCase().contains(q.toLowerCase())).toList();

    return DraggableScrollableSheet(
      initialChildSize: 0.82,
      minChildSize: 0.55,
      maxChildSize: 0.92,
      builder: (_, ctrl) => Container(
        decoration: const BoxDecoration(color: KasminiTheme.bg, borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
        child: Column(
          children: [
            Container(
              height: 86,
              decoration: const BoxDecoration(color: KasminiTheme.green, borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                children: [
                  const Expanded(
                    child: Center(
                      child: Text("Pilih Metode Bayar", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22)),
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
                controller: ctrl,
                itemCount: list.length,
                itemBuilder: (_, i) {
                  final name = list[i];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    child: InkWell(
                      onTap: () => Navigator.pop(context, name),
                      child: Container(
                        height: 64,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: KasminiTheme.text)),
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
                  onPressed: () {},
                  child: const Text("Tambah Metode Bayar", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ConfirmPurchaseDialog extends StatelessWidget {
  final VoidCallback onSave;

  const _ConfirmPurchaseDialog({required this.onSave});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        color: Colors.black26,
        child: Container(
          width: 300,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(color: KasminiTheme.green, borderRadius: BorderRadius.circular(14)),
                child: Row(
                  children: [
                    const Expanded(child: Text("Konfirmasi Pembelian !", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900))),
                    InkWell(onTap: () => Navigator.pop(context), child: const Icon(Icons.close, color: Colors.white))
                  ],
                ),
              ),
              const SizedBox(height: 10),
              const Text("Total Harga :  Rp. 10,000", style: TextStyle(fontWeight: FontWeight.w900, color: KasminiTheme.text)),
              const SizedBox(height: 10),
              _row("Jumlah Bayar", "Rp. 10,000", Icons.money),
              const SizedBox(height: 10),
              _row("Nama Customer", "", Icons.people),
              const SizedBox(height: 10),
              _row("Tanggal Transaksi", "Senin, 01/10/2025", Icons.calendar_month),
              const SizedBox(height: 12),
              SizedBox(
                height: 50,
                width: 140,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: KasminiTheme.green, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
                  onPressed: onSave,
                  child: const Text("Simpan", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(String title, String value, IconData icon) {
    return Container(
      height: 56,
      decoration: BoxDecoration(color: KasminiTheme.bg, borderRadius: BorderRadius.circular(14)),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Icon(icon),
          const SizedBox(width: 10),
          Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w900, color: KasminiTheme.text))),
          if (value.isNotEmpty) Text(value, style: const TextStyle(fontWeight: FontWeight.w900, color: KasminiTheme.text)),
        ],
      ),
    );
  }
}
