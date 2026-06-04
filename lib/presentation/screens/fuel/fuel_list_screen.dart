import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:tracker_flutter/core/router/app_router.dart';
import 'package:tracker_flutter/providers/fuel_record_provider.dart';
import 'package:tracker_flutter/domain/entities/fuel_record_entity.dart';
import 'package:tracker_flutter/providers/auth_provider.dart';

class FuelListScreen extends ConsumerWidget {
  const FuelListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fuelRecordsAsync = ref.watch(fuelRecordsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Pleins'),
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
      body: fuelRecordsAsync.when(
        data: (records) {
          if (records.isEmpty) {
            return const Center(child: Text('Aucun plein enregistré.'));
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
                    await ref.read(fuelRecordRepositoryProvider).deleteFuelRecord(record.id, user.uid);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Plein de ${record.vehicleName} supprimé')),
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
                    title: Text('${record.liters.toStringAsFixed(2)} L à ${record.cost.toStringAsFixed(2)} DH'),
                    subtitle: Text('${record.vehicleName} - ${DateFormat('dd/MM/yyyy').format(record.date)}'),
                    trailing: Text('${record.mileage} km'),
                    onTap: () {
                      // TODO: Implement edit functionality for fuel record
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
        onPressed: () => context.push(AppRoutes.addFuel),
        child: const Icon(Icons.add),
      ),
    );
  }
}
