import 'package:equatable/equatable.dart';

enum SubscriptionType { monthly, annual }

extension SubscriptionTypeExtension on SubscriptionType {
  String get name {
    switch (this) {
      case SubscriptionType.monthly:
        return 'monthly';
      case SubscriptionType.annual:
        return 'annual';
    }
  }

  double get price {
    switch (this) {
      case SubscriptionType.monthly:
        return 299.0;
      case SubscriptionType.annual:
        return 2990.0;
    }
  }

  String get displayPrice {
    switch (this) {
      case SubscriptionType.monthly:
        return '299 ₽ / месяц';
      case SubscriptionType.annual:
        return '2990 ₽ / год';
    }
  }

  static SubscriptionType fromString(String value) {
    switch (value) {
      case 'monthly':
        return SubscriptionType.monthly;
      case 'annual':
        return SubscriptionType.annual;
      default:
        throw ArgumentError('Unknown subscription type: $value');
    }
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
      type: SubscriptionTypeExtension.fromString(json['type'] as String),
      purchaseDate: DateTime.parse(json['purchaseDate'] as String),
      isActive: json['isActive'] as bool,
      price: (json['price'] as num).toDouble(),
    );
  }
}
