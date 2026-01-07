import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/kasmini_header.dart';
import '../routes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _openPhotoMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        margin: const EdgeInsets.all(14),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _row("Kamera", Icons.camera_alt, () => Navigator.pop(context)),
            const Divider(),
            _row("Galeri", Icons.photo, () => Navigator.pop(context)),
          ],
        ),
      ),
    );
  }

  static Widget _row(String t, IconData ic, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Icon(ic),
            const SizedBox(width: 12),
            Text(t, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 22, color: KasminiTheme.text)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const KasminiHeader(title: "Profil Pengguna"),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Container(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [
                    const SizedBox(height: 6),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(color: KasminiTheme.green, borderRadius: BorderRadius.circular(18), boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 14, offset: const Offset(0, 6)),
                          ]),
                        ),
                        Column(
                          children: [
                            const Icon(Icons.camera_alt_outlined, color: Colors.black),
                            const SizedBox(height: 8),
                            InkWell(
                              onTap: () => _openPhotoMenu(context),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
                                child: const Text("Photo", style: TextStyle(fontWeight: FontWeight.w900)),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
                              decoration: BoxDecoration(color: KasminiTheme.green, borderRadius: BorderRadius.circular(18)),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.edit, color: Colors.black, size: 16),
                                  SizedBox(width: 8),
                                  Text("Edit", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                                ],
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                    const SizedBox(height: 26),
                    _fieldRow(Icons.person, "Username"),
                    const SizedBox(height: 16),
                    _fieldRow(Icons.email, "Email"),
                    const SizedBox(height: 16),
                    _fieldRow(Icons.phone_android, "No Hp"),
                    const Spacer(),
                    SizedBox(
                      height: 60,
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: KasminiTheme.green, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28))),
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Simpan", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22)),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _fieldRow(IconData icon, String hint) {
    return Row(
      children: [
        CircleAvatar(radius: 22, backgroundColor: Colors.black87, child: Icon(icon, color: Colors.white, size: 22)),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            height: 54,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(color: KasminiTheme.bg, borderRadius: BorderRadius.circular(18)),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(hint, style: const TextStyle(fontWeight: FontWeight.w900, color: KasminiTheme.text)),
            ),
          ),
        ),
      ],
    );
  }
}
