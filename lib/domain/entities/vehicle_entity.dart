import 'package:flutter/foundation.dart'; // For @required

@immutable
class VehicleEntity {
  final String id;
  final String brand;
  final String model;
  final String licensePlate;
  final int year;
  final String userId;

  const VehicleEntity({
    required this.id,
    required this.brand,
    required this.model,
    required this.licensePlate,
    required this.year,
    required this.userId,
  });

  VehicleEntity copyWith({
    String? id, String? brand, String? model,
    String? licensePlate, int? year, String? userId,
  }) {
    return VehicleEntity(
      id: id ?? this.id,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      licensePlate: licensePlate ?? this.licensePlate,
      year: year ?? this.year,
      userId: userId ?? this.userId,
    );
  }

  static VehicleEntity empty() => const VehicleEntity(
    id: '', brand: '', model: '',
    licensePlate: '', year: 0, userId: '');

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is VehicleEntity &&
      other.id == id &&
      other.brand == brand &&
      other.model == model &&
      other.licensePlate == licensePlate &&
      other.year == year &&
      other.userId == userId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      brand.hashCode ^
      model.hashCode ^
      licensePlate.hashCode ^
      year.hashCode ^
      userId.hashCode;
  }
}