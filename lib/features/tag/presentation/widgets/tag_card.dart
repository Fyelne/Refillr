import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stall_inventory/data/models/tag.dart';
import 'package:stall_inventory/features/list/presentation/widgets/card_base.dart';
import 'package:expansion_tile_card/expansion_tile_card.dart';
import 'package:stall_inventory/features/product/presentation/controllers/product_controller.dart';
import 'package:stall_inventory/features/product/presentation/widgets/product_card.dart';
import 'package:stall_inventory/features/tag/presentation/controllers/tag_controller.dart';
import 'package:confirm_dialog/confirm_dialog.dart';

class TagCard extends CardBase<Tag> {
  const TagCard({
    super.key,
    required super.item,
    super.onQuickEdit,
    super.onEdit,
    super.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<TagController>(context, listen: false);
    final productController = Provider.of<ProductController>(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: ExpansionTileCard(
        leading: CircleAvatar(
          backgroundColor: item.color ?? Colors.grey,
          child: Text(item.name[0]),
        ),
        title: Text(
          item.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: FutureBuilder(
              future: controller.getProductsById(item.id),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: snapshot.data!
                        .map(
                          (product) => ProductCard(
                            item: product,
                            onQuickEdit: (productItem, {required int delta}) =>
                                productController.quickEdit(
                                  productItem,
                                  delta: delta,
                                ),
                            onEdit: (productItem) => Navigator.pushNamed(
                              context,
                              '/products/create',
                              arguments: productItem,
                            ),
                            onDelete: (productItem) async {
                              if (await confirm(
                                context,
                                title: Text('Remove ${productItem.name}'),
                                content: Text(
                                  'Are you sure you want to remove this product?',
                                ),
                                textOK: const Text('Remove'),
                                textCancel: const Text('Cancel'),
                              )) {
                                controller.delete(productItem);
                              }
                            },
                          ),
                        )
                        .toList(),
                  );
                } else {
                  return const Center(child: CircularProgressIndicator());
                }
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => onEdit?.call(item),
                    child: const Text("Edit"),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      onDelete?.call(item);
                    },
                    child: const Text("Remove"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
