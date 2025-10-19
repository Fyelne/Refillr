import 'package:stall_inventory/data/providers/database_provider.dart';

abstract class RepositoryBase<T> {
  final DatabaseProvider databaseProvider;

  RepositoryBase(this.databaseProvider);

  Future<void> insert(T item);
  Future<List<T>> getAll();
  Future<List<T>> getFilteredItems(String filterQuery);
  Future<void> update(T item);
  Future<void> delete(T item);
}
