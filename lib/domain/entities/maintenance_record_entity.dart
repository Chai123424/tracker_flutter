import 'package:flutter/foundation.dart';

@immutable
class MaintenanceRecordEntity {
  final String id;
  final String vehicleId;
  final String vehicleName;
  final String categoryId;
  final String categoryName;
  final String description;
  final double cost;
  final int mileage;
  final DateTime date;
  final String userId;

  const MaintenanceRecordEntity({
    required this.id,
    required this.vehicleId,
    required this.vehicleName,
    required this.categoryId,
    required this.categoryName,
    required this.description,
    required this.cost,
    required this.mileage,
    required this.date,
    required this.userId,
  });

  MaintenanceRecordEntity copyWith({
    String? id, String? vehicleId, String? vehicleName,
    String? categoryId, String? categoryName, String? description,
    double? cost, int? mileage, DateTime? date, String? userId,
  }) {
    return MaintenanceRecordEntity(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      vehicleName: vehicleName ?? this.vehicleName,
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      description: description ?? this.description,
      cost: cost ?? this.cost,
      mileage: mileage ?? this.mileage,
      date: date ?? this.date,
      userId: userId ?? this.userId,
    );
  }

  static MaintenanceRecordEntity empty() => MaintenanceRecordEntity(
    id: '', vehicleId: '', vehicleName: '',
    categoryId: '', categoryName: '', description: '',
    cost: 0.0, mileage: 0, date: DateTime.now(), userId: '');

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is MaintenanceRecordEntity &&
      other.id == id &&
      other.vehicleId == vehicleId &&
      other.vehicleName == vehicleName &&
      other.categoryId == categoryId &&
      other.categoryName == categoryName &&
      other.description == description &&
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
      categoryId.hashCode ^
      categoryName.hashCode ^
      description.hashCode ^
      cost.hashCode ^
      mileage.hashCode ^
      date.hashCode ^
      userId.hashCode;
  }
}