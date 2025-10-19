import 'package:flutter/material.dart';
import 'package:stall_inventory/data/models/tag.dart';
import 'package:stall_inventory/features/tag/presentation/widgets/tag_form.dart';

class TagCreateScreen extends StatelessWidget {
  final Tag? tag;

  const TagCreateScreen({super.key, this.tag});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tag == null ? "Add Tag" : "Edit Tag")),
      body: TagForm(tag: tag),
    );
  }
}
