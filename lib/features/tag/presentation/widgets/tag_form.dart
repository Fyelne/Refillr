import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter_settings_screens/flutter_settings_screens.dart';
import 'package:provider/provider.dart';
import 'package:stall_inventory/core/utils/color_utils.dart';
import 'package:stall_inventory/data/models/tag.dart';
import 'package:stall_inventory/features/tag/presentation/controllers/tag_controller.dart';

class TagForm extends StatefulWidget {
  final Tag? tag;

  const TagForm({super.key, this.tag});

  @override
  State<TagForm> createState() => _TagFormState();
}

class _TagFormState extends State<TagForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _newTagController;
  late Color _currentColor;

  final Color _defaultColor =
      ColorUtils.colorFromString(Settings.getValue<String>("key-tag-color")) ??
      Colors.blue;

  List<Tag> _allTags = [];
  final List<Tag> _selectedTags = [];
  void changeColor(Color color) => setState(() => _currentColor = color);

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.tag?.name ?? '');
    _newTagController = TextEditingController();
    _currentColor = widget.tag?.color ?? _defaultColor;

    // Load tags from TagController
    final tagController = context.read<TagController>();
    tagController.getAll().then((tags) {
      final newTags = tags.where((tag) => tag.name != widget.tag?.name);
      setState(() {
        _allTags = newTags.toList();
      });
    });

    tagController.getSuperTagsByChildId(widget.tag?.id ?? 0).then((tags) {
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
              decoration: const InputDecoration(labelText: "Name"),
              validator: (v) => v!.isEmpty ? "Required" : null,
            ),
            const SizedBox(height: 10),
            // Color Selector
            BlockPicker(
              pickerColor: _currentColor,
              onColorChanged: changeColor,
            ),
            const SizedBox(height: 20),
            const Text(
              "Super Tags",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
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
                  final tag = Tag(
                    id: widget.tag?.id ?? -1,
                    name: _nameController.text,
                    color: _currentColor,
                  );

                  final tags = _selectedTags.map((tag) {
                    return tag.id;
                  }).toList();

                  widget.tag == null
                      ? context.read<TagController>().insert(
                          tag,
                          superTagIds: tags,
                        )
                      : context.read<TagController>().update(
                          tag,
                          superTagIds: tags,
                        );
                  Navigator.pop(context, tag);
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
