import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/vehicle.dart';

class UpdateVehicleScreen extends StatefulWidget {
  final Vehicle vehicle;

  const UpdateVehicleScreen({super.key, required this.vehicle});

  @override
  State<UpdateVehicleScreen> createState() => _UpdateVehicleScreenState();
}

class _UpdateVehicleScreenState extends State<UpdateVehicleScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _companyController;
  late TextEditingController _modelController;
  late TextEditingController _typeController;
  late TextEditingController _colorController;
  late TextEditingController _licenseController;
  late TextEditingController _priceController;
  late TextEditingController _speedController;
  late TextEditingController _descriptionController;

  late TextEditingController _mileageController;
  late TextEditingController _fuelController;
  late TextEditingController _ownerController;
  late TextEditingController _yearController;

  final ApiService api = ApiService();

  @override
  void initState() {
    super.initState();
    // prefill values from vehicle
    _companyController = TextEditingController(text: widget.vehicle.company);
    _modelController = TextEditingController(text: widget.vehicle.model);
    _typeController = TextEditingController(text: widget.vehicle.type);
    _colorController = TextEditingController(text: widget.vehicle.color);
    _licenseController = TextEditingController(
      text: widget.vehicle.licensePlate,
    );
    _priceController = TextEditingController(
      text: widget.vehicle.price.toString(),
    );
    _speedController = TextEditingController(
      text: widget.vehicle.maxSpeed.toString(),
    );
    _descriptionController = TextEditingController(
      text: widget.vehicle.description,
    );

    _mileageController = TextEditingController(
      text: widget.vehicle.mileage.toString(),
    );
    _fuelController = TextEditingController(text: widget.vehicle.fuelType);
    _ownerController = TextEditingController(text: widget.vehicle.owner);
    _yearController = TextEditingController(
      text: widget.vehicle.year.toString(),
    );
  }

  Future<void> _updateVehicle() async {
    if (_formKey.currentState!.validate()) {
      final updatedVehicle = Vehicle(
        id: widget.vehicle.id,
        company: _companyController.text,
        model: _modelController.text,
        type: _typeController.text,
        color: _colorController.text,
        licensePlate: _licenseController.text,
        price: double.tryParse(_priceController.text) ?? 0,
        maxSpeed: double.tryParse(_speedController.text) ?? 0,
        description: _descriptionController.text,

        mileage: double.tryParse(_mileageController.text) ?? 0,
        fuelType: _fuelController.text,
        owner: _ownerController.text,
        year: int.tryParse(_yearController.text) ?? 0,
      );

      try {
        await api.updateVehicle(widget.vehicle.id!, updatedVehicle);
        Navigator.pop(context, true); // return success
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0B0B0B),
        cardColor: const Color(0xFF171717),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF1DB954),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF121212),
          foregroundColor: Colors.white,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(title: const Text("Update Vehicle")),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                TextFormField(
                  controller: _ownerController,
                  decoration: const InputDecoration(labelText: "owner"),
                ),
                TextFormField(
                  controller: _companyController,
                  decoration: const InputDecoration(labelText: "Company"),
                ),
                TextFormField(
                  controller: _modelController,
                  decoration: const InputDecoration(labelText: "Model"),
                ),
                TextFormField(
                  controller: _typeController,
                  decoration: const InputDecoration(labelText: "Type"),
                ),
                TextFormField(
                  controller: _yearController,
                  decoration: const InputDecoration(labelText: "year"),
                  keyboardType: TextInputType.number,
                ),
                TextFormField(
                  controller: _fuelController,
                  decoration: const InputDecoration(labelText: "Fuel Type"),
                ),
                TextFormField(
                  controller: _colorController,
                  decoration: const InputDecoration(labelText: "Color"),
                ),
                TextFormField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(labelText: "Description"),
                ),
                TextFormField(
                  controller: _licenseController,
                  decoration: const InputDecoration(labelText: "License Plate"),
                ),
                TextFormField(
                  controller: _priceController,
                  decoration: const InputDecoration(labelText: "Price"),
                  keyboardType: TextInputType.number,
                ),
                TextFormField(
                  controller: _speedController,
                  decoration: const InputDecoration(labelText: "Max Speed"),
                  keyboardType: TextInputType.number,
                ),
                TextFormField(
                  controller: _mileageController,
                  decoration: const InputDecoration(labelText: "milaege"),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _updateVehicle,
                  child: const Text("Update"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
