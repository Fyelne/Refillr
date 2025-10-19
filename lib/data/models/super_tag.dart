class SuperTag {
  final int parentTagId;
  final int childTagId;

  const SuperTag({required this.parentTagId, required this.childTagId});

  // Convert SuperTag to a Map for database insertion
  Map<String, dynamic> toMap() {
    return {'parent': parentTagId, 'child': childTagId};
  }

  // Create a SuperTag from a Map (useful when retrieving from database)
  factory SuperTag.fromMap(Map<String, dynamic> map) {
    return SuperTag(parentTagId: map['parent'], childTagId: map['child']);
  }

  // Equality and hashCode for comparing SuperTag instances
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SuperTag &&
          parentTagId == other.parentTagId &&
          childTagId == other.childTagId;

  @override
  int get hashCode => parentTagId.hashCode ^ childTagId.hashCode;

  @override
  String toString() {
    return 'SuperTag{parentTagId: $parentTagId, childTagId: $childTagId}';
  }

  bool validate() {
    return parentTagId > 0 && childTagId > 0 && parentTagId != childTagId;
  }
}
