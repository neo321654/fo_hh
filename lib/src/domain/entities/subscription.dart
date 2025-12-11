import 'package:equatable/equatable.dart';

enum SubscriptionType {
  monthly(
    price: 299.0,
    displayPrice: '299 ₽ / месяц',
    name: 'monthly',
  ),
  annual(
    price: 2990.0,
    displayPrice: '2990 ₽ / год',
    name: 'annual',
  );

  const SubscriptionType({
    required this.price,
    required this.displayPrice,
    required this.name,
  });

  final double price;
  final String displayPrice;
  final String name;

  static SubscriptionType fromString(String value) {
    return values.firstWhere((e) => e.name == value);
  }
}

class Subscription extends Equatable {
  final String id;
  final SubscriptionType type;
  final DateTime purchaseDate;
  final bool isActive;
  final double price;

  const Subscription({
    required this.id,
    required this.type,
    required this.purchaseDate,
    required this.isActive,
    required this.price,
  });

  @override
  List<Object?> get props => [id, type, purchaseDate, isActive, price];

  Subscription copyWith({
    String? id,
    SubscriptionType? type,
    DateTime? purchaseDate,
    bool? isActive,
    double? price,
  }) {
    return Subscription(
      id: id ?? this.id,
      type: type ?? this.type,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      isActive: isActive ?? this.isActive,
      price: price ?? this.price,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'purchaseDate': purchaseDate.toIso8601String(),
      'isActive': isActive,
      'price': price,
    };
  }

  factory Subscription.fromJson(Map<String, dynamic> json) {
    return Subscription(
      id: json['id'] as String,
      type: SubscriptionType.fromString(json['type'] as String),
      purchaseDate: DateTime.parse(json['purchaseDate'] as String),
      isActive: json['isActive'] as bool,
      price: (json['price'] as num).toDouble(),
    );
  }
}
