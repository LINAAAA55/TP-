import 'package:flutter/material.dart';

import 'added_list.dart';
import 'added_products_page.dart';
import 'product.dart';

class CataloguePage extends StatelessWidget {
  const CataloguePage({super.key});

  static const List<Product> _products = [
    Product(name: 'Téléphone', price: 1200),
    Product(name: 'Casque Bluetooth', price: 150),
    Product(name: 'Montre connectée', price: 300),
    Product(name: 'Chargeur USB', price: 40),
    Product(name: 'Clavier Sans Fil', price: 80),
  ];

  void _addProduct(BuildContext context, Product product) {
    AddedList.products.add(product);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('${product.name} ajouté à la liste')),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MiniShop Manager'),
        actions: [
          IconButton(
            tooltip: 'Produits ajoutés',
            icon: const Icon(Icons.shopping_basket_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => const AddedProductsPage(),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: _products.length,
        itemBuilder: (context, index) {
          final product = _products[index];
          return ListTile(
            title: Text(product.name),
            subtitle: Text('${product.price.toStringAsFixed(0)} DT'),
            trailing: const Icon(Icons.add_shopping_cart),
            onTap: () => _addProduct(context, product),
          );
        },
      ),
    );
  }
}
