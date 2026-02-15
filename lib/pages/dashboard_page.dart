import 'package:flutter/material.dart';
import '../widgets/kpi_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            "Tableau de bord",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          const Text(
            "Bonjour, Admin 👋",
            style: TextStyle(fontSize: 16),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: GridView.count(
              crossAxisCount: MediaQuery.of(context).size.width > 600 ? 2 : 1,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: const [
                KpiCard(
                  icon: Icons.people,
                  label: "Clients",
                  value: "120",
                ),
                KpiCard(
                  icon: Icons.shopping_cart,
                  label: "Commandes",
                  value: "85",
                ),
                KpiCard(
                  icon: Icons.attach_money,
                  label: "Revenu journalier",
                  value: "€ 1,250",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}