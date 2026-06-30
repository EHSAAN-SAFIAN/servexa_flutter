class Booking {
  final int id;
  final int worker;
  final int address;
  final String scheduledAt;
  final double totalPrice;
  final String status;
  final String? notes;
  final String createdAt;
  
  Booking({
    required this.id,
    required this.worker,
    required this.address,
    required this.scheduledAt,
    required this.totalPrice,
    required this.status,
    this.notes,
    required this.createdAt,
  });
  
  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'],
      worker: json['worker'],
      address: json['address'],
      scheduledAt: json['scheduled_at'],
      totalPrice: (json['total_price'] as num).toDouble(),
      status: json['status'],
      notes: json['notes'],
      createdAt: json['created_at'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'worker': worker,
      'address': address,
      'scheduled_at': scheduledAt,
      'total_price': totalPrice,
      'status': status,
      'notes': notes,
      'created_at': createdAt,
    };
  }
}
