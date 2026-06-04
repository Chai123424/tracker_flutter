import 'package:tracker_flutter/domain/entities/fuel_record_entity.dart';
import 'package:tracker_flutter/domain/entities/maintenance_record_entity.dart';
import 'package:tracker_flutter/domain/repositories/i_fuel_record_repository.dart';
import 'package:tracker_flutter/domain/repositories/i_maintenance_record_repository.dart';
import 'package:rxdart/rxdart.dart';

class GetExpenseBreakdownUseCase {
  final IFuelRecordRepository _fuelRecordRepository;
  final IMaintenanceRecordRepository _maintenanceRecordRepository;

  GetExpenseBreakdownUseCase(
    this._fuelRecordRepository,
    this._maintenanceRecordRepository,
  );

  Stream<Map<String, double>> call(String userId) {
    return Rx.combineLatest2(
      _fuelRecordRepository.getFuelRecords(userId),
      _maintenanceRecordRepository.getMaintenanceRecords(userId),
      (List<FuelRecordEntity> fuels, List<MaintenanceRecordEntity> maintenance) {
        final totalFuel = fuels.fold(0.0, (sum, f) => sum + f.cost);
        final totalMaintenance = maintenance.fold(0.0, (sum, m) => sum + m.cost);
        return {
          'Gasoil': totalFuel,
          'Maintenance': totalMaintenance,
        };
      },
    );
  }
}
