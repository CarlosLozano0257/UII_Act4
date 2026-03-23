import 'package:flutter/material.dart';

// ESTAS LÍNEAS SON LAS QUE QUITAN EL ERROR DE LAS CLASES (InicioTab, etc.)
// Usamos W mayúscula porque así aparece en tu carpeta de archivos
import '../mis_paginas_tab/inicio.dart';
import '../mis_paginas_tab/catalogo.dart';
import '../mis_paginas_tab/carrito.dart';
import '../mis_paginas_tab/favoritos.dart';
import '../mis_paginas_tab/perfil.dart';

class MiTabBarInferior extends StatefulWidget {
  const MiTabBarInferior({super.key});

  @override
  State<MiTabBarInferior> createState() => _MiTabBarInferiorState();
}

class _MiTabBarInferiorState extends State<MiTabBarInferior> {
  int _currentIndex = 0; // Cambiado a 0 para empezar en Inicio

  final List<Widget> _paginas = [
    const InicioTab(),    // Ya no saldrá rojo
    const CatalogoTab(),  // Ya no saldrá rojo
    const CarritoTab(),   // Ya no saldrá rojo
    const FavoritosTab(), // Ya no saldrá rojo
    const PerfilTab(),    // Ya no saldrá rojo
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _paginas[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view_outlined), label: 'Catálogo'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: 'Carrito'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Favoritos'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Perfil'),
        ],
      ),
    );
  }
}