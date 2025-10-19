import 'package:flutter/material.dart';
import 'package:stall_inventory/data/models/tag.dart';

/// Displays a simple tag hierarchy as a tree.
/// Right now this is a placeholder, could be extended with graph/tree view.
class TagHierarchyTree extends StatelessWidget {
  final Tag root;
  final List<Tag> children;

  const TagHierarchyTree({
    super.key,
    required this.root,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: Text(root.name),
      leading: CircleAvatar(backgroundColor: root.color ?? Colors.grey),
      children: children
          .map(
            (tag) => ListTile(
              leading: CircleAvatar(backgroundColor: tag.color ?? Colors.grey),
              title: Text(tag.name),
            ),
          )
          .toList(),
    );
  }
}
