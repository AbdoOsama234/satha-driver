class Driver {
  final String id;
  final String name;
  final String phone;
  final String nationalId;
  final String city;
  final String truckType;
  final String truckModel;
  final String truckYear;
  final String plateNumber;
  final bool isOnline;

  const Driver({
    required this.id,
    required this.name,
    required this.phone,
    required this.nationalId,
    required this.city,
    required this.truckType,
    required this.truckModel,
    required this.truckYear,
    required this.plateNumber,
    this.isOnline = false,
  });

  Driver copyWith({bool? isOnline}) {
    return Driver(
      id: id,
      name: name,
      phone: phone,
      nationalId: nationalId,
      city: city,
      truckType: truckType,
      truckModel: truckModel,
      truckYear: truckYear,
      plateNumber: plateNumber,
      isOnline: isOnline ?? this.isOnline,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'nationalId': nationalId,
      'city': city,
      'truckType': truckType,
      'truckModel': truckModel,
      'truckYear': truckYear,
      'plateNumber': plateNumber,
      'isOnline': isOnline,
    };
  }

  factory Driver.fromMap(Map<String, dynamic> map) {
    return Driver(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      nationalId: map['nationalId'] ?? '',
      city: map['city'] ?? '',
      truckType: map['truckType'] ?? '',
      truckModel: map['truckModel'] ?? '',
      truckYear: map['truckYear'] ?? '',
      plateNumber: map['plateNumber'] ?? '',
      isOnline: map['isOnline'] ?? false,
    );
  }
}
