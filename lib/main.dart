import 'package:flutter/material.dart';
import 'pages/splash_page.dart';

void main() {
  runApp(const TokoBajuApp());
}

class TokoBajuApp extends StatelessWidget {
  const TokoBajuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Toko Baju App',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const SplashPage(),
    );
  }
}
