class Doctor {
  final int id;
  final String name;
  final String specialty;
  final String imageUrl;
  final double rating;

  Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.imageUrl,
    required this.rating,
  });

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Doctor Name',
      specialty: json['specialty'] ?? 'Consultant',
      imageUrl: json['image'] ?? 'https://via.placeholder.com/150',
      rating: (json['rating'] ?? 0.0).toDouble(),
    );
  }
}