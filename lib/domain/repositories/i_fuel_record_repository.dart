import 'package:tracker_flutter/domain/entities/fuel_record_entity.dart';

abstract class IFuelRecordRepository {
  Stream<List<FuelRecordEntity>> getFuelRecords(String userId);
  Stream<List<FuelRecordEntity>> getFuelRecordsByVehicle(
      String vehicleId, String userId);
  Future<void> addFuelRecord(FuelRecordEntity record);
  Future<void> deleteFuelRecord(String id, String userId);
}