import 'package:flutter/material.dart';
import 'package:expansion_tile_card/expansion_tile_card.dart';
import 'package:flutter_settings_screens/flutter_settings_screens.dart';
import 'package:stall_inventory/data/models/product.dart';
import 'package:stall_inventory/features/list/presentation/widgets/card_base.dart';

class ProductCard extends CardBase<Product> {
  const ProductCard({
    super.key,
    required super.item,
    super.onQuickEdit,
    super.onEdit,
    super.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    double quickEditValueDouble = Settings.getValue("key-quick-edit") ?? 5.0;
    int quickEditValue = quickEditValueDouble.toInt();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: ExpansionTileCard(
        leading: CircleAvatar(child: Text(item.name[0])),
        title: Text(
          item.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text("Stock: ${item.stock}"),
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () =>
                                onQuickEdit?.call(item, delta: -quickEditValue),
                            child: Text("-$quickEditValue"),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => onQuickEdit?.call(item, delta: -1),
                            child: const Text("-1"),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => onQuickEdit?.call(item, delta: 1),
                            child: const Text("+1"),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () =>
                                onQuickEdit?.call(item, delta: quickEditValue),
                            child: Text('+$quickEditValue'),
                          ),
                        ),
                      ],
                    ),
                    Row(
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
                  ],
                ),
              ),
              // Bottom Card with product code as footer
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8.0,
                  vertical: 4,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Code: ${item.code}"),
                    Text("${item.simpleName}"),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
