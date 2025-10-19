import 'package:flutter/material.dart';
import 'package:stall_inventory/data/models/tag.dart';

class TagDetailScreen extends StatelessWidget {
  final Tag tag;

  const TagDetailScreen({super.key, required this.tag});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tag.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Tag ID: ${tag.id}", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text("Name: ${tag.name}", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Row(
              children: [
                const Text("Color: "),
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: tag.color ?? Colors.grey,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
