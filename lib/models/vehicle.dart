class Vehicle {
  final int? id; // optional (useful for updates)
  final String company;
  final String type;
  final String model;
  final String color;
  final double maxSpeed;
  final double price;
  final String licensePlate;
  final String description;

  final String fuelType;
  final String owner;
  final int year;
  final double mileage;
  //final String? imageBase64; // optional

  Vehicle({
    this.id,
    required this.company,
    required this.type,
    required this.model,
    required this.color,
    required this.maxSpeed,
    required this.price,
    required this.licensePlate,
    required this.description,

    required this.fuelType,
    required this.mileage,
    required this.owner,
    required this.year,
    //this.imageBase64,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      id: json['id'],
      company: json['company'] ?? '',
      type: json['type'] ?? '',
      model: json['model'] ?? '',
      color: json['color'] ?? '',
      maxSpeed: double.tryParse(json['maxSpeed'].toString()) ?? 0,
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      licensePlate: json['licensePlate'] ?? '',
      description: json['description'] ?? '',

      fuelType: json['fuelType'] ?? '',
      mileage: double.tryParse(json['mileage'].toString()) ?? 0,
      owner: json['owner'] ?? '',
      year: int.tryParse(json['year'].toString()) ?? 0,

      //imageBase64: json['imageBase64'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'company': company,
      'type': type,
      'model': model,
      'color': color,
      'maxSpeed': maxSpeed, // fixed
      'price': price,
      'licensePlate': licensePlate, // fixed
      'description': description,

      'fuelType': fuelType,
      'mileage': mileage,
      'owner': owner,
      'year': year,

      //if (imageBase64 != null && imageBase64!.isNotEmpty)
      // 'imageBase64': imageBase64, // include only if present
    };
  }
}
