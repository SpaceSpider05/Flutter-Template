import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final int currentIndex;
  final Function(int) onItemSelected;

  const AppDrawer({
    super.key,
    required this.currentIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            accountName: const Text("Admin"),
            accountEmail: const Text("admin@crm.com"),
            currentAccountPicture: const CircleAvatar(
              child: Icon(Icons.person),
            ),
          ),

          ListTile(
            leading: const Icon(Icons.dashboard),
            title: const Text("Dashboard"),
            selected: currentIndex == 0,
            onTap: () => onItemSelected(0),
          ),

          ListTile(
            leading: const Icon(Icons.people),
            title: const Text("Clients"),
            selected: currentIndex == 1,
            onTap: () => onItemSelected(1),
          ),

          ListTile(
            leading: const Icon(Icons.shopping_cart),
            title: const Text("Commandes"),
            selected: currentIndex == 2,
            onTap: () => onItemSelected(2),
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("Paramètres"),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}