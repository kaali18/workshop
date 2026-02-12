class Event {
  final int id;
  final String title;
  final DateTime date;
  final String location;
  final String description;
  final String imageUrl;
  // New Fields for "Pro" App
  final String price;
  final String organizer;
  final String category;
  final bool isFeatured;

  Event({
    required this.id,
    required this.title,
    required this.date,
    required this.location,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.organizer,
    required this.category,
    required this.isFeatured,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'] as int,
      title: json['title'] as String,
      date: DateTime.parse(json['date'] as String),
      location: json['location'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String? ?? 'https://via.placeholder.com/150',
      // Parsing new fields with defaults for safety
      price: json['price'] as String? ?? 'Free',
      organizer: json['organizer'] as String? ?? 'Community',
      category: json['category'] as String? ?? 'General',
      isFeatured: json['isFeatured'] as bool? ?? false,
    );
  }
}
