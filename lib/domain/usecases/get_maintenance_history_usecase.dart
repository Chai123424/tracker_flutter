import 'package:flutter/material.dart';
import 'package:tracker_flutter/domain/entities/maintenance_record_entity.dart';
import 'package:tracker_flutter/domain/repositories/i_maintenance_record_repository.dart';

class GetMaintenanceHistoryUseCase {
  final IMaintenanceRecordRepository _maintenanceRecordRepository;

  GetMaintenanceHistoryUseCase(this._maintenanceRecordRepository);

  Stream<List<MaintenanceRecordEntity>> call({
    required String userId,
    DateTimeRange? dateRange,
    String? vehicleId,
  }) {
    return _maintenanceRecordRepository.getMaintenanceRecords(userId).map((records) {
      return records.where((m) {
        final inRange = dateRange == null ||
            (m.date.isAfter(dateRange.start) &&
             m.date.isBefore(dateRange.end));
        final forVehicle = vehicleId == null || m.vehicleId == vehicleId;
        return inRange && forVehicle;
      }).toList();
    });
  }
}
