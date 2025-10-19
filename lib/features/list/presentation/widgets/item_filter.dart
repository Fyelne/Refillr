import 'package:flutter/material.dart';

class ItemFilter extends StatefulWidget {
  final void Function(String query) onFilterChanged;
  final String itemName;
  final String? queryText;

  const ItemFilter({
    super.key,
    required this.onFilterChanged,
    required this.itemName,
    this.queryText,
  });

  @override
  State<ItemFilter> createState() => _ItemFilterState();
}

class _ItemFilterState extends State<ItemFilter> {
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller.text = widget.queryText ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: _controller,
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.search),
          hintText: "Search ${widget.itemName}...",
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onChanged: widget.onFilterChanged,
      ),
    );
  }
}
