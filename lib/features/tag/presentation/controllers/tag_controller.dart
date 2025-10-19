import 'package:flutter_settings_screens/flutter_settings_screens.dart';
import 'package:stall_inventory/data/models/product.dart';
import 'package:stall_inventory/data/models/tag.dart';
import 'package:stall_inventory/data/repositories/tag_repository.dart';
import 'package:stall_inventory/features/list/presentation/controllers/controller_base.dart';

class TagController extends ControllerBase<Tag> {
  TagController(super.repository);

  Future<List<Product>> getProductsById(int tagId) async {
    String sortBy = Settings.getValue("key-sort-attribute") ?? "name";

    bool isAscending = Settings.getValue("key-sort-is-ascending") ?? true;

    return (repository as TagRepository).getProductsByTagId(
      tagId,
      sortBy: sortBy,
      isAscending: isAscending,
    );
  }

  Future<List<Tag>> getTagsByProductId(int productId) async {
    String sortBy = "name";

    bool isAscending = true;

    return (repository as TagRepository).getTagsByProductId(
      productId,
      sortBy: sortBy,
      isAscending: isAscending,
    );
  }

  Future<List<Tag>> getSuperTagsByChildId(int tagId) async {
    return (repository as TagRepository).getSuperTagsByChildId(tagId);
  }

  Future<List<Tag>> getSuperTagsByParentId(int tagId) async {
    return (repository as TagRepository).getSuperTagsByParentId(tagId);
  }

  @override
  Future<void> insert(Tag item, {superTagIds = const []}) async {
    await (repository as TagRepository).insert(item, superTagIds: superTagIds);
    items = await repository.getAll();

    notifyListeners();
  }

  @override
  Future<void> update(Tag item, {superTagIds}) async {
    await (repository as TagRepository).update(item, superTagIds: superTagIds);
    items = await repository.getAll();

    notifyListeners();
  }
}
