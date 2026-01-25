import 'package:innov/core/constants/color.dart';
import 'package:flutter/material.dart';
import 'package:innov/provider/auth.provider.dart';
import 'package:innov/provider/menu.provider.dart';
import 'package:innov/shared/components/product_grill.dart';
import 'package:innov/shared/models/brand.model.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';

class MenuGridView extends StatefulWidget {
  const MenuGridView({super.key});

  @override
  State<MenuGridView> createState() => _MenuGridViewState();
}

class _MenuGridViewState extends State<MenuGridView> {
  bool _isFetching = true;

  @override
  void initState() {
    super.initState();
    _loadMenuData();
  }

  Future<void> _loadMenuData() async {
    try {
      // Simulation of API call: GET /vendor/menu
      // Replace this with your actual Provider call:
      final brand = context.read<AuthProvider>().brand;
       await context.read<MenuProvider>().fetchMenu(brand!.id!);

      await Future.delayed(const Duration(seconds: 2));
    } catch (e) {
      debugPrint("Error fetching menu: $e");
    } finally {
      if (mounted) {
        setState(() {
          _isFetching = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // 1. SHOW SPINNER TILL DATA ARE FETCHED
    final brand = context.read<AuthProvider>().brand;


    if (_isFetching) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            LoadingAnimationWidget.staggeredDotsWave(
              color: primary,
              size: 60,
            ),
            const SizedBox(height: 20),
            const Text(
              "Chargement du menu...",
              style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500),
            )
          ],
        ),
      );
    }

    // 2. SHOW ACTUAL DATA
    final categories = ["Plats chauds", "Boissons", "Accompagnements"];

    return DefaultTabController(
      length: categories.length,
      child: Column(
        children: [
          // Header (Bantou-Food POS)
          _buildHeader(brand!),

          // Tabs
          TabBar(
            isScrollable: true,
            labelColor: primary,
            unselectedLabelColor: Colors.grey,
            indicatorColor: primary,
            tabs: categories.map((cat) => Tab(text: cat)).toList(),
          ),

          // Product Grid
          Expanded(
            child: TabBarView(
              children: categories.map((cat) => ProductGrid(category: cat)).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BrandModel brand) {
    return Container(
      padding: const EdgeInsets.all(2),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ClipOval(
            child: Image.network(
              brand.imageUrl!,
              width: 68,
              height: 68,
              fit: BoxFit.cover,
            ),
          ),
          Text(
            brand.name!,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text("🟢 En ligne",
                style: TextStyle(color: Colors.green, fontSize: 12)),
          )
        ],
      ),
    );
  }
}