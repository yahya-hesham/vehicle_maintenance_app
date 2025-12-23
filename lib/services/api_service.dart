import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/vehicle.dart';

class ApiService {
  final String baseUrl = "http://10.0.2.2:5132/api"; // for Android Emulator

  Future<List<Vehicle>> getVehicles() async {
    final response = await http.get(Uri.parse('$baseUrl/vehicles'));

    if (response.statusCode == 200) {
      final List<dynamic> body = jsonDecode(response.body);
      return body.map((json) => Vehicle.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load vehicles");
    }
  }

  Future<void> createVehicle(Vehicle vehicle) async {
    print(jsonEncode(vehicle.toJson()));

    final response = await http.post(
      Uri.parse('$baseUrl/vehicles'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(vehicle.toJson()),
    );

    if (response.statusCode != 201) {
      throw Exception("Failed to create vehicle");
    }
  }

  Future<void> updateVehicle(int id, Vehicle vehicle) async {
    final response = await http.put(
      Uri.parse('$baseUrl/vehicles/$id'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(vehicle.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to update vehicle");
    }
  }

  // maintenace
  Future<List<Vehicle>> GetMaintenance() async {
    final response = await http.get(Uri.parse('$baseUrl/maintenance'));

    if (response.statusCode == 200) {
      final List<dynamic> body = jsonDecode(response.body);
      return body.map((json) => Vehicle.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load maintenance");
    }
  }
}
