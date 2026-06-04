class AppConstants {
  static const String appName = 'FleetTrack';

  // Firestore Collections
  static const String usersCollection = 'users';
  static const String vehiclesCollection = 'vehicles';
  static const String fuelRecordsCollection = 'fuel_records';
  static const String maintenanceRecordsCollection = 'maintenance_records';
  static const String maintenanceCategoriesCollection = 'maintenance_categories';
  static const String salesCollection = 'sales';

  // Maintenance Categories (default values)
  static const List<String> defaultMaintenanceCategories = [
    'Vidange',
    'Pneus',
    'Freins',
    'Révision',
    'Autre',
  ];
}