import 'package:tracker_flutter/domain/entities/vehicle_entity.dart';

abstract class IVehicleRepository {
  Stream<List<VehicleEntity>> getVehicles(String userId);
  Future<void> addVehicle(VehicleEntity vehicle);
  Future<void> updateVehicle(VehicleEntity vehicle);
  Future<void> deleteVehicle(String id, String userId);
}