import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tracker_flutter/domain/entities/fuel_record_entity.dart';
import 'package:tracker_flutter/domain/entities/maintenance_record_entity.dart';
import 'package:tracker_flutter/providers/fuel_record_provider.dart';
import 'package:tracker_flutter/providers/maintenance_record_provider.dart';
import 'package:tracker_flutter/domain/usecases/get_monthly_expenses_usecase.dart';
import 'package:tracker_flutter/domain/usecases/get_expense_breakdown_usecase.dart';
import 'package:tracker_flutter/domain/usecases/get_maintenance_history_usecase.dart';
import 'package:tracker_flutter/providers/auth_provider.dart';

// Usecase providers
final getMonthlyExpensesUseCaseProvider = Provider<GetMonthlyExpensesUseCase>((ref) {
  return GetMonthlyExpensesUseCase(
    ref.watch(fuelRecordRepositoryProvider),
    ref.watch(maintenanceRecordRepositoryProvider),
  );
});

final getExpenseBreakdownUseCaseProvider = Provider<GetExpenseBreakdownUseCase>((ref) {
  return GetExpenseBreakdownUseCase(
    ref.watch(fuelRecordRepositoryProvider),
    ref.watch(maintenanceRecordRepositoryProvider),
  );
});

final getMaintenanceHistoryUseCaseProvider = Provider<GetMaintenanceHistoryUseCase>((ref) {
  return GetMaintenanceHistoryUseCase(
    ref.watch(maintenanceRecordRepositoryProvider),
  );
});


// State Providers for Dashboard filters
final dateRangeProvider =
    StateProvider<DateTimeRange?>((ref) => null);

final selectedVehicleIdProvider =
    StateProvider<String?>((ref) => null);

// Filtered Maintenance Provider (using UseCase)
final filteredMaintenanceProvider =
    StreamProvider<List<MaintenanceRecordEntity>>((ref) {
  final user = ref.watch(userProvider);
  if (user == null) return Stream.value([]);

  final dateRange = ref.watch(dateRangeProvider);
  final vehicleId = ref.watch(selectedVehicleIdProvider);
  final getMaintenanceHistory = ref.watch(getMaintenanceHistoryUseCaseProvider);

  return getMaintenanceHistory(
    userId: user.uid,
    dateRange: dateRange,
    vehicleId: vehicleId,
  );
});

// Monthly Expenses Provider (using UseCase)
final monthlyExpensesProvider =
    StreamProvider<Map<String, double>>((ref) {
  final user = ref.watch(userProvider);
  if (user == null) return Stream.value({});

  final getMonthlyExpenses = ref.watch(getMonthlyExpensesUseCaseProvider);
  return getMonthlyExpenses(user.uid);
});

// Expense Breakdown Provider (using UseCase)
final expenseBreakdownProvider =
    StreamProvider<Map<String, double>>((ref) {
  final user = ref.watch(userProvider);
  if (user == null) return Stream.value({});

  final getExpenseBreakdown = ref.watch(getExpenseBreakdownUseCaseProvider);
  return getExpenseBreakdown(user.uid);
});
