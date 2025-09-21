class Complaint {
  final String id;
  final String userId;
  final String title;
  final String description;
  final String category;
  final String location;
  final List<String> images;
  final DateTime date;
  final String status;

  Complaint({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.category,
    required this.location,
    required this.images,
    required this.date,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'description': description,
      'category': category,
      'location': location,
      'images': images,
      'date': date.toIso8601String(),
      'status': status,
    };
  }

  factory Complaint.fromMap(Map<String, dynamic> map) {
    return Complaint(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      category: map['category'] ?? '',
      location: map['location'] ?? '',
      images: List<String>.from(map['images'] ?? []),
      date: DateTime.parse(map['date']),
      status: map['status'] ?? 'Pending',
    );
  }
}