import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stall_inventory/data/models/product.dart';
import 'package:stall_inventory/data/models/tag.dart';
import 'package:stall_inventory/features/product/presentation/controllers/product_controller.dart';
import 'package:stall_inventory/features/tag/presentation/controllers/tag_controller.dart';
import 'package:stall_inventory/core/utils/color_utils.dart';
import 'package:flutter_settings_screens/flutter_settings_screens.dart';

class ProductForm extends StatefulWidget {
  final Product? product;

  const ProductForm({super.key, this.product});

  @override
  State<ProductForm> createState() => _ProductFormState();
}

class _ProductFormState extends State<ProductForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _codeController;
  late TextEditingController _simpleNameController;
  late TextEditingController _stockController;
  late TextEditingController _newTagController;
  List<Tag> _allTags = [];
  final List<Tag> _selectedTags = [];
  final Color _defaultColor =
      ColorUtils.colorFromString(Settings.getValue<String>("key-tag-color")) ??
      Colors.blue;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.product?.name ?? '');
    _codeController = TextEditingController(text: widget.product?.code ?? '');
    _simpleNameController = TextEditingController(
      text: widget.product?.simpleName ?? '',
    );
    _stockController = TextEditingController(
      text: widget.product?.stock.toString() ?? '',
    );
    _newTagController = TextEditingController();

    // Load tags from TagController
    final tagController = context.read<TagController>();
    tagController.getAll().then((_) {
      setState(() {
        _allTags = tagController.items;
      });
    });

    tagController.getTagsByProductId(widget.product?.id ?? 0).then((tags) {
      setState(() {
        _selectedTags.addAll(tags);
      });
    });
  }

  void _addNewTag() async {
    final name = _newTagController.text.trim();
    if (name.isEmpty) return;

    final tagController = context.read<TagController>();
    final newTag = Tag(
      id: DateTime.now().millisecondsSinceEpoch,
      name: name,
      color: _defaultColor,
    );

    await tagController.insert(newTag);
    setState(() {
      _allTags.add(newTag);
      _selectedTags.add(newTag);
      _newTagController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: ListView(
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: "Name *"),
              validator: (v) => v!.isEmpty ? "Required" : null,
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _codeController,
              decoration: const InputDecoration(labelText: "Code *"),
              validator: (v) => v!.isEmpty ? "Required" : null,
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _simpleNameController,
              decoration: const InputDecoration(labelText: "Simple Name"),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _stockController,
              decoration: const InputDecoration(
                labelText: "Stock",
                hintText: "0",
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            const Text("Tags", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),

            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: _allTags.map((tag) {
                final isSelected = _selectedTags.contains(tag);
                return FilterChip(
                  label: Text(tag.name),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedTags.add(tag);
                      } else {
                        _selectedTags.remove(tag);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _newTagController,
                    decoration: const InputDecoration(labelText: "Add new tag"),
                  ),
                ),
                IconButton(icon: const Icon(Icons.add), onPressed: _addNewTag),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  final name = _nameController.text.trim();
                  final code = _codeController.text.trim();
                  final simpleName = _simpleNameController.text.trim().isEmpty
                      ? ''
                      : _simpleNameController.text.trim();
                  final stockText = _stockController.text.trim();
                  final stock = int.tryParse(stockText) ?? 0;

                  final product = Product(
                    id: widget.product?.id ?? -1,
                    name: name,
                    code: code,
                    simpleName: simpleName,
                    stock: stock,
                  );

                  final tags = _selectedTags.map((tag) => tag.id).toList();

                  final productController = context.read<ProductController>();
                  if (widget.product == null) {
                    productController.insert(product, tagIds: tags);
                  } else {
                    productController.update(product, tagIds: tags);
                  }

                  Navigator.pop(context, product);
                }
              },
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}
