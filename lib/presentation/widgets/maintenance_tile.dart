import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:tracker_flutter/domain/entities/maintenance_record_entity.dart';
import 'package:tracker_flutter/providers/auth_provider.dart';
import 'package:tracker_flutter/providers/maintenance_record_provider.dart';

class MaintenanceTile extends ConsumerWidget {
  final MaintenanceRecordEntity record;
  final VoidCallback? onTap;

  const MaintenanceTile({
    super.key,
    required this.record,
    this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
          onTap: onTap,
        ),
      ),
    );
  }
}
