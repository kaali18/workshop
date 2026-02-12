import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/event_model.dart';
import 'package:flutter/foundation.dart';

class ApiService {
  // baseUrl depends on the platform
  // Android Emulator: 10.0.2.2
  // iOS Simulator / Web: localhost
  // Real Device: Use your machine's local IP address (e.g., 192.168.1.5)
  static String get baseUrl {
    if (kIsWeb) {
      return 'http://localhost:3000';
    } else if (Platform.isAndroid) {
      return 'http://10.0.2.2:3000';
    } else {
      return 'http://localhost:3000';
    }
  }

  Future<List<Event>> getEvents() async {
    final url = Uri.parse('$baseUrl/events');
    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> body = jsonDecode(response.body);
        return body.map((dynamic item) => Event.fromJson(item)).toList();
      } else {
        throw Exception('Failed to load events: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching events: $e');
    }
  }

  Future<Event> createEvent({
    required String title,
    required String date,
    required String location,
    required String description,
    String? imageUrl,
    String? price,
    String? organizer,
    String? category,
    bool isFeatured = false,
  }) async {
    final url = Uri.parse('$baseUrl/events');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'title': title,
          'date': date,
          'location': location,
          'description': description,
          'imageUrl': imageUrl,
          'price': price ?? 'Free',
          'organizer': organizer ?? 'Community',
          'category': category ?? 'General',
          'isFeatured': isFeatured,
        }),
      );

      if (response.statusCode == 201) {
        return Event.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to create event: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error creating event: $e');
    }
  }

  Future<bool> deleteEvent(int eventId) async {
    final url = Uri.parse('$baseUrl/events/$eventId');
    try {
      final response = await http.delete(url);
      return response.statusCode == 200;
    } catch (e) {
      throw Exception('Error deleting event: $e');
    }
  }

  Future<bool> rsvpEvent(int eventId, String name) async {
    final url = Uri.parse('$baseUrl/rsvp');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'event_id': eventId, 'name': name}),
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      throw Exception('Error sending RSVP: $e');
    }
  }
}
