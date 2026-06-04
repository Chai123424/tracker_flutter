import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tracker_flutter/core/router/app_router.dart';
import 'package:tracker_flutter/providers/auth_provider.dart';
import 'package:tracker_flutter/providers/dashboard_provider.dart';
import 'package:tracker_flutter/providers/vehicle_provider.dart';
import 'package:tracker_flutter/presentation/widgets/vehicle_card.dart';
import 'package:tracker_flutter/presentation/widgets/monthly_bar_chart.dart';
import 'package:tracker_flutter/presentation/widgets/expense_pie_chart.dart';
import 'package:tracker_flutter/presentation/widgets/maintenance_tile.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  bool _isSeeding = false;

  Future<void> _seedDemoData(String userId) async {
    setState(() {
      _isSeeding = true;
    });

    try {
      final db = FirebaseFirestore.instance;

      // 1. Add Vehicles
      final vehicle1Ref = db.collection('users').doc(userId).collection('vehicles').doc();
      final vehicle1Id = vehicle1Ref.id;
      await vehicle1Ref.set({
        'brand': 'Peugeot',
        'model': '208 GT',
        'licensePlate': 'AB-123-CD',
        'year': 2022,
        'userId': userId,
      });

      final vehicle2Ref = db.collection('users').doc(userId).collection('vehicles').doc();
      final vehicle2Id = vehicle2Ref.id;
      await vehicle2Ref.set({
        'brand': 'Renault',
        'model': 'Clio V',
        'licensePlate': 'EF-456-GH',
        'year': 2021,
        'userId': userId,
      });

      // 2. Add Fuel Records
      final now = DateTime.now();
      final fuelRecords = [
        {
          'vehicleId': vehicle1Id,
          'vehicleName': 'Peugeot 208 GT',
          'liters': 45.0,
          'cost': 85.5,
          'mileage': 15200,
          'date': Timestamp.fromDate(now.subtract(const Duration(days: 45))),
          'userId': userId,
        },
        {
          'vehicleId': vehicle1Id,
          'vehicleName': 'Peugeot 208 GT',
          'liters': 42.0,
          'cost': 81.0,
          'mileage': 15950,
          'date': Timestamp.fromDate(now.subtract(const Duration(days: 20))),
          'userId': userId,
        },
        {
          'vehicleId': vehicle2Id,
          'vehicleName': 'Renault Clio V',
          'liters': 38.0,
          'cost': 72.2,
          'mileage': 28400,
          'date': Timestamp.fromDate(now.subtract(const Duration(days: 10))),
          'userId': userId,
        },
      ];

      for (var fuel in fuelRecords) {
        await db.collection('users').doc(userId).collection('fuel_records').add(fuel);
      }

      // 3. Add Maintenance Records
      final maintenanceRecords = [
        {
          'vehicleId': vehicle1Id,
          'vehicleName': 'Peugeot 208 GT',
          'categoryId': 'vidange_id',
          'categoryName': 'Vidange',
          'description': 'Vidange moteur + filtre à huile',
          'cost': 120.0,
          'mileage': 15000,
          'date': Timestamp.fromDate(now.subtract(const Duration(days: 60))),
          'userId': userId,
        },
        {
          'vehicleId': vehicle2Id,
          'vehicleName': 'Renault Clio V',
          'categoryId': 'pneus_id',
          'categoryName': 'Pneus',
          'description': 'Changement pneus avant',
          'cost': 180.0,
          'mileage': 28000,
          'date': Timestamp.fromDate(now.subtract(const Duration(days: 30))),
          'userId': userId,
        },
      ];

      for (var maintenance in maintenanceRecords) {
        await db.collection('users').doc(userId).collection('maintenance_records').add(maintenance);
      }

      // 4. Add Sales (Stock exits)
      final saleRecords = [
        {
          'itemName': 'Huile Moteur 5W30',
          'quantity': 2,
          'price': 15.0,
          'date': Timestamp.fromDate(now.subtract(const Duration(days: 15))),
          'vehicleId': vehicle1Id,
          'vehicleName': 'Peugeot 208 GT',
          'userId': userId,
        },
        {
          'itemName': 'Filtre à air',
          'quantity': 1,
          'price': 25.0,
          'date': Timestamp.fromDate(now.subtract(const Duration(days: 8))),
          'vehicleId': vehicle2Id,
          'vehicleName': 'Renault Clio V',
          'userId': userId,
        },
      ];

      for (var sale in saleRecords) {
        await db.collection('users').doc(userId).collection('sales').add(sale);
      }


      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Données de test générées avec succès !'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur lors de la génération : $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSeeding = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userProvider);
    final vehiclesAsync = ref.watch(vehiclesProvider);
    final monthlyExpensesAsync = ref.watch(monthlyExpensesProvider);
    final expenseBreakdownAsync = ref.watch(expenseBreakdownProvider);
    final filteredMaintenanceAsync = ref.watch(filteredMaintenanceProvider);

    final todayStr = DateFormat('EEEE d MMMM yyyy', 'fr_FR').format(DateTime.now());
    final displayEmail = user?.email ?? 'Utilisateur';

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'FleetTrack',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            onPressed: () async {
              await ref.read(authRepositoryProvider).signOut();
              if (context.mounted) context.go(AppRoutes.login);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Header
            Card(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [Colors.indigo.shade800, Colors.indigo.shade500],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bonjour,',
                      style: TextStyle(color: Colors.indigo.shade100, fontSize: 16),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      displayEmail,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      todayStr,
                      style: TextStyle(color: Colors.indigo.shade100, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20.0),

            // Demo Data Banner (only if database is empty or user wants to test)
            vehiclesAsync.when(
              data: (vehicles) {
                if (vehicles.isEmpty) {
                  return Card(
                    color: Colors.amber.shade50,
                    margin: const EdgeInsets.only(bottom: 20.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: Colors.amber.shade200),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        children: [
                          Icon(Icons.auto_awesome, color: Colors.amber.shade800),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  'Base de données vide',
                                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
                                ),
                                Text(
                                  'Générez des voitures et des dépenses de test pour explorer le dashboard.',
                                  style: TextStyle(fontSize: 12, color: Colors.black54),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          _isSeeding
                              ? const SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              : TextButton(
                                  onPressed: () => _seedDemoData(user?.uid ?? ''),
                                  child: const Text('Générer'),
                                ),
                        ],
                      ),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
            ),

            // Quick Actions Title
            const Padding(
              padding: EdgeInsets.only(left: 4.0, bottom: 12.0),
              child: Text(
                'Actions Rapides',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
              ),
            ),

            // Quick Actions Grid
            Column(
              children: [
                Row(
                  children: [
                    _buildActionCard(
                      context,
                      title: 'Véhicules',
                      icon: Icons.directions_car_rounded,
                      color: Colors.blue,
                      route: AppRoutes.vehicles,
                    ),
                    _buildActionCard(
                      context,
                      title: 'Carburant',
                      icon: Icons.local_gas_station_rounded,
                      color: Colors.orange,
                      route: AppRoutes.fuel,
                    ),
                    _buildActionCard(
                      context,
                      title: 'Maintenances',
                      icon: Icons.handyman_rounded,
                      color: Colors.green,
                      route: AppRoutes.maintenance,
                    ),
                  ],
                ),
                const SizedBox(height: 8.0),
                Row(
                  children: [
                    _buildActionCard(
                      context,
                      title: 'Catégories',
                      icon: Icons.category_rounded,
                      color: Colors.purple,
                      route: AppRoutes.categories,
                    ),
                    _buildActionCard(
                      context,
                      title: 'Ventes',
                      icon: Icons.sell_rounded,
                      color: Colors.red,
                      route: AppRoutes.sales,
                    ),
                    const Expanded(child: SizedBox()),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24.0),

            // Section: Mes Véhicules
            _buildSectionHeader('Mes Véhicules', Icons.directions_car_filled_outlined, () {
              context.push(AppRoutes.vehicles);
            }),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: vehiclesAsync.when(
                  data: (vehicles) {
                    if (vehicles.isEmpty) {
                      return _buildEmptyState('Aucun véhicule enregistré', Icons.directions_car, action: () {
                        context.push(AppRoutes.addVehicle);
                      }, actionLabel: 'Ajouter');
                    }
                    return SizedBox(
                      height: 110,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: vehicles.length,
                        itemBuilder: (context, index) {
                          return VehicleCard(vehicle: vehicles[index]);
                        },
                      ),
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (e, st) => Center(child: Text('Erreur: $e')),
                ),
              ),
            ),
            const SizedBox(height: 24.0),

            // Section: Dépenses Mensuelles
            _buildSectionHeader('Dépenses Mensuelles', Icons.bar_chart_rounded, null),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: monthlyExpensesAsync.when(
                  data: (expenses) {
                    if (expenses.isEmpty) {
                      return _buildEmptyState('Aucune dépense enregistrée ce mois-ci', Icons.pie_chart_outline);
                    }
                    return SizedBox(
                      height: 200,
                      child: const MonthlyBarChart(),
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (e, st) => Center(child: Text('Erreur: $e')),
                ),
              ),
            ),
            const SizedBox(height: 24.0),

            // Section: Répartition des Dépenses
            _buildSectionHeader('Répartition des Dépenses', Icons.donut_large_rounded, null),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: expenseBreakdownAsync.when(
                  data: (breakdown) {
                    if (breakdown.isEmpty) {
                      return _buildEmptyState('Aucune donnée de répartition', Icons.donut_large);
                    }
                    return SizedBox(
                      height: 260,
                      child: const ExpensePieChart(),
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (e, st) => Center(child: Text('Erreur: $e')),
                ),
              ),
            ),
            const SizedBox(height: 24.0),

            // Section: Historique de Maintenance
            _buildSectionHeader('Historique de Maintenance', Icons.history_rounded, () {
              context.push(AppRoutes.maintenance);
            }),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: filteredMaintenanceAsync.when(
                  data: (maintenanceRecords) {
                    if (maintenanceRecords.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: _buildEmptyState('Aucun historique de maintenance', Icons.history),
                      );
                    }
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: maintenanceRecords.length > 5 ? 5 : maintenanceRecords.length,
                      itemBuilder: (context, index) {
                        final record = maintenanceRecords[index];
                        return MaintenanceTile(
                          record: record,
                          onTap: () {
                            // Navigate to edit or detail if needed
                          },
                        );
                      },
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (e, st) => Center(child: Text('Erreur: $e')),
                ),
              ),
            ),
            const SizedBox(height: 24.0),

            // Section: Alertes Maintenance
            _buildSectionHeader('Alertes Maintenance', Icons.warning_amber_rounded, null),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: const [
                    Icon(Icons.check_circle_rounded, color: Colors.green, size: 28),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Aucune alerte de maintenance pour le moment.',
                        style: TextStyle(fontWeight: FontWeight.w500, color: Colors.black87),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24.0),
          ],
        ),
      ),
    );
  }

  Widget _buildActionCard(BuildContext context,
      {required String title, required IconData icon, required Color color, required String route}) {
    return Expanded(
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 4.0),
        child: InkWell(
          onTap: () => context.push(route),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.black87),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon, VoidCallback? onViewAll) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.indigo.shade700, size: 20),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
            ),
          ],
        ),
        if (onViewAll != null)
          TextButton(
            onPressed: onViewAll,
            child: const Text('Tout voir'),
          ),
      ],
    );
  }

  Widget _buildEmptyState(String message, IconData icon, {VoidCallback? action, String? actionLabel}) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 36, color: Colors.grey.shade400),
            const SizedBox(height: 8),
            Text(
              message,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
              textAlign: TextAlign.center,
            ),
            if (action != null && actionLabel != null) ...[
              const SizedBox(height: 8),
              TextButton(
                onPressed: action,
                child: Text(actionLabel),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
