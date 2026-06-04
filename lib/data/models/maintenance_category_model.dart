class MaintenanceCategoryModel {
  final String id;
  final String name;
  final String userId;

  const MaintenanceCategoryModel({
    required this.id,
    required this.name,
    required this.userId,
  });

  factory MaintenanceCategoryModel.fromJson(
      Map<String, dynamic> json, String documentId) {
    return MaintenanceCategoryModel(
      id: documentId,
      name: json['name'] ?? '',
      userId: json['userId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'userId': userId,
  };

  MaintenanceCategoryModel copyWith({
    String? id, String? name, String? userId,
  }) => MaintenanceCategoryModel(
    id: id ?? this.id,
    name: name ?? this.name,
    userId: userId ?? this.userId,
  );

  static MaintenanceCategoryModel empty() => const MaintenanceCategoryModel(
    id: '', name: '', userId: '');
}