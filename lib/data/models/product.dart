import 'package:stall_inventory/data/models/model_base.dart';

class Product extends ModelBase {
  final String code;
  final String name;
  final String? simpleName;
  final int stock;

  Product({
    required super.id,
    required this.code,
    required this.name,
    this.simpleName,
    this.stock = 0,
  });

  int compareTo(Product b, {String sortBy = 'name', bool isAscending = true}) {
    int comparison = 0;

    switch (sortBy) {
      case 'name':
        comparison = isAscending
            ? name.compareTo(b.name)
            : b.name.compareTo(name);
        break;
      case 'code':
        comparison = isAscending
            ? code.compareTo(b.code)
            : b.code.compareTo(code);
        break;
      case 'simpleName':
        if (simpleName != null && b.simpleName != null) {
          comparison = isAscending
              ? simpleName!.compareTo(b.simpleName!)
              : b.simpleName!.compareTo(simpleName!);
        } else if (simpleName != null) {
          comparison = isAscending ? -1 : 1;
        } else if (b.simpleName != null) {
          comparison = isAscending ? 1 : -1;
        }
        break;
      case 'stock':
        comparison = isAscending
            ? stock.compareTo(b.stock)
            : b.stock.compareTo(stock);
        break;
      default:
        throw ArgumentError(
          'sortBy should be one of name, code, simpleName, or stock',
        );
    }

    return comparison;
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      code: json['code'],
      name: json['name'],
      simpleName: json['simpleName'],
      stock: json['stock'],
    );
  }

  @override
  Map<String, Object?> toMap() {
    return {
      'id': id <= 0 ? null : id,
      'code': code,
      'name': name,
      'simpleName': simpleName,
      'stock': stock,
    };
  }

  @override
  String toString() {
    return 'Product{id: $id, code: $code name: $name, simpleName: $simpleName stock: $stock}';
  }
}
