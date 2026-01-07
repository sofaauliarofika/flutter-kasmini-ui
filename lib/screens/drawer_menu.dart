import 'package:flutter/material.dart';
import '../theme.dart';
import '../routes.dart';

class DrawerMenu extends StatelessWidget {
  const DrawerMenu({super.key});

  // helper item menu pakai assets
  Widget _menuItem({
    required BuildContext context,
    required String assetPath,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 62,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Colors.white24, width: 1),
          ),
        ),
        child: Row(
          children: [
            Image.asset(
              assetPath,
              width: 30,
              height: 30,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported, color: Colors.black54),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Drawer hijau + rounded kanan seperti mockup
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.70, // mirip contoh kamu (tidak full)
      backgroundColor: Colors.transparent,
      child: SafeArea(
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(34),
            bottomRight: Radius.circular(34),
          ),
          child: Container(
            color: KasminiTheme.green, // hijau background drawer
            child: Column(
              children: [
                // ===== HEADER atas (kamera + "Photo" + panah kanan) =====
                Container(
                  height: 84,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Row(
                    children: [
                      // icon kamera (pakai asset kalau ada, kalau tidak pakai icon)
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.18),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Image.asset(
                            "assets/icons/camera.png",
                            width: 20,
                            height: 20,
                            fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) => const Icon(Icons.camera_alt, color: Colors.black87, size: 20),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),

                      // label Photo
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          "Photo",
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),

                      const Spacer(),

                      // tombol close (panah kanan)
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_forward, color: Colors.white),
                      ),
                    ],
                  ),
                ),

                // garis kecil seperti mockup
                Container(height: 1, color: Colors.white24),

                // ===== LIST MENU (SCROLLABLE supaya tidak overflow) =====
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.only(bottom: 20), // biar aman tidak nabrak bawah
                    children: [
                      _menuItem(
                        context: context,
                        assetPath: "assets/menu/usaha.png",
                        title: "USAHA SAYA",
                        onTap: () {
                          Navigator.pop(context);
                          // TODO: route usaha
                        },
                      ),
                      _menuItem(
                        context: context,
                        assetPath: "assets/menu/product.png",
                        title: "KELOLA PRODUCT",
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.pushNamed(context, Routes.productManage);
                        },
                      ),
                      _menuItem(
                        context: context,
                        assetPath: "assets/menu/riwayat.png",
                        title: "RIWAYAT TRANSAKSI",
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.pushNamed(context, Routes.history);
                        },
                      ),
                      _menuItem(
                        context: context,
                        assetPath: "assets/menu/pengeluaran.png",
                        title: "PENGELUARAN",
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.pushNamed(context, Routes.expenseList);
                        },
                      ),
                      _menuItem(
                        context: context,
                        assetPath: "assets/menu/laporan.png",
                        title: "LAPORAN",
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.pushNamed(context, Routes.reportsMenu);
                        },
                      ),
                      _menuItem(
                        context: context,
                        assetPath: "assets/menu/resi.png",
                        title: "CETAK RESI",
                        onTap: () {
                          Navigator.pop(context);
                          // TODO: route cetak resi
                        },
                      ),
                      _menuItem(
                        context: context,
                        assetPath: "assets/menu/pengaturan.png",
                        title: "PENGATURAN",
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.pushNamed(context, Routes.settingsStore);
                        },
                      ),
                      _menuItem(
                        context: context,
                        assetPath: "assets/menu/security.png",
                        title: "SECURITY",
                        onTap: () {
                          Navigator.pop(context);
                          // TODO: route security
                        },
                      ),
                      _menuItem(
                        context: context,
                        assetPath: "assets/menu/password.png",
                        title: "GANTI PASSWORD",
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.pushNamed(context, Routes.changePassword);
                        },
                      ),

                      // ===== LOGOUT bawah =====
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: () async {
                          Navigator.pop(context);
                          // nanti kamu sambungkan ke AppState.logout() kalau sudah ada storage
                          // contoh: await AppState.logout();
                          // Navigator.pushNamedAndRemoveUntil(context, Routes.splash, (_) => false);
                          final ok = await showDialog<bool>(
                            context: context,
                            builder: (_) => const _LogoutConfirm(),
                          );
                          if (ok == true && context.mounted) {
                            Navigator.pushNamedAndRemoveUntil(context, Routes.splash, (_) => false);
                          }
                        },
                        child: Container(
                          height: 70,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            children: [
                              Image.asset(
                                "assets/menu/logout.png",
                                width: 34,
                                height: 34,
                                errorBuilder: (_, __, ___) => const Icon(Icons.logout, color: Colors.red, size: 28),
                              ),
                              const SizedBox(width: 14),
                              const Text(
                                "LOG OUT",
                                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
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

class _LogoutConfirm extends StatelessWidget {
  const _LogoutConfirm();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: const EdgeInsets.fromLTRB(0, 0, 0, 12),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 72,
            width: double.infinity,
            decoration: const BoxDecoration(color: KasminiTheme.green),
            child: const Center(child: Icon(Icons.info, color: Colors.blue, size: 38)),
          ),
          const SizedBox(height: 12),
          const Text("Konfirmasi !!", style: TextStyle(fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          const Text("Anda yakin akan keluar aplikasi ?", style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("Batal")),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: KasminiTheme.green),
                onPressed: () => Navigator.pop(context, true),
                child: const Text("Ok", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
              ),
            ],
          )
        ],
      ),
    );
  }
}
