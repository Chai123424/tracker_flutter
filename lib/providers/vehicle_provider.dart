import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tracker_flutter/data/repositories/vehicle_repository.dart';
import 'package:tracker_flutter/domain/entities/vehicle_entity.dart';
import 'package:tracker_flutter/providers/auth_provider.dart';

final vehicleRepositoryProvider =
    Provider<VehicleRepository>((ref) => VehicleRepository());

final vehiclesProvider = StreamProvider<List<VehicleEntity>>((ref) {
  final user = ref.watch(userProvider);
  if (user == null) return Stream.value([]);
  return ref.watch(vehicleRepositoryProvider)
            .getVehicles(user.uid);
});
