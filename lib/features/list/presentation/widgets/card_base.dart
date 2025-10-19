import 'package:flutter/material.dart';
import 'package:stall_inventory/data/models/product.dart';
import 'package:stall_inventory/data/models/tag.dart';
import 'package:stall_inventory/features/product/presentation/widgets/product_card.dart';
import 'package:stall_inventory/features/tag/presentation/widgets/tag_card.dart';

class CardBase<T> extends StatelessWidget {
  final T item;
  final Function? onQuickEdit;
  // final VoidCallback? onLongPress; pk pas ?
  final Function? onEdit;
  final Function? onDelete;

  const CardBase({
    super.key,
    required this.item,
    this.onQuickEdit,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (item is Product) {
      return ProductCard(
        item: item as Product,
        onQuickEdit: onQuickEdit,
        onEdit: onEdit,
        onDelete: onDelete,
      );
    } else {
      return TagCard(item: item as Tag, onEdit: onEdit, onDelete: onDelete);
    }
  }
}
