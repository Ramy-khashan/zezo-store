import 'package:equatable/equatable.dart';

class Category extends Equatable {
  const Category({required this.id, required this.nameEn, required this.nameAr, this.imageUrl});
  final String id;
  final String nameEn;
  final String nameAr;
  final String? imageUrl;

  factory Category.fromJson(Map<String, dynamic> j) =>
      Category(id: j['id'], nameEn: j['nameEn'], nameAr: j['nameAr'], imageUrl: j['imageUrl']);

  String name(bool ar) => ar ? nameAr : nameEn;

  @override
  List<Object?> get props => [id];
}

class Product extends Equatable {
  const Product({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.price,
    this.salePrice,
    this.descriptionEn,
    this.descriptionAr,
    this.images = const [],
    this.stock = 0,
    this.isFeatured = false,
    this.category,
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
  final bool isFeatured;
  final Category? category;

  bool get onSale => salePrice != null && salePrice! < price;
  double get finalPrice => onSale ? salePrice! : price;
  int get discountPercent => onSale ? ((1 - salePrice! / price) * 100).round() : 0;
  bool get inStock => stock > 0;
  String? get cover => images.isEmpty ? null : images.first;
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
        isFeatured: j['isFeatured'] ?? false,
        category: j['category'] is Map ? Category.fromJson(Map<String, dynamic>.from(j['category'])) : null,
      );

  @override
  List<Object?> get props => [id, stock, price, salePrice];
}

class PromoBanner extends Equatable {
  const PromoBanner({required this.imageUrl, this.titleEn, this.titleAr, this.sortOrder = 0});
  final String imageUrl;
  final String? titleEn;
  final String? titleAr;
  final int sortOrder;

  String? title(bool ar) => ar ? titleAr : titleEn;

  factory PromoBanner.fromJson(Map<String, dynamic> j) =>
      PromoBanner(imageUrl: j['imageUrl'], titleEn: j['titleEn'], titleAr: j['titleAr'], sortOrder: j['sortOrder'] ?? 0);

  @override
  List<Object?> get props => [imageUrl, titleEn, titleAr, sortOrder];
}
