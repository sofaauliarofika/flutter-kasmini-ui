import 'package:flutter/material.dart';
import '../theme.dart';

class QueueSettingsDialog extends StatefulWidget {
  const QueueSettingsDialog({super.key});

  @override
  State<QueueSettingsDialog> createState() => _QueueSettingsDialogState();
}

class _QueueSettingsDialogState extends State<QueueSettingsDialog> {
  int nextQueue = 2;
  bool autoReset = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: EdgeInsets.zero,
      backgroundColor: Colors.transparent,
      content: Container(
        width: 320,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: KasminiTheme.green, borderRadius: BorderRadius.circular(18)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Pengaturan Antrian", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18)),
            const Divider(color: Colors.white54),
            const SizedBox(height: 8),
            const Text("Antrian Selanjutnya", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
            const SizedBox(height: 10),
            Text("$nextQueue", style: const TextStyle(color: Colors.white, fontSize: 54, fontWeight: FontWeight.w900)),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.white, elevation: 0),
                    onPressed: () => setState(() => nextQueue += 1),
                    child: const Text("Ubah Antrian", style: TextStyle(color: KasminiTheme.text, fontWeight: FontWeight.w900)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.white, elevation: 0),
                    onPressed: () => setState(() => nextQueue = 1),
                    child: const Text("Reset Antrian", style: TextStyle(color: KasminiTheme.text, fontWeight: FontWeight.w900)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Checkbox(
                  value: autoReset,
                  onChanged: (v) => setState(() => autoReset = v ?? false),
                  activeColor: Colors.white,
                  checkColor: KasminiTheme.green,
                ),
                const Expanded(
                  child: Text("Reset Antrian otomatis ?", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
