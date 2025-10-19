import 'package:flutter/material.dart';
import 'package:stall_inventory/shared/widgets/expandable_fab.dart';
import 'package:stall_inventory/routes/app_routes.dart';

class ProductTagFab extends StatelessWidget {
  const ProductTagFab({super.key});

  @override
  Widget build(BuildContext context) {
    return ExpandableFab(
      items: [
        ExpandableFabItem(
          icon: Icons.inventory_2,
          label: "Product",
          onTap: () => Navigator.pushNamed(context, AppRoutes.productCreate),
        ),
        ExpandableFabItem(
          icon: Icons.sell,
          label: "Tag",
          onTap: () => Navigator.pushNamed(context, AppRoutes.tagCreate),
        ),
      ],
    );
  }
}
