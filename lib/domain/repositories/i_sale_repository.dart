import 'package:tracker_flutter/domain/entities/sale_entity.dart';

abstract class ISaleRepository {
  Stream<List<SaleEntity>> getSales(String userId);
  Future<void> addSale(SaleEntity sale);
  Future<void> deleteSale(String id, String userId);
}
