import 'package:flutter/material.dart';
import '../theme.dart';
import '../routes.dart';
import 'drawer_menu.dart';
import '../app_state.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = (ModalRoute.of(context)?.settings.arguments as Map?) ?? {};
    final cashierArg = (args["cashier"] ?? "Ika") as String;

    return Scaffold(
      drawer: const DrawerMenu(),
      body: SafeArea(
        child: Column(
          children: [
            _Header(),

            _TopBar(
              cashierArg: cashierArg,
              onLogout: () async {
                final ok = await showDialog<bool>(
                  context: context,
                  builder: (_) => const _ExitConfirmDialog(),
                );

                if (ok == true && context.mounted) {
                  AppState.cashierName.value = "";
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    Routes.splash,
                    (_) => false,
                  );
                }
              },
              onProfile: () => Navigator.pushNamed(context, Routes.profile),
            ),

            _StoreCard(),

            const SizedBox(height: 16),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: GridView.count(
                  crossAxisCount: 3,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  children: [
                    _MenuTile(
                      label: "PRODUCT",
                      asset: "assets/menu/product.png",
                      onTap: () =>
                          Navigator.pushNamed(context, Routes.productManage),
                    ),
                    _MenuTile(
                      label: "RIWAYAT",
                      asset: "assets/icons/riwayat.png",
                      onTap: () => Navigator.pushNamed(context, Routes.history),
                    ),
                    _MenuTile(
                      label: "PENGELUARAN",
                      asset: "assets/icons/pengeluaran.png",
                      onTap: () =>
                          Navigator.pushNamed(context, Routes.expenseList),
                    ),
                    _MenuTile(
                      label: "LAPORAN",
                      asset: "assets/icons/laporan.png",
                      onTap: () =>
                          Navigator.pushNamed(context, Routes.reportsMenu),
                    ),
                    _MenuTile(
                      label: "TAMBAH STOK\nPRODUK",
                      asset: "assets/icons/stok.png",
                      onTap: () {},
                    ),
                    _MenuTile(
                      label: "SECURITY",
                      asset: "assets/icons/security.png",
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
              child: SizedBox(
                height: 60,
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: KasminiTheme.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () => Navigator.pushNamed(
                    context,
                    Routes.transactionAdd,
                    arguments: {
                      "cashier": AppState.cashierName.value.trim().isNotEmpty
                          ? AppState.cashierName.value
                          : cashierArg,
                    },
                  ),
                  child: const Text(
                    "Transaksi",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 14),
      decoration: const BoxDecoration(
        color: KasminiTheme.green,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Builder(
                builder: (ctx) => IconButton(
                  onPressed: () => Scaffold.of(ctx).openDrawer(),
                  icon: const Icon(Icons.menu, color: Colors.white),
                ),
              ),
              const Expanded(
                child: Center(
                  child: Text(
                    "Kasir Mini",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 48),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            "Laporan Hari ini",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.store, color: Colors.black),
              const SizedBox(width: 10),
              ValueListenableBuilder<int>(
                valueListenable: AppState.totalPenjualan,
                builder: (_, v, __) => Text(
                  "Total Penjualan : Rp.$v",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 20),
              ValueListenableBuilder<int>(
                valueListenable: AppState.totalProfit,
                builder: (_, v, __) => Text(
                  "Total Profit : Rp.$v",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  final String cashierArg;
  final VoidCallback onLogout;
  final VoidCallback onProfile;

  const _TopBar({
    required this.cashierArg,
    required this.onLogout,
    required this.onProfile,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        children: [
          InkWell(
            onTap: onProfile,
            child: const CircleAvatar(
              radius: 24,
              backgroundColor: Colors.black12,
              child: Icon(Icons.person, color: Colors.black87),
            ),
          ),
          const SizedBox(width: 12),
          InkWell(
            onTap: onLogout,
            child: const CircleAvatar(
              radius: 24,
              backgroundColor: Colors.red,
              child: Icon(Icons.logout, color: Colors.white),
            ),
          ),
          const SizedBox(width: 12),

          // nama kasir DI KOTAK HIJAU
          Expanded(
            child: Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                color: KasminiTheme.green.withOpacity(0.9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ValueListenableBuilder<String>(
                valueListenable: AppState.cashierName,
                builder: (_, name, __) {
                  final show = name.trim().isNotEmpty ? name : cashierArg;
                  return Text(
                    show,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StoreCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 76,
              height: 64,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFEDEDED), 
                borderRadius: BorderRadius.circular(10),
              ),
              child: Image.asset(
                "assets/store.png", 
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Toko Alat Bangunan",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      color: KasminiTheme.text,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    "Desa Menur",
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: KasminiTheme.text,
                    ),
                  ),
                ],
              ),
            ),
            const CircleAvatar(
              radius: 16,
              backgroundColor: Colors.black54,
              child: Icon(Icons.edit, size: 16, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final String label;
  final String asset;
  final VoidCallback onTap;

  const _MenuTile({
    required this.label,
    required this.asset,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              asset,
              width: 42,
              height: 42,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 10),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExitConfirmDialog extends StatelessWidget {
  const _ExitConfirmDialog();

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
            child: const Center(
              child: Icon(Icons.info, color: Colors.blue, size: 38),
            ),
          ),
          const SizedBox(height: 12),
          const Text("Konfirmasi !!",
              style: TextStyle(fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          const Text("Anda yakin akan keluar aplikasi ?",
              style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text("Batal"),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: KasminiTheme.green,
                ),
                onPressed: () => Navigator.pop(context, true),
                child: const Text(
                  "Ok",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}


