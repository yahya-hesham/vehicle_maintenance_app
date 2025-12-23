import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/vehicle.dart';

class AddVehicleScreen extends StatefulWidget {
  const AddVehicleScreen({super.key});

  @override
  State<AddVehicleScreen> createState() => _AddVehicleScreenState();
}

class _AddVehicleScreenState extends State<AddVehicleScreen> {
  final _formKey = GlobalKey<FormState>();

  final ApiService api = ApiService();

  final _companyController = TextEditingController();
  final _modelController = TextEditingController();
  final _typeController = TextEditingController();
  final _colorController = TextEditingController();
  final _licenseController = TextEditingController();
  final _priceController = TextEditingController();
  final _speedController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _fuelController = TextEditingController();
  final _mileageController = TextEditingController();
  final _ownerController = TextEditingController();
  final _yearController = TextEditingController();

  Future<void> _createVehicle() async {
    if (_formKey.currentState!.validate()) {
      final vehicle = Vehicle(
        company: _companyController.text,
        model: _modelController.text,
        type: _typeController.text,
        color: _colorController.text,
        licensePlate: _licenseController.text,
        price: double.tryParse(_priceController.text) ?? 0,
        maxSpeed: double.tryParse(_speedController.text) ?? 0,
        description: _descriptionController.text,
        fuelType: _fuelController.text,
        mileage: double.tryParse(_mileageController.text) ?? 0,
        owner: _ownerController.text,
        year: int.tryParse(_yearController.text) ?? 0,
      );

      try {
        await api.createVehicle(vehicle);
        Navigator.pop(context, true);
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    }
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.blueGrey,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    IconData? icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: TextFormField(
          controller: controller,
          decoration: InputDecoration(
            labelText: label,
            icon: icon != null ? Icon(icon, color: Colors.blueAccent) : null,
            border: InputBorder.none,
          ),
          keyboardType: keyboardType,
          validator: (value) =>
              (value == null || value.isEmpty) ? "Enter $label" : null,
        ),
      ),
    );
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
        appBar: AppBar(title: const Text("Add Vehicle")),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle("General Info"),
                _buildTextField(
                  controller: _companyController,
                  label: "Company",
                  icon: Icons.business,
                ),
                _buildTextField(
                  controller: _modelController,
                  label: "Model",
                  icon: Icons.car_repair,
                ),
                _buildTextField(
                  controller: _typeController,
                  label: "Type",
                  icon: Icons.category,
                ),
                _buildTextField(
                  controller: _colorController,
                  label: "Color",
                  icon: Icons.color_lens,
                ),
                _buildTextField(
                  controller: _descriptionController,
                  label: "Description",
                  icon: Icons.description,
                ),

                _buildSectionTitle("Specifications"),
                _buildTextField(
                  controller: _licenseController,
                  label: "License Plate",
                  icon: Icons.confirmation_number,
                ),
                _buildTextField(
                  controller: _priceController,
                  label: "Price",
                  icon: Icons.attach_money,
                  keyboardType: TextInputType.number,
                ),
                _buildTextField(
                  controller: _speedController,
                  label: "Max Speed",
                  icon: Icons.speed,
                  keyboardType: TextInputType.number,
                ),
                _buildTextField(
                  controller: _fuelController,
                  label: "Fuel Type",
                  icon: Icons.local_gas_station,
                ),
                _buildTextField(
                  controller: _mileageController,
                  label: "Mileage",
                  icon: Icons.route,
                  keyboardType: TextInputType.number,
                ),

                _buildSectionTitle("Ownership"),
                _buildTextField(
                  controller: _ownerController,
                  label: "Owner",
                  icon: Icons.person,
                ),
                _buildTextField(
                  controller: _yearController,
                  label: "Year",
                  icon: Icons.calendar_today,
                  keyboardType: TextInputType.number,
                ),

                const SizedBox(height: 20),
                Center(
                  child: ElevatedButton.icon(
                    onPressed: _createVehicle,
                    icon: const Icon(Icons.add),
                    label: const Text("Add Vehicle"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
