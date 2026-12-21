import 'package:equatable/equatable.dart';

import '../../constants/app_enum.dart';

class OrderItem extends Equatable {
  const OrderItem({required this.productId, required this.quantity, required this.unitPrice, this.nameEn, this.nameAr, this.image});
  final String productId;
  final int quantity;
  final double unitPrice;
  final String? nameEn;
  final String? nameAr;
  final String? image;

  double get total => unitPrice * quantity;
  String? name(bool ar) => ar ? nameAr : nameEn;

  factory OrderItem.fromJson(Map<String, dynamic> j) => OrderItem(
        productId: j['productId']?.toString() ?? '',
        quantity: (j['quantity'] as num?)?.toInt() ?? 1,
        unitPrice: (j['unitPrice'] as num?)?.toDouble() ?? 0,
        nameEn: j['nameEn'],
        nameAr: j['nameAr'],
        image: j['image'],
      );

  Map<String, dynamic> toJson() => {
        'productId': productId,
        'quantity': quantity,
        'unitPrice': unitPrice,
        if (nameEn != null) 'nameEn': nameEn,
        if (nameAr != null) 'nameAr': nameAr,
        if (image != null) 'image': image,
      };

  @override
  List<Object?> get props => [productId, quantity, unitPrice];
}

class Order extends Equatable {
  const Order({
    required this.id,
    required this.status,
    required this.items,
    required this.subtotal,
    required this.shippingFee,
    required this.discount,
    required this.total,
    required this.address,
    this.couponCode,
    this.createdAt,
  });

  final String id;
  final OrderStatus status;
  final List<OrderItem> items;
  final double subtotal;
  final double shippingFee;
  final double discount;
  final double total;
  final Map<String, dynamic> address;
  final String? couponCode;
  final DateTime? createdAt;

  int get itemCount => items.fold(0, (s, i) => s + i.quantity);

  factory Order.fromJson(Map<String, dynamic> j) {
    double n(String k) => (j[k] as num?)?.toDouble() ?? 0;
    return Order(
      id: j['id'],
      status: OrderStatus.values.asNameMap()[j['status']] ?? OrderStatus.pending,
      items: ((j['items'] as List?) ?? []).map((e) => OrderItem.fromJson(Map<String, dynamic>.from(e as Map))).toList(),
      subtotal: n('subtotal'),
      shippingFee: n('shippingFee'),
      discount: n('discount'),
      total: n('total'),
      address: Map<String, dynamic>.from((j['shippingAddress'] as Map?) ?? {}),
      couponCode: j['couponCode'],
      createdAt: DateTime.tryParse(j['createdAt']?.toString() ?? ''),
    );
  }

  @override
  List<Object?> get props => [id, status];
}

class UserProfile extends Equatable {
  const UserProfile({required this.id, required this.fullName, required this.email, this.phone});
  final String id;
  final String fullName;
  final String email;
  final String? phone;

  String get initials => fullName.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).take(2).map((w) => w[0].toUpperCase()).join();

  factory UserProfile.fromJson(Map<String, dynamic> j) =>
      UserProfile(id: j['id'], fullName: j['fullName'] ?? '', email: j['email'] ?? '', phone: j['phone']);

  @override
  List<Object?> get props => [id, fullName, email, phone];
}

class ChatMessage extends Equatable {
  const ChatMessage({required this.id, required this.senderId, required this.text, this.createdAt});
  final String id;
  final String senderId;
  final String text;
  final DateTime? createdAt;

  factory ChatMessage.fromJson(Map<String, dynamic> j) => ChatMessage(
        id: j['id']?.toString() ?? '',
        senderId: j['senderId']?.toString() ?? '',
        text: j['text']?.toString() ?? '',
        createdAt: DateTime.tryParse(j['createdAt']?.toString() ?? ''),
      );

  @override
  List<Object?> get props => [id, senderId, text];
}
