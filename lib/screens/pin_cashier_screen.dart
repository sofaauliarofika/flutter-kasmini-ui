import 'package:flutter/material.dart';
import '../theme.dart';
import '../routes.dart';
import '../app_state.dart';

class PinCashierScreen extends StatefulWidget {
  const PinCashierScreen({super.key});

  @override
  State<PinCashierScreen> createState() => _PinCashierScreenState();
}

class _PinCashierScreenState extends State<PinCashierScreen> {
  final _controller = TextEditingController();
  String err = "";

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final args = (ModalRoute.of(context)?.settings.arguments as Map?) ?? {};
    final cashier = (args["cashier"] ?? "") as String;

    return Scaffold(
      backgroundColor: KasminiTheme.bg,
      body: SafeArea(
        child: Center(
          child: Container(
            width: 360,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: KasminiTheme.green,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.point_of_sale, size: 52, color: Colors.white),
                const SizedBox(height: 14),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    cashier,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Masukkan PIN (Menggunakan PIN Security)",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // PIN input 6 digit
                TextField(
                  controller: _controller,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  obscureText: true,
                  style: const TextStyle(fontWeight: FontWeight.w900),
                  decoration: InputDecoration(
                    counterText: "",
                    filled: true,
                    fillColor: Colors.white,
                    hintText: "******",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                if (err.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(err, style: const TextStyle(color: Colors.yellow, fontWeight: FontWeight.w900)),
                ],

                const SizedBox(height: 14),
                SizedBox(
                  height: 50,
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      elevation: 0,
                    ),
                    onPressed: () {
                      final pin = _controller.text.trim();

                      if (pin.length != 6) {
                        setState(() => err = "PIN harus 6 angka");
                        return;
                      }

                      final ok = AppState.verifyPin(cashier, pin);
                      if (!ok) {
                        setState(() => err = "PIN salah!");
                        return;
                      }

                      // ✅ sukses: simpan kasir aktif
                      AppState.setCashier(cashier);

                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        Routes.dashboard,
                        (_) => false,
                        arguments: {"cashier": cashier},
                      );
                    },
                    child: const Text(
                      "OK",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w900,
                        fontSize: 18,
                      ),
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
