class Worker {
  final int id;
  final String name;
  final String? avatar;
  final String? bio;
  final String hourlyRate;
  final String rating;
  final int trustScore;
  final int jobsCompleted;
  final bool isVerified;
  final String? categoryName;
  
  Worker({
    required this.id,
    required this.name,
    this.avatar,
    this.bio,
    required this.hourlyRate,
    required this.rating,
    required this.trustScore,
    required this.jobsCompleted,
    required this.isVerified,
    this.categoryName,
  });
  
  factory Worker.fromJson(Map<String, dynamic> json) {
    return Worker(
      id: json['id'],
      name: json['name'],
      avatar: json['avatar'],
      bio: json['bio'],
      hourlyRate: json['hourly_rate']?.toString() ?? '0',
      rating: json['rating']?.toString() ?? '0',
      trustScore: json['trust_score'] ?? 0,
      jobsCompleted: json['jobs_completed'] ?? 0,
      isVerified: json['is_verified'] ?? false,
      categoryName: json['category_name'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'avatar': avatar,
      'bio': bio,
      'hourly_rate': hourlyRate,
      'rating': rating,
      'trust_score': trustScore,
      'jobs_completed': jobsCompleted,
      'is_verified': isVerified,
      'category_name': categoryName,
    };
  }
}
