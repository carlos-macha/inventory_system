import 'package:flutter/material.dart';
import 'package:inventory_system/src/config/router.dart';
import 'package:inventory_system/src/config/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Inventory System',
      theme: darkTheme,
      routerConfig: appRouter,
    );
  }
}
