import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tracker_flutter/providers/auth_provider.dart';

// Placeholder imports for screens - will be replaced with actual screen imports later
import 'package:tracker_flutter/presentation/screens/auth/login_screen.dart';
import 'package:tracker_flutter/presentation/screens/dashboard/dashboard_screen.dart';
import 'package:tracker_flutter/presentation/screens/vehicles/vehicle_list_screen.dart';
import 'package:tracker_flutter/presentation/screens/vehicles/add_vehicle_screen.dart';
import 'package:tracker_flutter/presentation/screens/fuel/fuel_list_screen.dart';
import 'package:tracker_flutter/presentation/screens/fuel/add_fuel_screen.dart';
import 'package:tracker_flutter/presentation/screens/maintenance/maintenance_list_screen.dart';
import 'package:tracker_flutter/presentation/screens/maintenance/add_maintenance_screen.dart';
import 'package:tracker_flutter/presentation/screens/categories/category_list_screen.dart';
import 'package:tracker_flutter/presentation/screens/categories/add_category_screen.dart';
import 'package:tracker_flutter/presentation/screens/sales/sales_list_screen.dart';
import 'package:tracker_flutter/presentation/screens/sales/add_sale_screen.dart';


class AppRoutes {
  static const login           = '/login';
  static const dashboard       = '/dashboard';
  static const vehicles        = '/vehicles';
  static const addVehicle      = '/vehicles/add';
  static const editVehicle     = '/vehicles/edit/:id';
  static const fuel            = '/fuel';
  static const addFuel         = '/fuel/add';
  static const maintenance     = '/maintenance';
  static const addMaintenance  = '/maintenance/add';
  static const categories      = '/categories';
  static const addCategory     = '/categories/add';
  static const sales           = '/sales';
  static const addSale         = '/sales/add';
}

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: AppRoutes.login,
    redirect: (context, state) {
      final isLoggedIn = authState.value != null;
      final isLoginPage =
            state.matchedLocation == AppRoutes.login;
      if (!isLoggedIn && !isLoginPage) return AppRoutes.login;
      if (isLoggedIn && isLoginPage) return AppRoutes.dashboard;
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (_, __) => const LoginScreen()),
      GoRoute(
        path: AppRoutes.dashboard,
        builder: (_, __) => const DashboardScreen()),
      GoRoute(
        path: AppRoutes.vehicles,
        builder: (_, __) => const VehicleListScreen()),
      GoRoute(
        path: AppRoutes.addVehicle,
        builder: (_, __) => const AddVehicleScreen()),
      GoRoute(
        path: AppRoutes.editVehicle,
        builder: (_, state) => AddVehicleScreen(
          vehicleId: state.pathParameters['id'])),
      GoRoute(
        path: AppRoutes.fuel,
        builder: (_, __) => const FuelListScreen()),
      GoRoute(
        path: AppRoutes.addFuel,
        builder: (_, __) => const AddFuelScreen()),
      GoRoute(
        path: AppRoutes.maintenance,
        builder: (_, __) => const MaintenanceListScreen()),
      GoRoute(
        path: AppRoutes.addMaintenance,
        builder: (_, __) => const AddMaintenanceScreen()),
      GoRoute(
        path: AppRoutes.categories,
        builder: (_, __) => const CategoryListScreen()),
      GoRoute(
        path: AppRoutes.addCategory,
        builder: (_, __) => const AddCategoryScreen()),
      GoRoute(
        path: AppRoutes.sales,
        builder: (_, __) => const SalesListScreen()),
      GoRoute(
        path: AppRoutes.addSale,
        builder: (_, __) => const AddSaleScreen()),
    ],
  );
});