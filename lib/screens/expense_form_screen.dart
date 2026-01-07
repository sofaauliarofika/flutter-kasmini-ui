import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/kasmini_header.dart';
import '../widgets/kasmini_button.dart';

class ExpenseFormScreen extends StatelessWidget {
  const ExpenseFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const KasminiHeader(title: "Data Pengeluaran"),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  _label("Nama Pengeluaran"),
                  _box(),
                  const SizedBox(height: 14),
                  _label("Catatan"),
                  _box(height: 90),
                  const SizedBox(height: 14),
                  _label("Nominal"),
                  _box(),
                  const SizedBox(height: 14),
                  _label("Tanggal Pengeluaran"),
                  _box(),
                  const Spacer(),
                  KasminiButton(label: "Simpan", onTap: () => Navigator.pop(context)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _label(String t) => Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(t, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: KasminiTheme.text)),
        ),
      );

  static Widget _box({double height = 56}) => Container(
        height: height,
        decoration: BoxDecoration(color: Colors.black12, borderRadius: BorderRadius.circular(12)),
      );
}
