import 'package:confirm_dialog/confirm_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:stall_inventory/core/utils/formatter.dart';
import 'package:stall_inventory/features/list/presentation/controllers/controller_base.dart';
import 'package:stall_inventory/features/list/presentation/controllers/edit_controller_base.dart';
import 'package:stall_inventory/features/list/presentation/widgets/card_base.dart';
import 'package:stall_inventory/features/list/presentation/widgets/item_filter.dart';
import 'package:stall_inventory/features/list/presentation/widgets/product_tag_fab.dart';

class ListScreenBase extends StatelessWidget {
  final ControllerBase controller;
  final String itemName;

  const ListScreenBase({
    super.key,
    required this.controller,
    required this.itemName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(itemName.capitalize()),
        actions: [
          if (kDebugMode)
            IconButton(
              icon: const Icon(Icons.developer_mode),
              onPressed: () => Navigator.pushNamed(context, '/debug/database'),
            ),
        ],
      ),
      body: Column(
        children: [
          ItemFilter(
            onFilterChanged: controller.search,
            itemName: itemName,
            queryText: controller.filterQuery,
          ),
          Expanded(
            child: FutureBuilder<List<dynamic>>(
              future: controller.getFilteredItems(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final items = snapshot.data!;
                if (items.isEmpty) {
                  return Center(child: Text("No $itemName yet"));
                }
                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    return CardBase(
                      item: items[index],
                      onQuickEdit: (item, {required int delta}) {
                        if (controller is EditControllerBase) {
                          (controller as EditControllerBase).quickEdit(
                            item,
                            delta: delta,
                          );
                        }
                      },
                      onEdit: (item) => Navigator.pushNamed(
                        context,
                        '/$itemName/create',
                        arguments: item,
                      ),
                      onDelete: (item) async {
                        if (await confirm(
                          context,
                          title: Text('Remove ${item.name}'),
                          content: Text(
                            'Are you sure you want to remove this product?',
                          ),
                          textOK: const Text('Remove'),
                          textCancel: const Text('Cancel'),
                        )) {
                          controller.delete(item);
                        }
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: ProductTagFab(),
    );
  }
}
