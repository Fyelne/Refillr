import 'package:flutter/material.dart';
import 'package:stall_inventory/data/models/product.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Code: ${product.code}",
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 8),
            Text(
              "Stock: ${product.stock}",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                // open refill form
              },
              icon: const Icon(Icons.add),
              label: const Text("Refill Stock"),
            ),
            const SizedBox(height: 24),
            Text(
              "Refill History",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Expanded(
              child: ListView(
                children: [
                  // TODO: load from RefillLog repository
                  ListTile(title: Text("2025-09-25: +10")),
                  ListTile(title: Text("2025-09-20: +5")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
