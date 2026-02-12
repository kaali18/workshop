// ============================================================
// 🏠 Home Screen — Event Listing with Category Filters
// ============================================================
// Features:
//   • SliverAppBar with gradient background
//   • Horizontal category filter chips
//   • Event list using the EventCard widget
//   • Uses MOCK DATA — no API calls needed!
// ============================================================

import 'package:flutter/material.dart';
import '../models/event_model.dart';
import '../widgets/event_card.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ── Filter state ──
  String _selectedCategory = 'All';
  final List<String> _categories = ['All', 'Mobile', 'AI', 'Web', 'DevOps'];

  @override
  Widget build(BuildContext context) {
    // Filter events based on selected category
    final events = _selectedCategory == 'All'
        ? mockEvents
        : mockEvents.where((e) => e.category == _selectedCategory).toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ── 1. Collapsing App Bar ──
          SliverAppBar(
            expandedHeight: 120.0,
            floating: true,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('DevEvents Pro'),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Theme.of(context).primaryColor.withValues(alpha: 0.8),
                      Theme.of(context).scaffoldBackgroundColor,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
          ),

          // ── 2. Category Filter Chips ──
          SliverToBoxAdapter(
            child: Container(
              height: 60,
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  final isSelected = category == _selectedCategory;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(category),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          _selectedCategory = category;
                        });
                      },
                      selectedColor: Theme.of(context).primaryColor,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : Colors.white70,
                      ),
                      backgroundColor: Colors.white10,
                    ),
                  );
                },
              ),
            ),
          ),

          // ── 3. Event List ──
          if (events.isEmpty)
            const SliverFillRemaining(
              child: Center(child: Text('No events in this category.')),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final event = events[index];
                    return EventCard(
                      event: event,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailScreen(event: event),
                          ),
                        );
                      },
                    );
                  },
                  childCount: events.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
