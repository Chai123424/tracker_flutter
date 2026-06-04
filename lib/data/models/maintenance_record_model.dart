import 'package:cloud_firestore/cloud_firestore.dart';

class MaintenanceRecordModel {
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

  const MaintenanceRecordModel({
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

  factory MaintenanceRecordModel.fromJson(
      Map<String, dynamic> json, String documentId) {
    return MaintenanceRecordModel(
      id: documentId,
      vehicleId: json['vehicleId'] ?? '',
      vehicleName: json['vehicleName'] ?? '',
      categoryId: json['categoryId'] ?? '',
      categoryName: json['categoryName'] ?? '',
      description: json['description'] ?? '',
      cost: (json['cost'] as num?)?.toDouble() ?? 0.0,
      mileage: json['mileage'] ?? 0,
      date: (json['date'] as Timestamp).toDate(),
      userId: json['userId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'vehicleId': vehicleId,
    'vehicleName': vehicleName,
    'categoryId': categoryId,
    'categoryName': categoryName,
    'description': description,
    'cost': cost,
    'mileage': mileage,
    'date': Timestamp.fromDate(date),
    'userId': userId,
  };

  MaintenanceRecordModel copyWith({
    String? id, String? vehicleId, String? vehicleName,
    String? categoryId, String? categoryName, String? description,
    double? cost, int? mileage, DateTime? date, String? userId,
  }) => MaintenanceRecordModel(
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

  static MaintenanceRecordModel empty() => MaintenanceRecordModel(
    id: '', vehicleId: '', vehicleName: '',
    categoryId: '', categoryName: '', description: '',
    cost: 0.0, mileage: 0, date: DateTime.now(), userId: '');
}