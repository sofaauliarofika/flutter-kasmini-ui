import 'package:flutter/material.dart';
import 'routes.dart';
import 'theme.dart';

void main() {
  runApp(const KasminiApp());
}

class KasminiApp extends StatelessWidget {
  const KasminiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KASMINI',
      debugShowCheckedModeBanner: false,
      theme: KasminiTheme.light(),
      initialRoute: Routes.splash,
      routes: Routes.map,
    );
  }
}
