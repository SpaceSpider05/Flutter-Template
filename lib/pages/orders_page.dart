import 'package:flutter/material.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Page Commandes",
        style: TextStyle(fontSize: 22),
      ),
    );
  }
}

class Order {
  final int id;
  final String name;
  final double amount;
  final String status;

  Order({
    required this.id,
    required this.name,
    required this.amount,
    required this.status,
  });
}

final List<Order> orders = [
  Order(id: 1, name: 'Order 1', amount: 99.99, status: 'Completed'),
  Order(id: 2, name: 'Order 2', amount: 149.50, status: 'Pending'),
  Order(id: 3, name: 'Order 3', amount: 75.00, status: 'Shipped'),
  Order(id: 4, name: 'Order 4', amount: 200.00, status: 'Processing'),
];