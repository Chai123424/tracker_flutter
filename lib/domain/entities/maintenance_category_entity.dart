import 'package:flutter/foundation.dart';

@immutable
class MaintenanceCategoryEntity {
  final String id;
  final String name;
  final String userId;

  const MaintenanceCategoryEntity({
    required this.id,
    required this.name,
    required this.userId,
  });

  MaintenanceCategoryEntity copyWith({
    String? id, String? name, String? userId,
  }) {
    return MaintenanceCategoryEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      userId: userId ?? this.userId,
    );
  }

  static MaintenanceCategoryEntity empty() => const MaintenanceCategoryEntity(
    id: '', name: '', userId: '');

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is MaintenanceCategoryEntity &&
      other.id == id &&
      other.name == name &&
      other.userId == userId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      name.hashCode ^
      userId.hashCode;
  }
}