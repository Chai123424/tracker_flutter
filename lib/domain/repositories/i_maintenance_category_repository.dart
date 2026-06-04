import 'package:tracker_flutter/domain/entities/maintenance_category_entity.dart';

abstract class IMaintenanceCategoryRepository {
  Stream<List<MaintenanceCategoryEntity>> getCategories(String userId);
  Future<String> addCategoryAndGetId(MaintenanceCategoryEntity category);
  Future<void> deleteCategory(String id, String userId);
}