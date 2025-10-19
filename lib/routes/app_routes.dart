import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stall_inventory/data/models/product.dart';
import 'package:stall_inventory/data/models/tag.dart';
import 'package:stall_inventory/features/list/presentation/screens/list_screen_base.dart';
import 'package:stall_inventory/features/settings/presentation/screens/settings_screen.dart';
import 'package:stall_inventory/features/tag/presentation/controllers/tag_controller.dart';

import '../features/product/presentation/screens/product_create_screen.dart';
import '../features/product/presentation/screens/product_detail_screen.dart';
import '../features/product/presentation/controllers/product_controller.dart';

import '../features/tag/presentation/screens/tag_create_screen.dart';
import '../features/tag/presentation/screens/tag_detail_screen.dart';

import '../shared/debug/debug_database_screen.dart';

class AppRoutes {
  static const String productList = '/products';
  static const String productCreate = '/products/create';
  static const String productDetail = '/products/detail';

  static const String tagList = '/tags';
  static const String tagCreate = '/tags/create';
  static const String tagDetail = '/tags/detail';

  static const String settingsScreen = '/settings';

  static const String debugDatabase = '/debug/database';

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case productList:
        return MaterialPageRoute(
          builder: (context) => ListScreenBase(
            controller: Provider.of<ProductController>(context, listen: false),
            itemName: 'products',
          ),
        );

      case productCreate:
        final product = settings.arguments as Product?;
        return MaterialPageRoute(
          builder: (context) => ProductCreateScreen(product: product),
        );

      case productDetail:
        if (settings.arguments is Product) {
          final product = settings.arguments as Product;
          return MaterialPageRoute(
            builder: (context) => ProductDetailScreen(product: product),
          );
        }
        throw ArgumentError('ProductDetailScreen requires a Product argument');

      case tagList:
        return MaterialPageRoute(
          builder: (context) => ListScreenBase(
            controller: Provider.of<TagController>(context, listen: false),
            itemName: 'tags',
          ),
        );

      case tagCreate:
        final tag = settings.arguments as Tag?;
        return MaterialPageRoute(
          builder: (context) => TagCreateScreen(tag: tag),
        );

      case tagDetail:
        if (settings.arguments is Tag) {
          final tag = settings.arguments as Tag;
          return MaterialPageRoute(
            builder: (context) => TagDetailScreen(tag: tag),
          );
        }
        throw ArgumentError('TagDetailScreen requires a Tag argument');

      case settingsScreen:
        return MaterialPageRoute(builder: (context) => SettingsScreen());

      case debugDatabase:
        return MaterialPageRoute(
          builder: (context) => const DatabaseDebugScreen(),
        );

      default:
        return null;
    }
  }
}
