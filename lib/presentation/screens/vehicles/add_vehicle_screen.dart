import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tracker_flutter/core/router/app_router.dart';
import 'package:tracker_flutter/providers/auth_provider.dart';
import 'package:tracker_flutter/providers/vehicle_provider.dart';
import 'package:tracker_flutter/domain/entities/vehicle_entity.dart';

class AddVehicleScreen extends ConsumerStatefulWidget {
  final String? vehicleId;
  const AddVehicleScreen({super.key, this.vehicleId});

  @override
  ConsumerState<AddVehicleScreen> createState() => _AddVehicleScreenState();
}

class _AddVehicleScreenState extends ConsumerState<AddVehicleScreen> {
  final _formKey = GlobalKey<FormState>();
  final _brandController = TextEditingController();
  final _modelController = TextEditingController();
  final _licensePlateController = TextEditingController();
  final _yearController = TextEditingController();
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    if (widget.vehicleId != null) {
      _loadVehicleData();
    }
  }

  Future<void> _loadVehicleData() async {
    final user = ref.read(userProvider);
    if (user == null) return;

    final vehicles = await ref.read(vehiclesProvider.future);
    final vehicle = vehicles.firstWhere((v) => v.id == widget.vehicleId,
        orElse: () => VehicleEntity.empty());

    if (vehicle.id.isNotEmpty) {
      _brandController.text = vehicle.brand;
      _modelController.text = vehicle.model;
      _licensePlateController.text = vehicle.licensePlate;
      _yearController.text = vehicle.year.toString();
    }
  }

  Future<void> _submit() async {
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState?.save();
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });

      final user = ref.read(userProvider);
      if (user == null) {
        setState(() {
          _errorMessage = 'User not logged in.';
          _isLoading = false;
        });
        return;
      }

      final vehicle = VehicleEntity(
        id: widget.vehicleId ?? '',
        brand: _brandController.text,
        model: _modelController.text,
        licensePlate: _licensePlateController.text,
        year: int.parse(_yearController.text),
        userId: user.uid,
      );

      try {
        if (widget.vehicleId == null) {
          await ref.read(vehicleRepositoryProvider).addVehicle(vehicle);
        } else {
          await ref.read(vehicleRepositoryProvider).updateVehicle(vehicle);
        }
        if (mounted) {
          context.pop();
        }
      } catch (e) {
        setState(() {
          _errorMessage = 'Failed to save vehicle: ${e.toString()}';
        });
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _brandController.dispose();
    _modelController.dispose();
    _licensePlateController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.vehicleId == null ? 'Ajouter un Véhicule' : 'Modifier le Véhicule'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _brandController,
                decoration: const InputDecoration(labelText: 'Marque'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer la marque';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _modelController,
                decoration: const InputDecoration(labelText: 'Modèle'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer le modèle';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _licensePlateController,
                decoration: const InputDecoration(labelText: "Plaque d'immatriculation"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Veuillez entrer la plaque d'immatriculation";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _yearController,
                decoration: const InputDecoration(labelText: 'Année'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Veuillez entrer l'année";
                  }
                  if (int.tryParse(value) == null) {
                    return 'Veuillez entrer une année valide';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24.0),
              if (_errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: Text(
                    _errorMessage!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              _isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _submit,
                      child: Text(widget.vehicleId == null ? 'Ajouter' : 'Modifier'),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
