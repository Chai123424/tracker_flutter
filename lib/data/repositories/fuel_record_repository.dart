import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tracker_flutter/core/constants/app_constants.dart';
import 'package:tracker_flutter/data/models/fuel_record_model.dart';
import 'package:tracker_flutter/domain/entities/fuel_record_entity.dart';
import 'package:tracker_flutter/domain/repositories/i_fuel_record_repository.dart';

class FuelRecordRepository implements IFuelRecordRepository {
  final FirebaseFirestore _db;

  FuelRecordRepository({FirebaseFirestore? firebaseFirestore})
      : _db = firebaseFirestore ?? FirebaseFirestore.instance;

  CollectionReference _col(String userId) => _db
      .collection(AppConstants.usersCollection)
      .doc(userId)
      .collection(AppConstants.fuelRecordsCollection);

  @override
  Stream<List<FuelRecordEntity>> getFuelRecords(String userId) =>
      _col(userId).snapshots().map((s) => s.docs
          .map((d) => FuelRecordModel.fromJson(
                d.data() as Map<String, dynamic>, d.id))
          .map((model) => FuelRecordEntity(
                id: model.id,
                vehicleId: model.vehicleId,
                vehicleName: model.vehicleName,
                liters: model.liters,
                cost: model.cost,
                mileage: model.mileage,
                date: model.date,
                userId: model.userId,
              ))
          .toList());

  @override
  Stream<List<FuelRecordEntity>> getFuelRecordsByVehicle(
      String vehicleId, String userId) {
    return _col(userId)
        .where('vehicleId', isEqualTo: vehicleId)
        .snapshots()
        .map((s) => s.docs
            .map((d) => FuelRecordModel.fromJson(
                  d.data() as Map<String, dynamic>, d.id))
            .map((model) => FuelRecordEntity(
                  id: model.id,
                  vehicleId: model.vehicleId,
                  vehicleName: model.vehicleName,
                  liters: model.liters,
                  cost: model.cost,
                  mileage: model.mileage,
                  date: model.date,
                  userId: model.userId,
                ))
            .toList());
  }

  @override
  Future<void> addFuelRecord(FuelRecordEntity record) async {
    try {
      final recordModel = FuelRecordModel(
        id: record.id,
        vehicleId: record.vehicleId,
        vehicleName: record.vehicleName,
        liters: record.liters,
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
  Future<void> deleteFuelRecord(String id, String userId) async {
    try {
      await _col(userId).doc(id).delete();
    } catch (e) {
      rethrow;
    }
  }
}
