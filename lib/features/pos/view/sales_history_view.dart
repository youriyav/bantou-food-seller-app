import 'package:innov/core/constants/color.dart';
import 'package:innov/shared/components/space.dart';
import 'package:flutter/material.dart';

class SalesHistoryView extends StatelessWidget {
  const SalesHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header avec Résumé du jour
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: primary,
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
          ),
          child: Column(
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Ventes du jour",
                      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  Icon(Icons.calendar_today, color: Colors.white, size: 20),
                ],
              ),
              h(15),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _SummaryItem(label: "Ventes", value: "12"),
                  _SummaryItem(label: "Total (FCFA)", value: "45 500"),
                ],
              ),
            ],
          ),
        ),

        // Liste des transactions
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: 8, // Exemple statique
            itemBuilder: (context, index) {
              return SaleTile(
                receiptId: "BF-2026-000${index + 1}",
                time: "14:2${index} PM",
                amount: (index + 1) * 1500,
                isSynced: index % 3 != 0, // Simule des ventes offline/online
                paymentMethod: index.isEven ? "CASH" : "MOBILE_MONEY",
              );
            },
          ),
        ),
      ],
    );
  }
}

class SaleTile extends StatelessWidget {
  final String receiptId;
  final String time;
  final int amount;
  final bool isSynced;
  final String paymentMethod;

  const SaleTile({
    super.key,
    required this.receiptId,
    required this.time,
    required this.amount,
    required this.isSynced,
    required this.paymentMethod,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: isSynced ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
          child: Icon(
            isSynced ? Icons.cloud_done : Icons.cloud_off,
            color: isSynced ? Colors.green : Colors.orange,
            size: 20,
          ),
        ),
        title: Text(receiptId, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("$time • $paymentMethod"),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text("$amount FCFA",
                style: const TextStyle(fontWeight: FontWeight.bold, color: primary, fontSize: 16)),
            Text(isSynced ? "Sync" : "Attente",
                style: TextStyle(fontSize: 10, color: isSynced ? Colors.green : Colors.orange)),
          ],
        ),
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String label;
  final String value;
  const _SummaryItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
      ],
    );
  }
}