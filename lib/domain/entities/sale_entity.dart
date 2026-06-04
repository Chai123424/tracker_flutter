import 'package:flutter/foundation.dart';

@immutable
class SaleEntity {
  final String id;
  final String itemName;
  final int quantity;
  final double price;
  final DateTime date;
  final String? vehicleId;
  final String? vehicleName;
  final String userId;

  const SaleEntity({
    required this.id,
    required this.itemName,
    required this.quantity,
    required this.price,
    required this.date,
    this.vehicleId,
    this.vehicleName,
    required this.userId,
  });

  double get totalCost => price * quantity;

  SaleEntity copyWith({
    String? id,
    String? itemName,
    int? quantity,
    double? price,
    DateTime? date,
    String? vehicleId,
    String? vehicleName,
    String? userId,
  }) {
    return SaleEntity(
      id: id ?? this.id,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
      date: date ?? this.date,
      vehicleId: vehicleId ?? this.vehicleId,
      vehicleName: vehicleName ?? this.vehicleName,
      userId: userId ?? this.userId,
    );
  }

  static SaleEntity empty() => SaleEntity(
        id: '',
        itemName: '',
        quantity: 0,
        price: 0.0,
        date: DateTime.now(),
        userId: '',
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is SaleEntity &&
        other.id == id &&
        other.itemName == itemName &&
        other.quantity == quantity &&
        other.price == price &&
        other.date == date &&
        other.vehicleId == vehicleId &&
        other.vehicleName == vehicleName &&
        other.userId == userId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        itemName.hashCode ^
        quantity.hashCode ^
        price.hashCode ^
        date.hashCode ^
        vehicleId.hashCode ^
        vehicleName.hashCode ^
        userId.hashCode;
  }
}
