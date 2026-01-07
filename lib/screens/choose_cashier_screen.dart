import 'package:flutter/material.dart';
import '../routes.dart';
import '../theme.dart';
import 'choose_cashier_modal.dart';

class ChooseCashierScreen extends StatelessWidget {
  const ChooseCashierScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KasminiTheme.bg,
      body: SafeArea(
        child: Center(
          child: Container(
            width: 320,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: KasminiTheme.green,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.point_of_sale, color: Colors.black54),
                ),
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: () async {
                    final selected = await showModalBottomSheet<String>(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (_) => const ChooseCashierModal(),
                    );
                    if (selected != null && context.mounted) {
                      Navigator.pushNamed(context, Routes.pinEntry, arguments: {
                        "cashierName": selected,
                        "mode": "activate_cashier",
                      });
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    height: 56,
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Text(
                      "Pilih Kasir",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: KasminiTheme.text),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
