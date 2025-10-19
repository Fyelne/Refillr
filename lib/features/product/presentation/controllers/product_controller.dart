import 'package:flutter_settings_screens/flutter_settings_screens.dart';
import 'package:stall_inventory/data/models/product.dart';
import 'package:stall_inventory/data/repositories/product_repository.dart';
import 'package:stall_inventory/features/list/presentation/controllers/edit_controller_base.dart';

class ProductController extends EditControllerBase<Product> {
  ProductController(super.repository);

  @override
  Future<List<Product>> getFilteredItems() async {
    return (repository as ProductRepository).getFilteredItems(
      filterQuery,
      sortBy: Settings.getValue('sortBy') ?? 'name',
      isAscending: Settings.getValue('isAscending') ?? true,
    );
  }

  /// Quick stock edit (e.g. +1)
  @override
  Future<void> quickEdit(Product item, {int delta = 1}) async {
    final updated = Product(
      id: item.id,
      code: item.code,
      name: item.name,
      simpleName: item.simpleName,
      stock: item.stock + delta,
    );
    await update(updated);
  }

  @override
  Future<void> insert(Product item, {tagIds = const []}) async {
    await (repository as ProductRepository).insert(item, tagIds: tagIds);
    items = await repository.getAll();

    notifyListeners();
  }

  @override
  Future<void> update(Product item, {tagIds}) async {
    await (repository as ProductRepository).update(item, tagIds: tagIds);
    items = await repository.getAll();

    notifyListeners();
  }
}
