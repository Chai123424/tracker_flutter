import 'package:flutter/foundation.dart';

@immutable
class FuelRecordEntity {
  final String id;
  final String vehicleId;
  final String vehicleName;
  final double liters;
  final double cost;
  final int mileage;
  final DateTime date;
  final String userId;

  const FuelRecordEntity({
    required this.id,
    required this.vehicleId,
    required this.vehicleName,
    required this.liters,
    required this.cost,
    required this.mileage,
    required this.date,
    required this.userId,
  });

  FuelRecordEntity copyWith({
    String? id, String? vehicleId, String? vehicleName,
    double? liters, double? cost, int? mileage,
    DateTime? date, String? userId,
  }) {
    return FuelRecordEntity(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      vehicleName: vehicleName ?? this.vehicleName,
      liters: liters ?? this.liters,
      cost: cost ?? this.cost,
      mileage: mileage ?? this.mileage,
      date: date ?? this.date,
      userId: userId ?? this.userId,
    );
  }

  static FuelRecordEntity empty() => FuelRecordEntity(
    id: '', vehicleId: '', vehicleName: '',
    liters: 0.0, cost: 0.0, mileage: 0,
    date: DateTime.now(), userId: '');

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is FuelRecordEntity &&
      other.id == id &&
      other.vehicleId == vehicleId &&
      other.vehicleName == vehicleName &&
      other.liters == liters &&
      other.cost == cost &&
      other.mileage == mileage &&
      other.date == date &&
      other.userId == userId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      vehicleId.hashCode ^
      vehicleName.hashCode ^
      liters.hashCode ^
      cost.hashCode ^
      mileage.hashCode ^
      date.hashCode ^
      userId.hashCode;
  }
}