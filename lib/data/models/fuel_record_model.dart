import 'package:cloud_firestore/cloud_firestore.dart';

class FuelRecordModel {
  final String id;
  final String vehicleId;
  final String vehicleName;
  final double liters;
  final double cost;
  final int mileage;
  final DateTime date;
  final String userId;

  const FuelRecordModel({
    required this.id,
    required this.vehicleId,
    required this.vehicleName,
    required this.liters,
    required this.cost,
    required this.mileage,
    required this.date,
    required this.userId,
  });

  factory FuelRecordModel.fromJson(
      Map<String, dynamic> json, String documentId) {
    return FuelRecordModel(
      id: documentId,
      vehicleId: json['vehicleId'] ?? '',
      vehicleName: json['vehicleName'] ?? '',
      liters: (json['liters'] as num?)?.toDouble() ?? 0.0,
      cost: (json['cost'] as num?)?.toDouble() ?? 0.0,
      mileage: json['mileage'] ?? 0,
      date: (json['date'] as Timestamp).toDate(),
      userId: json['userId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'vehicleId': vehicleId,
    'vehicleName': vehicleName,
    'liters': liters,
    'cost': cost,
    'mileage': mileage,
    'date': Timestamp.fromDate(date),
    'userId': userId,
  };

  FuelRecordModel copyWith({
    String? id, String? vehicleId, String? vehicleName,
    double? liters, double? cost, int? mileage,
    DateTime? date, String? userId,
  }) => FuelRecordModel(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    vehicleName: vehicleName ?? this.vehicleName,
    liters: liters ?? this.liters,
    cost: cost ?? this.cost,
    mileage: mileage ?? this.mileage,
    date: date ?? this.date,
    userId: userId ?? this.userId,
  );

  static FuelRecordModel empty() => FuelRecordModel(
    id: '', vehicleId: '', vehicleName: '',
    liters: 0.0, cost: 0.0, mileage: 0,
    date: DateTime.now(), userId: '');
}