import 'package:flutter/material.dart';
import '../theme.dart';
import '../data.dart';

class CategoryManageScreen extends StatefulWidget {
  const CategoryManageScreen({super.key});

  @override
  State<CategoryManageScreen> createState() => _CategoryManageScreenState();
}

class _CategoryManageScreenState extends State<CategoryManageScreen> {
  String q = "";

  void _openAdd() {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => _CategoryDialog(
        title: "Tambah Kategori",
        controller: ctrl,
        onSave: () {
          setState(() => MockDB.categories.add(ctrl.text.trim().isEmpty ? "KATEGORI" : ctrl.text.trim().toUpperCase()));
          Navigator.pop(context);
        },
      ),
    );
  }

  void _openEdit(String initial) {
    final ctrl = TextEditingController(text: initial);
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => _CategoryDialog(
        title: "Ubah Kategori",
        controller: ctrl,
        onSave: () {
          final idx = MockDB.categories.indexOf(initial);
          if (idx >= 0) setState(() => MockDB.categories[idx] = ctrl.text.trim().toUpperCase());
          Navigator.pop(context);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = MockDB.categories.where((c) => c.toLowerCase().contains(q.toLowerCase())).toList();

    return Column(
      children: [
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
            itemCount: list.length,
            itemBuilder: (_, i) {
              final c = list[i];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                child: InkWell(
                  onTap: () => _openEdit(c),
                  child: Container(
                    height: 76,
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                    child: Row(
                      children: [
                        Container(
                          width: 14,
                          decoration: const BoxDecoration(
                            color: KasminiTheme.green,
                            borderRadius: BorderRadius.only(topLeft: Radius.circular(14), bottomLeft: Radius.circular(14)),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(child: Text(c, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: KasminiTheme.text))),
                        const Padding(
                          padding: EdgeInsets.only(right: 14),
                          child: Icon(Icons.delete, color: Colors.red, size: 30),
                        )
                      ],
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
              onPressed: _openAdd,
              child: const Text("Tambah Kategori", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
            ),
          ),
        )
      ],
    );
  }
}

class _CategoryDialog extends StatelessWidget {
  final String title;
  final TextEditingController controller;
  final VoidCallback onSave;

  const _CategoryDialog({required this.title, required this.controller, required this.onSave});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: 280,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: KasminiTheme.green, borderRadius: BorderRadius.circular(18)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18)),
                  ),
                  InkWell(onTap: () => Navigator.pop(context), child: const Icon(Icons.close, color: Colors.white))
                ],
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                child: TextField(
                  controller: controller,
                  decoration: const InputDecoration(border: InputBorder.none, hintText: "Kategori"),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 52,
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
                  onPressed: onSave,
                  child: const Text("Simpan", style: TextStyle(color: KasminiTheme.text, fontWeight: FontWeight.w900, fontSize: 22)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
