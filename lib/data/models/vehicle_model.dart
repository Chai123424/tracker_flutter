class VehicleModel {
  final String id;
  final String brand;
  final String model;
  final String licensePlate;
  final int year;
  final String userId;

  const VehicleModel({
    required this.id,
    required this.brand,
    required this.model,
    required this.licensePlate,
    required this.year,
    required this.userId,
  });

  factory VehicleModel.fromJson(
      Map<String, dynamic> json, String documentId) {
    return VehicleModel(
      id: documentId,
      brand: json['brand'] ?? '',
      model: json['model'] ?? '',
      licensePlate: json['licensePlate'] ?? '',
      year: json['year'] ?? 0,
      userId: json['userId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'brand': brand,
    'model': model,
    'licensePlate': licensePlate,
    'year': year,
    'userId': userId,
  };

  VehicleModel copyWith({
    String? id, String? brand, String? model,
    String? licensePlate, int? year, String? userId,
  }) => VehicleModel(
    id: id ?? this.id,
    brand: brand ?? this.brand,
    model: model ?? this.model,
    licensePlate: licensePlate ?? this.licensePlate,
    year: year ?? this.year,
    userId: userId ?? this.userId,
  );

  static VehicleModel empty() => const VehicleModel(
    id: '', brand: '', model: '',
    licensePlate: '', year: 0, userId: '');
}