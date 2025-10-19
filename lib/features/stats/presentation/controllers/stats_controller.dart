import 'package:flutter/foundation.dart';
import 'package:stall_inventory/data/repositories/stats_repository.dart';

class StatsController extends ChangeNotifier {
  final StatsRepository repository;

  StatsController(this.repository);

  Future<List<Map<String, dynamic>>> getMostRefilledProducts() async {
    return repository.getMostRefilledProducts();
  }

  Future<List<Map<String, dynamic>>> getStockLevels() async {
    return repository.getStockLevels();
  }

  Future<List<Map<String, dynamic>>> getRefillFrequency() async {
    return repository.getRefillFrequency();
  }

  Future<int> getQuantityRefilled() async {
    return repository.getQuantityRefilled();
  }

  Future<List<Map<String, dynamic>>> getTagHierarchy() async {
    return repository.getTagHierarchy();
  }

  Future<List<Map<String, dynamic>>> getTagNetworkRelations() async {
    return repository.getTagNetworkRelations();
  }

  Future<List<Map<String, dynamic>>> getDetailedProductList() async {
    return repository.getDetailedProductList();
  }

  Future<Map<String, dynamic>> getRefillLogSummary() async {
    return repository.getRefillLogSummary();
  }

  Future<List<Map<String, dynamic>>> getStockHeatmapData() async {
    return repository.getStockHeatmapData();
  }

  Future<List<Map<String, dynamic>>> getRefillTrend({
    bool weekly = false,
  }) async {
    return repository.getRefillTrend(weekly: weekly);
  }

  Future<int> getTotalProducts() async {
    return repository.getTotalProducts();
  }

  Future<int> getLowStockCount({int threshold = -1}) async {
    return repository.getLowStockCount(threshold: threshold);
  }

  Future<int> getRefillsThisMonth() async {
    return repository.getRefillsThisMonth();
  }

  Future<List<Map<String, dynamic>>> getLowStockProducts({
    int threshold = -1,
  }) async {
    return repository.getLowStockProducts(threshold: threshold);
  }
}
