import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stall_inventory/data/repositories/stats_repository.dart';
import 'package:stall_inventory/data/repositories/tag_repository.dart';
import 'package:stall_inventory/features/stats/presentation/controllers/stats_controller.dart';
import 'package:stall_inventory/features/tag/presentation/controllers/tag_controller.dart';
import 'package:stall_inventory/home/home_screen.dart';

import 'core/theme/theme_provider.dart';
import 'data/providers/database_provider.dart';
import 'data/repositories/product_repository.dart';
import 'features/product/presentation/controllers/product_controller.dart';
import 'routes/app_routes.dart';
import 'package:flutter_settings_screens/flutter_settings_screens.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Settings.init();
  if (Platform.isWindows || Platform.isLinux) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
  runApp(const StallInventoryApp());
}

class StallInventoryApp extends StatelessWidget {
  const StallInventoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dbProvider = DatabaseProvider.instance;

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ProductController(ProductRepository(dbProvider)),
        ),
        ChangeNotifierProvider(
          create: (_) => TagController(TagRepository(dbProvider)),
        ),
        ChangeNotifierProvider(
          create: (_) => StatsController(StatsRepository(dbProvider)),
        ),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            title: 'Stall Inventory',
            theme: themeProvider.theme,
            debugShowCheckedModeBanner: false,
            home: const HomeScreen(),
            onGenerateRoute: AppRoutes.onGenerateRoute,
          );
        },
      ),
    );
  }
}
