import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:tracker_flutter/core/router/app_router.dart';
import 'package:tracker_flutter/providers/auth_provider.dart';
import 'package:tracker_flutter/providers/maintenance_record_provider.dart';
import 'package:tracker_flutter/domain/entities/maintenance_record_entity.dart';

class MaintenanceListScreen extends ConsumerWidget {
  const MaintenanceListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final maintenanceRecordsAsync = ref.watch(maintenanceRecordsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Maintenances'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await ref.read(authRepositoryProvider).signOut();
              if (context.mounted) context.go(AppRoutes.login);
            },
          ),
        ],
      ),
      body: maintenanceRecordsAsync.when(
        data: (records) {
          if (records.isEmpty) {
            return const Center(child: Text('Aucune maintenance enregistrée.'));
          }
          return ListView.builder(
            itemCount: records.length,
            itemBuilder: (context, index) {
              final record = records[index];
              return Dismissible(
                key: Key(record.id),
                direction: DismissDirection.endToStart,
                onDismissed: (direction) async {
                  final user = ref.read(userProvider);
                  if (user != null) {
                    await ref.read(maintenanceRecordRepositoryProvider).deleteMaintenanceRecord(record.id, user.uid);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Maintenance de ${record.vehicleName} supprimée')),
                    );
                  }
                },
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                child: Card(
                  margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  child: ListTile(
                    title: Text(record.description),
                    subtitle: Text('${record.categoryName} - ${record.vehicleName} - ${DateFormat('dd/MM/yyyy').format(record.date)}'),
                    trailing: Text('${record.cost.toStringAsFixed(2)} DH'),
                    onTap: () {
                      // TODO: Implement edit functionality for maintenance record
                    },
                  ),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Erreur: $e')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AppRoutes.addMaintenance),
        child: const Icon(Icons.add),
      ),
    );
  }
}
