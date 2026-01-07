import 'package:flutter/material.dart';
import '../routes.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF78906F),
      body: SafeArea(
        child: GestureDetector(
          // B = tap dulu baru pindah ke pilih kasir
          onTap: () => Navigator.pushReplacementNamed(context, Routes.pilihKasir),
          child: Stack(
            children: [
              // Background rounded seperti mockup
              Align(
                alignment: Alignment.topCenter,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF78906F),
                    borderRadius: BorderRadius.circular(36),
                  ),
                ),
              ),

              // Konten utama (anti overflow untuk Chrome)
              LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: constraints.maxHeight),
                      child: IntrinsicHeight(
                        child: Column(
                          children: [
                            const SizedBox(height: 30),

                            const _CashRegisterHero(),

                            const SizedBox(height: 18),

                            const Text(
                              "KASMINI",
                              style: TextStyle(
                                fontSize: 44,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                letterSpacing: 1,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text(
                                "Kasir Mini",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF1E5B3E),
                                ),
                              ),
                            ),

                            const Spacer(),

                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      _CircleButton(
                                        size: 58,
                                        color: const Color(0xFFE53935),
                                        child: const Icon(Icons.location_on, color: Colors.white, size: 34),
                                        onTap: () {},
                                      ),
                                      const SizedBox(width: 16),
                                      Container(
                                        width: 22,
                                        height: 22,
                                        decoration: const BoxDecoration(
                                          color: Color(0xFFD9D100),
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      _CircleButton(
                                        size: 58,
                                        color: const Color(0xFFF2C94C),
                                        child: const Icon(Icons.thumb_up, color: Colors.black87, size: 30),
                                        onTap: () {},
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      Container(
                                        width: 74,
                                        height: 74,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(color: Colors.black, width: 3),
                                          color: Colors.transparent,
                                        ),
                                        child: const Icon(Icons.favorite, color: Colors.black, size: 34),
                                      ),
                                      const Positioned(
                                        right: -40,
                                        bottom: 6,
                                        child: Icon(Icons.favorite, color: Colors.white, size: 20),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 10),

                            Padding(
                              padding: const EdgeInsets.only(bottom: 18),
                              child: Column(
                                children: [
                                  const Text(
                                    "Versi Aplikasi V1.6.0",
                                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                                  ),
                                  const SizedBox(height: 2),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Text(
                                        "Powered by PastiBisa",
                                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18),
                                      ),
                                      const SizedBox(width: 10),
                                      Container(
                                        width: 26,
                                        height: 26,
                                        decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                                        child: const Center(
                                          child: Text("#", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  final double size;
  final Color color;
  final Widget child;
  final VoidCallback onTap;

  const _CircleButton({
    required this.size,
    required this.color,
    required this.child,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: Center(child: child),
      ),
    );
  }
}

class _CashRegisterHero extends StatelessWidget {
  const _CashRegisterHero();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 230, // sedikit lebih aman untuk Chrome
      child: Center(
        child: Image.asset(
          "assets/kasir_icon.png",
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => const Icon(Icons.point_of_sale, size: 190, color: Color(0xFF2F2F2F)),
        ),
      ),
    );
  }
}
