import 'package:flutter/material.dart';

import 'added_list.dart';

class AddedProductsPage extends StatefulWidget {
  const AddedProductsPage({super.key});

  @override
  State<AddedProductsPage> createState() => _AddedProductsPageState();
}

class _AddedProductsPageState extends State<AddedProductsPage> {
  void _clearList() {
    setState(AddedList.products.clear);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('La liste a été vidée')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final products = AddedList.products;

    return Scaffold(
      appBar: AppBar(title: const Text('Produits ajoutés')),
      body: products.isEmpty
          ? const Center(child: Text('Aucun produit ajouté'))
          : ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return ListTile(
                  title: Text(product.name),
                  trailing: Text('${product.price.toStringAsFixed(0)} DT'),
                );
              },
            ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: FilledButton.icon(
          onPressed: products.isEmpty ? null : _clearList,
          icon: const Icon(Icons.delete_outline),
          label: const Text('Vider la liste'),
        ),
      ),
    );
  }
}
