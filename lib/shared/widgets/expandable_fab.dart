import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stall_inventory/core/theme/theme_provider.dart';

/// A custom expandable FAB that appears at the bottom-right of the screen.
/// - Main button: rounded square with a plus icon.
/// - When tapped, reveals a submenu above it.
/// - Each submenu item has an icon + label.
class ExpandableFab extends StatefulWidget {
  final List<ExpandableFabItem> items;

  const ExpandableFab({super.key, required this.items});

  @override
  State<ExpandableFab> createState() => _ExpandableFabState();
}

class _ExpandableFabState extends State<ExpandableFab> {
  bool _menuOpen = false;

  void _toggleMenu() {
    setState(() {
      _menuOpen = !_menuOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (_menuOpen)
          ...widget.items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: _buildMenuItem(item),
            ),
          ),
        _buildMainButton(),
      ],
    );
  }

  Widget _buildMainButton() {
    return Material(
      color: Theme.of(context).colorScheme.primary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: _toggleMenu,
        child: const SizedBox(
          width: 56,
          height: 56,
          child: Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildMenuItem(ExpandableFabItem item) {
    return Material(
      color: Theme.of(context).colorScheme.secondary.withAlpha(100),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          _toggleMenu();
          item.onTap();
        },
        child: SizedBox(
          width: 140,
          height: 48,
          child: Row(
            children: [
              const SizedBox(width: 12),
              Icon(
                item.icon,
                color: Provider.of<ThemeProvider>(context).isDarkMode
                    ? Colors.white
                    : Colors.black,
              ),
              const SizedBox(width: 12),
              Text(item.label, style: const TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Submenu item definition for [ExpandableFab]
class ExpandableFabItem {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  ExpandableFabItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });
}
