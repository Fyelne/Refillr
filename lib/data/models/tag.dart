import 'dart:ui';

import 'package:stall_inventory/data/models/model_base.dart';

class Tag extends ModelBase {
  final String name;
  final Color? color;

  Tag({required super.id, required this.name, this.color});

  factory Tag.fromJson(Map<String, dynamic> json) {
    return Tag(id: json['id'], name: json['name'], color: Color(json['color']));
  }

  @override
  Map<String, Object?> toMap() {
    return {
      'id': id <= 0 ? null : id,
      'name': name,
      'color': color?.toARGB32(),
    };
  }

  @override
  String toString() {
    return 'Tag{id: $id, name: $name, color: $color}';
  }

  @override
  int get hashCode => Object.hash(id, name, color);

  @override
  bool operator ==(Object other) => other is Tag && other.id == id;
}
