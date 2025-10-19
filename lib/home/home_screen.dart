import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stall_inventory/features/list/presentation/screens/list_screen_base.dart';
import 'package:stall_inventory/features/product/presentation/controllers/product_controller.dart';
import 'package:stall_inventory/features/settings/presentation/screens/settings_screen.dart';
import 'package:stall_inventory/features/stats/presentation/controllers/stats_controller.dart';
import 'package:stall_inventory/features/stats/presentation/screens/stats_screen.dart';
import 'package:stall_inventory/features/tag/presentation/controllers/tag_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      if (index == 0) {
        Provider.of<ProductController>(context, listen: false).filterQuery = '';
      } else if (index == 1) {
        Provider.of<TagController>(context, listen: false).filterQuery = '';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final productController = Provider.of<ProductController>(context);
    final tagController = Provider.of<TagController>(context);
    final statsController = Provider.of<StatsController>(context);

    final List<Widget> pages = [
      ListScreenBase(controller: productController, itemName: 'products'),
      ListScreenBase(controller: tagController, itemName: 'tags'),
      StatsScreen(controller: statsController, itemName: 'stats'),
      SettingsScreen(),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2),
            label: "Products",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.sell), label: "Tags"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Stats"),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}
