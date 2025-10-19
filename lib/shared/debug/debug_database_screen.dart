import 'package:flutter/material.dart';
import 'package:stall_inventory/data/providers/database_provider.dart';

class DatabaseDebugScreen extends StatefulWidget {
  const DatabaseDebugScreen({super.key});

  @override
  State<DatabaseDebugScreen> createState() => _DatabaseDebugScreenState();
}

class _DatabaseDebugScreenState extends State<DatabaseDebugScreen> {
  final dbProvider = DatabaseProvider.instance;
  Map<String, List<Map<String, dynamic>>> _data = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final db = await dbProvider.database;

    final tables = ['Product', 'Tag', 'ProductTag', 'SuperTag', 'RefillLog'];

    final result = <String, List<Map<String, dynamic>>>{};
    for (final table in tables) {
      final rows = await db.query(table);
      result[table] = rows;
    }

    setState(() {
      _data = result;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Database Debug")),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadData,
              child: ListView(
                children: _data.entries.map((entry) {
                  return ExpansionTile(
                    title: Text("${entry.key} (${entry.value.length})"),
                    children: entry.value.isEmpty
                        ? [const ListTile(title: Text("No rows"))]
                        : entry.value.map((row) {
                            return ListTile(title: Text(row.toString()));
                          }).toList(),
                  );
                }).toList(),
              ),
            ),
    );
  }
}
