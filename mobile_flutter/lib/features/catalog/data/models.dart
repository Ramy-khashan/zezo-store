class Category {
  Category({required this.id, required this.nameEn, required this.nameAr, this.imageUrl});
  final String id;
  final String nameEn;
  final String nameAr;
  final String? imageUrl;

  factory Category.fromJson(Map<String, dynamic> j) =>
      Category(id: j['id'], nameEn: j['nameEn'], nameAr: j['nameAr'], imageUrl: j['imageUrl']);

  String name(bool ar) => ar ? nameAr : nameEn;
}

class Product {
  Product({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.price,
    this.salePrice,
    this.descriptionEn,
    this.descriptionAr,
    this.images = const [],
    this.stock = 0,
  });

  final String id;
  final String nameEn;
  final String nameAr;
  final double price;
  final double? salePrice;
  final String? descriptionEn;
  final String? descriptionAr;
  final List<String> images;
  final int stock;

  double get finalPrice => salePrice ?? price;
  String name(bool ar) => ar ? nameAr : nameEn;
  String? description(bool ar) => ar ? descriptionAr : descriptionEn;

  factory Product.fromJson(Map<String, dynamic> j) => Product(
        id: j['id'],
        nameEn: j['nameEn'],
        nameAr: j['nameAr'],
        price: (j['price'] as num).toDouble(),
        salePrice: (j['salePrice'] as num?)?.toDouble(),
        descriptionEn: j['descriptionEn'],
        descriptionAr: j['descriptionAr'],
        images: ((j['images'] as List?) ?? []).map((e) => e.toString()).toList(),
        stock: j['stock'] ?? 0,
      );
}
