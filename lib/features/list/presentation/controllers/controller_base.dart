import 'package:flutter/material.dart';
import 'package:stall_inventory/data/repositories/repository_base.dart';

abstract class ControllerBase<T> extends ChangeNotifier {
  final RepositoryBase<T> repository;
  List<T> items = [];

  String filterQuery = "";

  ControllerBase(this.repository);

  Future<List<T>> getAll() async {
    if (items.isEmpty) {
      items = await repository.getAll();
    }

    return items;
  }

  Future<List<T>> getFilteredItems() async {
    return repository.getFilteredItems(filterQuery);
  }

  void search(String query) {
    filterQuery = query;
    notifyListeners();
  }

  Future<void> insert(T item) async {
    await repository.insert(item);
    items = await repository.getAll();
    notifyListeners();
  }

  Future<void> update(T item) async {
    await repository.update(item);
    items = await repository.getAll();
    notifyListeners();
  }

  Future<void> delete(T item) async {
    await repository.delete(item);
    items = await repository.getAll();
    notifyListeners();
  }
}
