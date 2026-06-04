import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tracker_flutter/data/repositories/maintenance_record_repository.dart';
import 'package:tracker_flutter/domain/entities/maintenance_record_entity.dart';
import 'package:tracker_flutter/providers/auth_provider.dart';

final maintenanceRecordRepositoryProvider =
    Provider<MaintenanceRecordRepository>((ref) => MaintenanceRecordRepository());

final maintenanceRecordsProvider =
    StreamProvider<List<MaintenanceRecordEntity>>((ref) {
  final user = ref.watch(userProvider);
  if (user == null) return Stream.value([]);
  return ref.watch(maintenanceRecordRepositoryProvider)
            .getMaintenanceRecords(user.uid);
});

final maintenanceRecordsByVehicleProvider =
    StreamProvider.family<List<MaintenanceRecordEntity>, String>(
        (ref, vehicleId) {
  final user = ref.watch(userProvider);
  if (user == null) return Stream.value([]);
  return ref.watch(maintenanceRecordRepositoryProvider)
            .getMaintenanceByVehicle(vehicleId, user.uid);
});
