import 'package:innov/core/constants/color.dart';
import 'package:innov/shared/components/space.dart';
import 'package:flutter/material.dart';
import 'package:innov/core/constants/color.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  String selectedPayment = "CASH"; // Valeur par défaut selon le spec

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header (Similaire au Menu pour la cohérence)
        Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
          ),
          child: const Row(
            children: [
              Icon(Icons.shopping_basket_outlined, color: primary),
              SizedBox(width: 10),
              Text(
                "Mon Panier",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),

        // Liste des articles
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: 3, // Exemple statique
            separatorBuilder: (context, index) => const Divider(),
            itemBuilder: (context, index) {
              return CartItemTile(
                name: index == 0 ? "Poulet DG" : "Jus de Gingembre",
                price: index == 0 ? 3500 : 1000,
                quantity: 2,
              );
            },
          ),
        ),

        // Section Paiement et Résumé (Sticky Bottom)
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Choix du paiement (Spec: Cash / Mobile Money)
              const Text("Moyen de paiement", style: TextStyle(fontWeight: FontWeight.bold)),
              h(10),
              Row(
                children: [
                  Expanded(child: _paymentOption("CASH", Icons.payments_outlined)),
                  const SizedBox(width: 10),
                  Expanded(child: _paymentOption("MOBILE_MONEY", Icons.phone_android)),
                ],
              ),
              h(20),
              // Total
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Total à payer", style: TextStyle(fontSize: 16, color: Colors.grey)),
                  Text(
                    "8 000 FCFA",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: primary),
                  ),
                ],
              ),
              h(20),
              // Bouton Valider (POST /vendor/sales)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () => _showSuccessDialog(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  child: const Text(
                    "VALIDER LA VENTE",
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _paymentOption(String value, IconData icon) {
    bool isSelected = selectedPayment == value;
    return InkWell(
      onTap: () => setState(() => selectedPayment = value),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? primary.withOpacity(0.1) : Colors.grey[100],
          border: Border.all(color: isSelected ? primary : Colors.transparent, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? primary : Colors.grey),
            Text(value.replaceAll('_', ' '), style: TextStyle(color: isSelected ? primary : Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 80),
            h(20),
            const Text("Vente Validée !", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Text("Ticket #BF-2026-0001", style: TextStyle(color: Colors.grey)),
            h(20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Nouvelle vente"),
            )
          ],
        ),
      ),
    );
  }
}

class CartItemTile extends StatelessWidget {
  final String name;
  final int price;
  final int quantity;

  const CartItemTile({super.key, required this.name, required this.price, required this.quantity});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            width: 60, height: 60,
            decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.fastfood, color: Colors.grey),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text("${price} FCFA", style: const TextStyle(color: primary)),
              ],
            ),
          ),
          // Contrôle de quantité simple [+] 2 [-]
          Row(
            children: [
              _qtyBtn(Icons.remove),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text("$quantity", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              _qtyBtn(Icons.add),
            ],
          )
        ],
      ),
    );
  }

  Widget _qtyBtn(IconData icon) {
    return Container(
      decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(8)),
      child: Icon(icon, size: 20),
    );
  }
}