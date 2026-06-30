class Address {
  final int id;
  final String label;
  final String addressLine;
  final String city;
  final String? zipCode;
  final bool isDefault;
  final double? latitude;
  final double? longitude;
  
  Address({
    required this.id,
    required this.label,
    required this.addressLine,
    required this.city,
    this.zipCode,
    required this.isDefault,
    this.latitude,
    this.longitude,
  });
  
  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'],
      label: json['label'],
      addressLine: json['address_line'],
      city: json['city'],
      zipCode: json['zip_code'],
      isDefault: json['is_default'] ?? false,
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'label': label,
      'address_line': addressLine,
      'city': city,
      'zip_code': zipCode,
      'is_default': isDefault,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}
