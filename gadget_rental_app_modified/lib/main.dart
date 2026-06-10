import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/shop_provider.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ShopProvider()..loadInitialData(),
      child: const GadgetRentalApp(),
    ),
  );
}

class GadgetRentalApp extends StatelessWidget {
  const GadgetRentalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gadget Rental App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xffF4F7FB),
        primaryColor: const Color(0xff0E8F83),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff0E8F83),
        ),
      ),
      home: const MainScreen(),
    );
  }
}