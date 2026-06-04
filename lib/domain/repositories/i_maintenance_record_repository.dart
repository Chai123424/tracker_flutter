import 'package:tracker_flutter/domain/entities/maintenance_record_entity.dart';

abstract class IMaintenanceRecordRepository {
  Stream<List<MaintenanceRecordEntity>> getMaintenanceRecords(String userId);
  Stream<List<MaintenanceRecordEntity>> getMaintenanceByVehicle(
      String vehicleId, String userId);
  Future<void> addMaintenanceRecord(MaintenanceRecordEntity record);
  Future<void> deleteMaintenanceRecord(String id, String userId);
}