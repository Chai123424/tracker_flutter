import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tracker_flutter/core/constants/app_constants.dart';
import 'package:tracker_flutter/data/models/maintenance_category_model.dart';
import 'package:tracker_flutter/domain/entities/maintenance_category_entity.dart';
import 'package:tracker_flutter/domain/repositories/i_maintenance_category_repository.dart';

class MaintenanceCategoryRepository implements IMaintenanceCategoryRepository {
  final FirebaseFirestore _db;

  MaintenanceCategoryRepository({FirebaseFirestore? firebaseFirestore})
      : _db = firebaseFirestore ?? FirebaseFirestore.instance;

  CollectionReference _col(String userId) => _db
      .collection(AppConstants.usersCollection)
      .doc(userId)
      .collection(AppConstants.maintenanceCategoriesCollection);

  @override
  Stream<List<MaintenanceCategoryEntity>> getCategories(String userId) =>
      _col(userId).snapshots().map((s) => s.docs
          .map((d) => MaintenanceCategoryModel.fromJson(
                d.data() as Map<String, dynamic>, d.id))
          .map((model) => MaintenanceCategoryEntity(
                id: model.id,
                name: model.name,
                userId: model.userId,
              ))
          .toList());

  @override
  Future<String> addCategoryAndGetId(MaintenanceCategoryEntity category) async {
    try {
      final categoryModel = MaintenanceCategoryModel(
        id: category.id,
        name: category.name,
        userId: category.userId,
      );
      final docRef = await _col(category.userId).add(categoryModel.toJson());
      return docRef.id;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> deleteCategory(String id, String userId) async {
    try {
      await _col(userId).doc(id).delete();
    } catch (e) {
      rethrow;
    }
  }
}
