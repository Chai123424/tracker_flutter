import 'package:cloud_firestore/cloud_firestore.dart';

class SaleModel {
  final String id;
  final String itemName;
  final int quantity;
  final double price;
  final DateTime date;
  final String? vehicleId;
  final String? vehicleName;
  final String userId;

  const SaleModel({
    required this.id,
    required this.itemName,
    required this.quantity,
    required this.price,
    required this.date,
    this.vehicleId,
    this.vehicleName,
    required this.userId,
  });

  factory SaleModel.fromJson(Map<String, dynamic> json, String documentId) {
    return SaleModel(
      id: documentId,
      itemName: json['itemName'] ?? '',
      quantity: json['quantity'] ?? 0,
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      date: (json['date'] as Timestamp).toDate(),
      vehicleId: json['vehicleId'],
      vehicleName: json['vehicleName'],
      userId: json['userId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'itemName': itemName,
        'quantity': quantity,
        'price': price,
        'date': Timestamp.fromDate(date),
        'vehicleId': vehicleId,
        'vehicleName': vehicleName,
        'userId': userId,
      };
}
