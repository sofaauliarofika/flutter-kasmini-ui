import 'package:flutter/material.dart';
import '../theme.dart';
import '../routes.dart';

class ChooseCashierModal extends StatefulWidget {
  const ChooseCashierModal({super.key});

  @override
  State<ChooseCashierModal> createState() => _ChooseCashierModalState();
}

class _ChooseCashierModalState extends State<ChooseCashierModal> {
  String q = "";

  final items = const [
    ("Ika", Icons.person),
    ("Rangga", Icons.person),
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = items.where((e) => e.$1.toLowerCase().contains(q.toLowerCase())).toList();

    return DraggableScrollableSheet(
      initialChildSize: 0.70,
      minChildSize: 0.45,
      maxChildSize: 0.88,
      builder: (_, ctrl) => Container(
        decoration: const BoxDecoration(
          color: KasminiTheme.bg,
          borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
        ),
        child: Column(
          children: [
            Container(
              height: 80,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: const BoxDecoration(
                color: KasminiTheme.green,
                borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      "Pilih Kasir",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, color: Colors.white),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: TextField(
                onChanged: (v) => setState(() => q = v),
                decoration: InputDecoration(
                  hintText: "Cari",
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
                itemCount: filtered.length,
                itemBuilder: (_, i) {
                  final name = filtered[i].$1;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    child: InkWell(
                      onTap: () {
                        Navigator.pop(context); // tutup modal
                        Navigator.pushNamed(
                          context,
                          Routes.pinCashier,
                          arguments: {"cashier": name},
                        );
                      },


                      child: Container(
                        height: 64,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                        child: Row(
                          children: [
                            const SizedBox(width: 14),
                            CircleAvatar(
                              backgroundColor: Colors.blueGrey.shade100,
                              child: const Icon(Icons.person, color: Colors.black54),
                            ),
                            const SizedBox(width: 14),
                            Text(name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: KasminiTheme.text)),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
