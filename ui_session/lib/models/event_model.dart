// ============================================================
// 📦 Event Model + Mock Data
// ============================================================
// This file defines the Event data class and provides
// hardcoded mock data so you can build the UI without a backend.
// ============================================================

class Event {
  final int id;
  final String title;
  final DateTime date;
  final String location;
  final String description;
  final String imageUrl;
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
}

// ────────────────────────────────────────────
// 🧪 Mock Data — Use this instead of an API!
// ────────────────────────────────────────────

final List<Event> mockEvents = [
  Event(
    id: 1,
    title: "Flutter Forward 2026",
    date: DateTime(2026, 2, 15, 9, 0),
    location: "Moscone Center, SF",
    description:
        "The biggest Flutter conference of the year. Join us for keynotes, "
        "workshops, and networking with the Google team. Learn about the latest "
        "in Dart 4.0 and Flutter's rendering engine.",
    imageUrl:
        "https://images.unsplash.com/photo-1540575467063-178a50c2df87?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80",
    price: "\$299",
    organizer: "Google",
    category: "Mobile",
    isFeatured: true,
  ),
  Event(
    id: 2,
    title: "AI & ML Summit",
    date: DateTime(2026, 3, 10, 10, 0),
    location: "Tech Park, Berlin",
    description:
        "Explore the future of Artificial Intelligence. From LLMs to "
        "Computer Vision, experts from around the globe share their insights.",
    imageUrl:
        "https://images.unsplash.com/photo-1485827404703-89b55fcc595e?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80",
    price: "Free",
    organizer: "TechWorld",
    category: "AI",
    isFeatured: false,
  ),
  Event(
    id: 3,
    title: "Web3 Hackathon",
    date: DateTime(2026, 4, 5, 18, 0),
    location: "The Hive, London",
    description:
        "48 hours of coding, coffee, and prizes. Build the next generation "
        "of decentralized apps.",
    imageUrl:
        "https://images.unsplash.com/photo-1504384308090-c54be3855485?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80",
    price: "\$50",
    organizer: "CryptoGuild",
    category: "Web",
    isFeatured: true,
  ),
  Event(
    id: 4,
    title: "DevOps Days",
    date: DateTime(2026, 5, 20, 8, 30),
    location: "Online",
    description:
        "Mastering CI/CD pipelines, Kubernetes, and Cloud Infrastructure.",
    imageUrl:
        "https://images.unsplash.com/photo-1461749280684-dccba630e2f6?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80",
    price: "\$100",
    organizer: "DevOps Community",
    category: "DevOps",
    isFeatured: false,
  ),
];
