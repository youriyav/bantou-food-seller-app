import 'package:innov/core/constants/color.dart';
import 'package:innov/features/pos/view/cart_view.dart';
import 'package:innov/features/pos/view/menu_grid_view.dart';
import 'package:innov/features/pos/view/sales_history_view.dart';
import 'package:innov/provider/auth.provider.dart';
import 'package:innov/provider/cart.provider.dart';
import 'package:innov/provider/cart.provider.dart'; // Import du provider
import 'package:flutter/material.dart';
import 'package:innov/core/constants/color.dart';
import 'package:innov/shared/components/product_grill.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';


// Importez vos vues (MenuGridView, CartView, SalesHistoryView)

class PosMainView extends StatefulWidget {
  const PosMainView({super.key});

  @override
  State<PosMainView> createState() => _PosMainViewState();
}

class _PosMainViewState extends State<PosMainView> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const MenuGridView(),
    const CartView(),
    const SalesHistoryView(),
  ];

  @override
  Widget build(BuildContext context) {
    // On écoute le nombre d'articles dans le panier
    final cartCount = context.watch<CartProvider>().totalItems;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        unselectedLabelStyle: TextStyle(color: Colors.grey),
        selectedItemColor: primary,
        onTap: (index) =>handleNavigation(index),
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu,color: Colors.grey),
            label: 'Menu',
          ),
          BottomNavigationBarItem(
            icon: Badge(
              label: Text('$cartCount'),
              isLabelVisible: cartCount > 0, // Cache le badge si le panier est vide
              backgroundColor: Colors.red,
              child: const Icon(Icons.shopping_cart,color: Colors.grey,),
            ),
            label: 'Panier',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.history,color: Colors.grey),
            label: 'Ventes',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.logout, color: Colors.redAccent,),
            label: 'Ventes',
          ),
        ],
      ),
      body: SafeArea(
        child: _screens[_selectedIndex],
      ),
    );
  }

  void handleNavigation(int index) {
    print(index);
    //logout button
    if(index==3)
      {
        _showLogoutDialog(context);
        return;
      }
    setState(() => _selectedIndex = index);
  }
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Déconnexion"),content: const Text("Voulez-vous vraiment vous déconnecter ?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Annuler"),
          ),
          TextButton(
            onPressed: () async {
              // 1. Appeler la méthode de déconnexion du Provider
              print("logout");
              await context.read<AuthProvider>().logout();

              if (!context.mounted) return;

              // 2. Rediriger vers l'écran de Login
              context.go('/login');
            },
            child: const Text("Déconnexion", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
