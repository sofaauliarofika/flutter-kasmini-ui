import 'package:flutter/material.dart';
import '../routes.dart';
import '../theme.dart';
import '../widgets/pin_pad.dart';

class PinEntryScreen extends StatefulWidget {
  const PinEntryScreen({super.key});

  @override
  State<PinEntryScreen> createState() => _PinEntryScreenState();
}

class _PinEntryScreenState extends State<PinEntryScreen> {
  final List<int> pin = [];

  void addDigit(int d) {
    if (pin.length >= 6) return;
    setState(() => pin.add(d));
  }

  void backspace() {
    if (pin.isEmpty) return;
    setState(() => pin.removeLast());
  }

  void submit(Map args) {
    // frontend only: anggap PIN benar kalau 123456
    final ok = pin.join() == "123456";
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("PIN salah"), duration: Duration(milliseconds: 900)),
      );
      setState(() => pin.clear());
      return;
    }

    final mode = args["mode"] as String?;
    if (mode == "activate_cashier") {
      Navigator.pushReplacementNamed(context, Routes.dashboard, arguments: {"cashier": args["cashierName"]});
    } else if (mode == "edit_cashier") {
      Navigator.pushReplacementNamed(context, Routes.profile);
    } else {
      Navigator.pushReplacementNamed(context, Routes.dashboard);
    }
  }

  @override
  Widget build(BuildContext context) {
    final args = (ModalRoute.of(context)?.settings.arguments as Map?) ?? {};
    final cashierName = (args["cashierName"] ?? "Kasir") as String;

    return Scaffold(
      backgroundColor: KasminiTheme.bg,
      body: SafeArea(
        child: Center(
          child: Container(
            width: 340,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: KasminiTheme.green, borderRadius: BorderRadius.circular(22)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.point_of_sale, color: Colors.black54),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                  child: Text(cashierName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
                ),
                const SizedBox(height: 10),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Masukkan PIN (Menggunakan PIN Security)",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(6, (i) {
                    final filled = i < pin.length;
                    return Container(
                      width: 22,
                      height: 22,
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      decoration: BoxDecoration(
                        color: filled ? Colors.white : Colors.white.withOpacity(0.35),
                        borderRadius: BorderRadius.circular(6),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 14),
                PinPad(
                  onDigit: addDigit,
                  onBackspace: backspace,
                  onSubmit: () => submit(args),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
