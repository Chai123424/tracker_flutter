import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tracker_flutter/data/repositories/maintenance_category_repository.dart';
import 'package:tracker_flutter/domain/entities/maintenance_category_entity.dart';
import 'package:tracker_flutter/providers/auth_provider.dart';

final maintenanceCategoryRepositoryProvider =
    Provider<MaintenanceCategoryRepository>((ref) => MaintenanceCategoryRepository());

final maintenanceCategoriesProvider =
    StreamProvider<List<MaintenanceCategoryEntity>>((ref) {
  final user = ref.watch(userProvider);
  if (user == null) return Stream.value([]);
  return ref.watch(maintenanceCategoryRepositoryProvider)
            .getCategories(user.uid);
});
