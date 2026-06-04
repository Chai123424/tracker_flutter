import 'package:tracker_flutter/domain/entities/fuel_record_entity.dart';
import 'package:tracker_flutter/domain/entities/maintenance_record_entity.dart';
import 'package:tracker_flutter/domain/repositories/i_fuel_record_repository.dart';
import 'package:tracker_flutter/domain/repositories/i_maintenance_record_repository.dart';
import 'package:rxdart/rxdart.dart';

class GetMonthlyExpensesUseCase {
  final IFuelRecordRepository _fuelRecordRepository;
  final IMaintenanceRecordRepository _maintenanceRecordRepository;

  GetMonthlyExpensesUseCase(
    this._fuelRecordRepository,
    this._maintenanceRecordRepository,
  );

  Stream<Map<String, double>> call(String userId) {
    return Rx.combineLatest2(
      _fuelRecordRepository.getFuelRecords(userId),
      _maintenanceRecordRepository.getMaintenanceRecords(userId),
      (List<FuelRecordEntity> fuels, List<MaintenanceRecordEntity> maintenance) {
        final Map<String, double> result = {};
        for (final f in fuels) {
          final key = '${f.date.year}-${f.date.month.toString().padLeft(2, '0')}';
          result[key] = (result[key] ?? 0) + f.cost;
        }
        for (final m in maintenance) {
          final key = '${m.date.year}-${m.date.month.toString().padLeft(2, '0')}';
          result[key] = (result[key] ?? 0) + m.cost;
        }
        return result;
      },
    );
  }
}
