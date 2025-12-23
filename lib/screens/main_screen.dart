import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // added for Clipboard
import '../services/api_service.dart';
import '../models/vehicle.dart';
import 'add_vehicle_screen.dart';
import 'update_vehicle_screen.dart';
import 'vehicle_detail_screen.dart'; //

class VehicleScreen extends StatefulWidget {
  const VehicleScreen({super.key});

  @override
  State<VehicleScreen> createState() => _VehicleScreenState();
}

class _VehicleScreenState extends State<VehicleScreen> {
  final ApiService api = ApiService();
  late Future<List<Vehicle>> vehicles;

  @override
  void initState() {
    super.initState();
    vehicles = api.getVehicles(); // fetch data on load
  }

  @override
  Widget build(BuildContext context) {
    // wrap this screen in a dark theme so it's styled for dark mode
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
        appBar: AppBar(title: const Text("Vehicles")),
        body: FutureBuilder<List<Vehicle>>(
          future: vehicles,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text("No vehicles found"));
            } else {
              final data = snapshot.data!;
              return ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final v = data[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: InkWell(
                      onTap: () {
                        // open detail screen on tap
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                VehicleDetailScreen(vehicle: v),
                          ),
                        );
                      },

                      onLongPress: () async {
                        // show a styled bottom sheet with multiple actions
                        await showModalBottomSheet(
                          context: context,
                          backgroundColor: Theme.of(context).cardColor,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(16),
                            ),
                          ),
                          builder: (ctx) {
                            return SafeArea(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  ListTile(
                                    leading: const Icon(
                                      Icons.edit,
                                      color: Colors.white,
                                    ),
                                    title: const Text(
                                      "Update Vehicle",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    onTap: () async {
                                      Navigator.pop(ctx);
                                      final result = await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              UpdateVehicleScreen(vehicle: v),
                                        ),
                                      );
                                      if (result == true) {
                                        setState(() {
                                          vehicles = api.getVehicles();
                                        });
                                      }
                                    },
                                  ),
                                  ListTile(
                                    leading: Icon(
                                      Icons.info_outline,
                                      color: Colors.white70,
                                    ),
                                    title: const Text(
                                      "View Details",
                                      style: TextStyle(color: Colors.white70),
                                    ),
                                    onTap: () {
                                      Navigator.pop(ctx);
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              VehicleDetailScreen(vehicle: v),
                                        ),
                                      );
                                    },
                                  ),
                                  ListTile(
                                    leading: Icon(
                                      Icons.copy,
                                      color: Colors.white70,
                                    ),
                                    title: const Text(
                                      "Copy Plate",
                                      style: TextStyle(color: Colors.white70),
                                    ),
                                    onTap: () {
                                      Navigator.pop(ctx);
                                      Clipboard.setData(
                                        ClipboardData(text: v.licensePlate),
                                      );
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            "Plate copied to clipboard",
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                  const SizedBox(height: 8),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  v.company,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  v.description,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.blueGrey[200],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "${v.model} • ${v.type}",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.white70,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "Plate: ${v.licensePlate}",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[400],
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Price: \$${v.price}",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.greenAccent[400],
                                  ),
                                ),
                                Text(
                                  "Max Speed: ${v.maxSpeed} km/h",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.blueGrey[200],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            }
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AddVehicleScreen()),
            );

            if (result == true) {
              setState(() {
                vehicles = api.getVehicles(); // refresh list
              });
            }
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
