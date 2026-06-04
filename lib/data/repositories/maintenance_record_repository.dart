import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tracker_flutter/core/constants/app_constants.dart';
import 'package:tracker_flutter/data/models/maintenance_record_model.dart';
import 'package:tracker_flutter/domain/entities/maintenance_record_entity.dart';
import 'package:tracker_flutter/domain/repositories/i_maintenance_record_repository.dart';

class MaintenanceRecordRepository implements IMaintenanceRecordRepository {
  final FirebaseFirestore _db;

  MaintenanceRecordRepository({FirebaseFirestore? firebaseFirestore})
      : _db = firebaseFirestore ?? FirebaseFirestore.instance;

  CollectionReference _col(String userId) => _db
      .collection(AppConstants.usersCollection)
      .doc(userId)
      .collection(AppConstants.maintenanceRecordsCollection);

  @override
  Stream<List<MaintenanceRecordEntity>> getMaintenanceRecords(String userId) =>
      _col(userId).snapshots().map((s) => s.docs
          .map((d) => MaintenanceRecordModel.fromJson(
                d.data() as Map<String, dynamic>, d.id))
          .map((model) => MaintenanceRecordEntity(
                id: model.id,
                vehicleId: model.vehicleId,
                vehicleName: model.vehicleName,
                categoryId: model.categoryId,
                categoryName: model.categoryName,
                description: model.description,
                cost: model.cost,
                mileage: model.mileage,
                date: model.date,
                userId: model.userId,
              ))
          .toList());

  @override
  Stream<List<MaintenanceRecordEntity>> getMaintenanceByVehicle(
      String vehicleId, String userId) {
    return _col(userId)
        .where('vehicleId', isEqualTo: vehicleId)
        .snapshots()
        .map((s) => s.docs
            .map((d) => MaintenanceRecordModel.fromJson(
                  d.data() as Map<String, dynamic>, d.id))
            .map((model) => MaintenanceRecordEntity(
                  id: model.id,
                  vehicleId: model.vehicleId,
                  vehicleName: model.vehicleName,
                  categoryId: model.categoryId,
                  categoryName: model.categoryName,
                  description: model.description,
                  cost: model.cost,
                  mileage: model.mileage,
                  date: model.date,
                  userId: model.userId,
                ))
            .toList());
  }

  @override
  Future<void> addMaintenanceRecord(MaintenanceRecordEntity record) async {
    try {
      final recordModel = MaintenanceRecordModel(
        id: record.id,
        vehicleId: record.vehicleId,
        vehicleName: record.vehicleName,
        categoryId: record.categoryId,
        categoryName: record.categoryName,
        description: record.description,
        cost: record.cost,
        mileage: record.mileage,
        date: record.date,
        userId: record.userId,
      );
      await _col(record.userId).add(recordModel.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> deleteMaintenanceRecord(String id, String userId) async {
    try {
      await _col(userId).doc(id).delete();
    } catch (e) {
      rethrow;
    }
  }
}
