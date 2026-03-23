import 'package:flutter/material.dart';
import 'Widgets/mi_tabbar_inferior.dart';

void main() => runApp(const GameShopApp());

class GameShopApp extends StatelessWidget {
  const GameShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GameShop Digital',
      // DEFINICIÓN DE RUTAS NOMBRADAS
      initialRoute: '/',
      routes: {
        '/': (context) => const MiTabBarInferior(), // Esta es la ruta principal que contiene el TabBar
      },
    );
  }
}