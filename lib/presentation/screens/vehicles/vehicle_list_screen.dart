import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tracker_flutter/core/router/app_router.dart';
import 'package:tracker_flutter/providers/auth_provider.dart';
import 'package:tracker_flutter/providers/vehicle_provider.dart';
import 'package:tracker_flutter/domain/entities/vehicle_entity.dart';

class VehicleListScreen extends ConsumerWidget {
  const VehicleListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vehicles = ref.watch(vehiclesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Véhicules'),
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
      body: vehicles.when(
        data: (list) => list.isEmpty
            ? const Center(child: Text('Aucun véhicule.'))
            : ListView.builder(
                itemCount: list.length,
                itemBuilder: (_, i) => ListTile(
                  leading: const Icon(Icons.directions_car),
                  title: Text(
                      '${list[i].brand} ${list[i].model}'),
                  subtitle: Text(list[i].licensePlate),
                  trailing: Text('${list[i].year}'),
                  onTap: () => context.push(
                      '/vehicles/edit/${list[i].id}'),
                ),
              ),
        loading: () =>
            const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Erreur: $e')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AppRoutes.addVehicle),
        child: const Icon(Icons.add),
      ),
    );
  }
}
