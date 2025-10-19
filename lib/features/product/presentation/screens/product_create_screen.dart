import 'package:flutter/material.dart';
import 'package:stall_inventory/data/models/product.dart';
import 'package:stall_inventory/features/product/presentation/widgets/product_form.dart';

class ProductCreateScreen extends StatelessWidget {
  final Product? product;

  const ProductCreateScreen({super.key, this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product == null ? "Add Product" : "Edit Product"),
      ),
      body: ProductForm(product: product),
    );
  }
}
