import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tracker_flutter/core/constants/app_constants.dart';
import 'package:tracker_flutter/data/models/sale_model.dart';
import 'package:tracker_flutter/domain/entities/sale_entity.dart';
import 'package:tracker_flutter/domain/repositories/i_sale_repository.dart';

class SaleRepository implements ISaleRepository {
  final FirebaseFirestore _db;

  SaleRepository({FirebaseFirestore? firebaseFirestore})
      : _db = firebaseFirestore ?? FirebaseFirestore.instance;

  CollectionReference _col(String userId) => _db
      .collection(AppConstants.usersCollection)
      .doc(userId)
      .collection(AppConstants.salesCollection);

  @override
  Stream<List<SaleEntity>> getSales(String userId) =>
      _col(userId).orderBy('date', descending: true).snapshots().map((s) => s.docs
          .map((d) => SaleModel.fromJson(d.data() as Map<String, dynamic>, d.id))
          .map((model) => SaleEntity(
                id: model.id,
                itemName: model.itemName,
                quantity: model.quantity,
                price: model.price,
                date: model.date,
                vehicleId: model.vehicleId,
                vehicleName: model.vehicleName,
                userId: model.userId,
              ))
          .toList());

  @override
  Future<void> addSale(SaleEntity sale) async {
    try {
      final saleModel = SaleModel(
        id: sale.id,
        itemName: sale.itemName,
        quantity: sale.quantity,
        price: sale.price,
        date: sale.date,
        vehicleId: sale.vehicleId,
        vehicleName: sale.vehicleName,
        userId: sale.userId,
      );
      await _col(sale.userId).add(saleModel.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> deleteSale(String id, String userId) async {
    try {
      await _col(userId).doc(id).delete();
    } catch (e) {
      rethrow;
    }
  }
}
