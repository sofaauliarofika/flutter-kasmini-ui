import 'package:flutter/material.dart';

class PinPad extends StatelessWidget {
  final void Function(int digit) onDigit;
  final VoidCallback onBackspace;
  final VoidCallback onSubmit;

  const PinPad({
    super.key,
    required this.onDigit,
    required this.onBackspace,
    required this.onSubmit,
  });

  Widget _key(BuildContext context, String text, {VoidCallback? onTap}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: SizedBox(
          height: 56,
          child: ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black87,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: Text(text, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(children: [_key(context, "1", onTap: () => onDigit(1)), _key(context, "2", onTap: () => onDigit(2)), _key(context, "3", onTap: () => onDigit(3))]),
        Row(children: [_key(context, "4", onTap: () => onDigit(4)), _key(context, "5", onTap: () => onDigit(5)), _key(context, "6", onTap: () => onDigit(6))]),
        Row(children: [_key(context, "7", onTap: () => onDigit(7)), _key(context, "8", onTap: () => onDigit(8)), _key(context, "9", onTap: () => onDigit(9))]),
        Row(children: [
          _key(context, "⌫", onTap: onBackspace),
          _key(context, "0", onTap: () => onDigit(0)),
          _key(context, "✓", onTap: onSubmit),
        ]),
      ],
    );
  }
}
