abstract class ModelBase {
  int id;

  ModelBase({required this.id});

  Map<String, Object?> toMap();

  @override
  String toString() {
    return 'ModelBase{id: $id}';
  }
}
