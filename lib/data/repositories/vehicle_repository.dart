import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tracker_flutter/core/constants/app_constants.dart';
import 'package:tracker_flutter/data/models/vehicle_model.dart';
import 'package:tracker_flutter/domain/entities/vehicle_entity.dart';
import 'package:tracker_flutter/domain/repositories/i_vehicle_repository.dart';

class VehicleRepository implements IVehicleRepository {
  final FirebaseFirestore _db;

  VehicleRepository({FirebaseFirestore? firebaseFirestore})
      : _db = firebaseFirestore ?? FirebaseFirestore.instance;

  CollectionReference _col(String userId) => _db
      .collection(AppConstants.usersCollection)
      .doc(userId)
      .collection(AppConstants.vehiclesCollection);

  @override
  Stream<List<VehicleEntity>> getVehicles(String userId) =>
      _col(userId).snapshots().map((s) => s.docs
          .map((d) => VehicleModel.fromJson(
                d.data() as Map<String, dynamic>, d.id))
          .map((model) => VehicleEntity(
                id: model.id,
                brand: model.brand,
                model: model.model,
                licensePlate: model.licensePlate,
                year: model.year,
                userId: model.userId,
              ))
          .toList());

  @override
  Future<void> addVehicle(VehicleEntity vehicle) async {
    try {
      final vehicleModel = VehicleModel(
        id: vehicle.id,
        brand: vehicle.brand,
        model: vehicle.model,
        licensePlate: vehicle.licensePlate,
        year: vehicle.year,
        userId: vehicle.userId,
      );
      await _col(vehicle.userId).add(vehicleModel.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> updateVehicle(VehicleEntity vehicle) async {
    try {
      final vehicleModel = VehicleModel(
        id: vehicle.id,
        brand: vehicle.brand,
        model: vehicle.model,
        licensePlate: vehicle.licensePlate,
        year: vehicle.year,
        userId: vehicle.userId,
      );
      await _col(vehicle.userId).doc(vehicle.id).update(vehicleModel.toJson());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> deleteVehicle(String id, String userId) async {
    try {
      await _col(userId).doc(id).delete();
    } catch (e) {
      rethrow;
    }
  }
}
