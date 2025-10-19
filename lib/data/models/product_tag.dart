class ProductTag {
  final int product;
  final int tag;

  const ProductTag({required this.product, required this.tag});

  Map<String, Object?> toMap() {
    return {'product': product, 'tag': tag};
  }

  @override
  String toString() {
    return 'ProductTag{product: $product, tag: $tag}';
  }
}
