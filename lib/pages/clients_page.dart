import 'package:flutter/material.dart';

class ClientsPage extends StatelessWidget {
  const ClientsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final clients = [
      {'name': 'Riyad Akhmis', 'status': 'Regular'},
      {'name': 'SaLah Polite', 'status': 'New'},
      {'name': 'Toufiq ValerieBlud', 'status': 'Regular'},
      {'name': 'karim ahmdai', 'status': 'VIP'},
      {'name': 'Malware', 'status': 'New'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Clients')),
      body: ListView.builder(
        itemCount: clients.length,
        itemBuilder: (context, index) {
          final client = clients[index];
          return ListTile(
            title: Text(client['name']!),
            subtitle: Text(client['status']!),
            leading: CircleAvatar(
              child: Text(client['name']![0]),
            ),
          );
        },
      ),
    );
  }
}