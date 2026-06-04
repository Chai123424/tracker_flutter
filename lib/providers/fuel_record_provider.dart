import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tracker_flutter/data/repositories/fuel_record_repository.dart';
import 'package:tracker_flutter/domain/entities/fuel_record_entity.dart';
import 'package:tracker_flutter/providers/auth_provider.dart';

final fuelRecordRepositoryProvider =
    Provider<FuelRecordRepository>((ref) => FuelRecordRepository());

final fuelRecordsProvider =
    StreamProvider<List<FuelRecordEntity>>((ref) {
  final user = ref.watch(userProvider);
  if (user == null) return Stream.value([]);
  return ref.watch(fuelRecordRepositoryProvider)
            .getFuelRecords(user.uid);
});

final fuelRecordsByVehicleProvider =
    StreamProvider.family<List<FuelRecordEntity>, String>(
        (ref, vehicleId) {
  final user = ref.watch(userProvider);
  if (user == null) return Stream.value([]);
  return ref.watch(fuelRecordRepositoryProvider)
            .getFuelRecordsByVehicle(vehicleId, user.uid);
});
