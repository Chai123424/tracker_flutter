import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tracker_flutter/data/repositories/sale_repository.dart';
import 'package:tracker_flutter/domain/entities/sale_entity.dart';
import 'package:tracker_flutter/providers/auth_provider.dart';

final saleRepositoryProvider =
    Provider<SaleRepository>((ref) => SaleRepository());

final salesProvider = StreamProvider<List<SaleEntity>>((ref) {
  final user = ref.watch(userProvider);
  if (user == null) return Stream.value([]);
  return ref.watch(saleRepositoryProvider).getSales(user.uid);
});
