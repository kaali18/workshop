# 📘 DevEvents Pro — Complete Workshop Guide (Zero-Knowledge Edition)

> **For Instructors**: This guide explains **every single line** of the Flutter code. Each keyword, symbol, and concept is broken down as if the student has never written a line of code before. Share these snippets one section at a time during the workshop.

---

## 📖 Glossary of Key Terms (Refer Back Often!)

| Term | Plain English Meaning |
|---|---|
| `import` | "Bring in code from another file so we can use it here." Like adding a tool from a toolbox. |
| `class` | A **blueprint** or template. Think of it like a cookie cutter — it defines the shape, but isn't a cookie itself. |
| `extends` | "This class **inherits** (copies) everything from another class and adds more." Like a child inheriting traits from a parent. |
| `static` | "This belongs to the **blueprint itself**, not to any individual object made from it." You don't need to create an object to use it. |
| `const` | A value that **never changes** and is decided **before the app runs**. Like writing something in permanent marker. |
| `final` | A value that is set **once** when the object is created and **never changes after**. Like filling a form field — once written, it's locked. |
| `void` | "This function **returns nothing**." It does something but doesn't give back a value. |
| `async` | "This function may take some time (like loading data from the internet). Don't freeze the screen while waiting." |
| `await` | "Pause HERE and wait for this specific task to finish before moving to the next line." |
| `Future` | A **promise** of a value that will arrive later. Like ordering food — you don't have the food yet, but it's coming. |
| `required` | "You MUST provide this value. It's not optional." |
| `this` | "Refers to the object itself." Like saying "my own" — `this.name` means "my own name." |
| `@override` | "I'm replacing a function that my parent class already has with my own version." |
| `=>` | Shorthand for `{ return ... }`. Called "arrow syntax." |
| `Widget` | **Everything you see on screen** in Flutter. A button, text, image, even the entire screen — all are Widgets. |
| `BuildContext` | The **location** of a widget in the tree. It tells Flutter "where am I right now?" |
| `Scaffold` | The **skeleton/frame** of a screen. It provides slots for the AppBar (top bar), Body (main content), and BottomSheet (bottom area). |
| `body` | The **main content area** of a Scaffold. Everything the user sees in the middle of the screen. |
| `setState` | "Something changed! **Redraw the screen** with the new values." |
| `Navigator` | The **GPS of your app**. It manages which screen is shown and lets you go to new screens or go back. |
| `Theme.of(context)` | "Give me the current app's color/font settings." Lets you reuse colors consistently. |

---

## 🗂️ DAY 1: Foundation & UI Architecture

---

### File 1: `lib/main.dart` — The Starting Point

This is where Flutter begins. Every app starts here.

```dart
import 'package:flutter/material.dart';
```
> **`import`**: Brings in Flutter's Material Design library — it contains ALL the visual widgets (buttons, text, cards, etc.).
> **`package:flutter/material.dart`**: The address of the library. Like a file path on your computer.

```dart
import 'screens/home_screen.dart';
```
> Brings in our **HomeScreen** file (we'll create it later). The `screens/` is a folder name.

```dart
import 'theme/app_theme.dart';
```
> Brings in our custom **theme** (colors, fonts). The `theme/` is a folder name.

```dart
void main() {
```
> **`void`**: This function does not return any value.
> **`main()`**: The **entry point** of every Dart program. Flutter looks for this function first and runs it.
> **`{`**: Opening curly brace — "everything below this (until `}`) belongs to this function."

```dart
  runApp(const MyApp());
```
> **`runApp()`**: A Flutter function that takes a Widget and makes it fill the **entire screen**.
> **`const`**: This object never changes, so Flutter can optimize it (save memory).
> **`MyApp()`**: Creates an **instance** (a real object) from our `MyApp` blueprint (class). The `()` means "call the constructor" (the builder function).

```dart
}
```
> Closing brace — end of the `main()` function.

```dart
class MyApp extends StatelessWidget {
```
> **`class MyApp`**: We're creating a new blueprint called `MyApp`.
> **`extends StatelessWidget`**: `MyApp` inherits from `StatelessWidget`. A `StatelessWidget` is a widget that **does NOT change** after it's built. 
> (Opposite: `StatefulWidget` = it CAN change dynamically.)

```dart
  const MyApp({super.key});
```
> **Constructor**: The function that builds a `MyApp` object.
> **`super.key`**: Passes a unique identifier to the parent class (`StatelessWidget`). Flutter uses this internally to track widgets.

```dart
  @override
  Widget build(BuildContext context) {
```
> **`@override`**: We're replacing the `build` method that `StatelessWidget` already has.
> **`Widget build(...)`**: This function **returns a Widget** — what the user sees on screen.
> **`BuildContext context`**: Flutter gives us `context`, which tells us "where in the widget tree am I?" — needed to access themes, screen size, etc.

```dart
    return MaterialApp(
```
> **`return`**: "Give this back as the result." Here we return a `MaterialApp` widget.
> **`MaterialApp`**: The **root widget** of a Material Design app. It wraps your entire app and provides navigation, theming, etc.

```dart
      title: 'DevEvents Pro',
```
> **`title`**: A human-readable label for the app. Shown in task switchers (Android recent apps).

```dart
      theme: AppTheme.darkTheme,
```
> **`theme`**: The **visual settings** (colors, fonts, shapes) for the whole app.
> **`AppTheme.darkTheme`**: We access our custom theme. `AppTheme` is the class name, `darkTheme` is a `static` property on it.

```dart
      home: const HomeScreen(),
```
> **`home`**: The **first screen** Flutter shows when the app opens.
> **`HomeScreen()`**: Creates an instance of our HomeScreen widget.

```dart
      debugShowCheckedModeBanner: false,
```
> Removes the red "DEBUG" banner from the top-right corner. Set to `false` so the app looks clean.

```dart
    );
  }
}
```
> **`);`**: Closes the `MaterialApp` constructor.
> **`}`**: Closes the `build` method, then closes the `MyApp` class.

---

### File 2: `lib/theme/app_theme.dart` — Colors & Fonts

This file creates the "Brand Identity" of the app — like choosing the paint for a house.

```dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
```
> We import Flutter's core library AND the `google_fonts` package (a 3rd-party library that gives us access to 1000+ fonts).

```dart
class AppTheme {
```
> A **class** (blueprint) called `AppTheme`. It holds our color and font settings.
> Notice: It does NOT extend anything — it's just a plain container for data.

```dart
  static const Color primaryColor = Color(0xFF6C63FF);
```
> **`static`**: This value belongs to the **class itself** (`AppTheme.primaryColor`), NOT to any individual object. You don't need to write `AppTheme().primaryColor` — just `AppTheme.primaryColor`.
> **`const`**: This value is permanently fixed at compile time.
> **`Color`**: A data type representing a color.
> **`Color(0xFF6C63FF)`**: Creates a purple color.
>   - `0x` = "this is hexadecimal" (base-16 number system used for colors).
>   - `FF` = fully opaque (not transparent). `00` would be invisible.
>   - `6C63FF` = the RGB hex code (same as `#6C63FF` in web design).

```dart
  static const Color secondaryColor = Color(0xFF03DAC6); // Teal
  static const Color darkBackground = Color(0xFF121212); // Near Black
  static const Color surfaceColor = Color(0xFF1E1E1E);   // Dark Grey (for cards)
```
> Same pattern. We define all our colors in one place so we can change the whole app's look by editing **just this file**.

```dart
  static ThemeData get darkTheme {
```
> **`static`**: Accessible without creating an object.
> **`ThemeData`**: Flutter's master configuration object that controls all default styles.
> **`get`**: A Dart **getter** — a property that runs a function. `AppTheme.darkTheme` looks like a variable but actually runs this code.

```dart
    return ThemeData(
      useMaterial3: true,
```
> **`useMaterial3: true`**: Use Google's latest design system (Material 3 / "Material You").

```dart
      brightness: Brightness.dark,
```
> **`brightness`**: Tells Flutter "this is a dark theme." Widgets like text will default to **white** instead of black.

```dart
      primaryColor: primaryColor,
```
> Sets the main app color to our purple.

```dart
      scaffoldBackgroundColor: darkBackground,
```
> **`scaffoldBackgroundColor`**: The default background color for ALL screens (`Scaffold` widgets).

```dart
      textTheme: GoogleFonts.interTextTheme(
        ThemeData.dark().textTheme,
      ).apply(
        bodyColor: Colors.white,
        displayColor: Colors.white,
      ),
```
> **`textTheme`**: Controls all default text styles (headings, body text, captions).
> **`GoogleFonts.interTextTheme(...)`**: Applies the "Inter" font family to all text.
> **`.apply(...)`**: Overrides body and display text colors to white.

```dart
      cardTheme: CardThemeData(
        color: surfaceColor,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
```
> **`cardTheme`**: Default look for all `Card` widgets in the app.
> **`elevation: 4`**: Shadow depth (higher = more shadow = looks more "raised").
> **`RoundedRectangleBorder`**: Makes the card corners round.
> **`BorderRadius.circular(16)`**: Rounds all 4 corners by 16 pixels.

```dart
      appBarTheme: const AppBarTheme(
        backgroundColor: darkBackground,
        elevation: 0,
        centerTitle: true,
      ),
```
> Default style for all app bars: dark background, no shadow, centered title text.

```dart
      colorScheme: const ColorScheme.dark(
        primary: primaryColor,
        secondary: secondaryColor,
        surface: surfaceColor,
        background: darkBackground,
      ),
```
> **`colorScheme`**: A structured set of colors that many widgets auto-read. Flutter widgets like `ElevatedButton` pick their colors from here.

---

## 🗂️ DAY 2: Data Modeling & Navigation

---

### File 3: `lib/models/event_model.dart` — The Data Blueprint

This file describes **what an Event looks like** in code.

```dart
class Event {
```
> A blueprint for an Event object. Every event in our app will be built from this template.

```dart
  final int id;
```
> **`final`**: This value is set once and can never be changed after.
> **`int`**: Data type = an integer (whole number like 1, 2, 3).
> **`id`**: The name of this property — a unique identifier for each event.

```dart
  final String title;
```
> **`String`**: Data type = text (a sequence of characters like "Flutter Workshop").

```dart
  final DateTime date;
```
> **`DateTime`**: Data type = a specific date and time (like Feb 15 2026, 9:00 AM).

```dart
  final String location;
  final String description;
  final String imageUrl;
  final String price;
  final String organizer;
  final String category;
```
> More text fields. `imageUrl` holds the web address of an image.

```dart
  final bool isFeatured;
```
> **`bool`**: Data type = boolean = only `true` or `false`. Like a light switch — on or off.

```dart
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
```
> **Constructor**: The function that creates a new Event.
> **`required`**: Each of these values MUST be provided — you can't create an Event without a title.
> **`this.id`**: "Take the incoming `id` value and assign it directly to the `id` property of this object."
> **`{ ... }`**: Curly braces around parameters mean they are **named parameters** — you call them by name: `Event(id: 1, title: "...")`.

```dart
  factory Event.fromJson(Map<String, dynamic> json) {
```
> **`factory`**: A special kind of constructor. It can do extra logic before creating the object.
> **`Event.fromJson`**: A **named constructor** — "create an Event **from JSON**."
> **`Map<String, dynamic>`**: A data structure like a dictionary. The **key** is always a String (like `"title"`), and the **value** can be anything (`dynamic` = any type).
> **`json`**: The name we give to the incoming map data.

```dart
    return Event(
      id: json['id'] as int,
```
> **`json['id']`**: Access the value stored under the key `'id'` in the map.
> **`as int`**: "Treat this value as an integer." This is called **type casting**.

```dart
      date: DateTime.parse(json['date'] as String),
```
> **`DateTime.parse(...)`**: Converts a text string (like `"2026-02-15"`) into a `DateTime` object Flutter can work with.

```dart
      imageUrl: json['imageUrl'] as String? ?? 'https://via.placeholder.com/150',
```
> **`String?`**: The `?` means this value **might be null** (missing/empty).
> **`??`**: The **"null coalescing" operator**. It means: "If the left side is null, use the right side instead." It's a safety net.

---

### File 4: `lib/widgets/event_card.dart` — Reusable UI Component

A custom "card" widget we built. It's reused for every event in the list.

```dart
import 'package:transparent_image/transparent_image.dart';
```
> Imports a tiny transparent PNG image used as a **placeholder** while the real image loads.

```dart
class EventCard extends StatelessWidget {
```
> Our custom widget. It extends `StatelessWidget` because the card itself doesn't change — it just displays data.

```dart
  final Event event;
  final VoidCallback onTap;
```
> **`final Event event`**: The card needs an `Event` object to display.
> **`VoidCallback`**: A data type that represents a **function that takes no arguments and returns nothing**. We pass in what should happen when the card is tapped.

```dart
  const EventCard({super.key, required this.event, required this.onTap});
```
> Constructor. Both `event` and `onTap` are required when creating an EventCard.

```dart
    return Card(
      clipBehavior: Clip.antiAlias,
```
> **`Card`**: A Material Design card with shadow and rounded corners (from our theme).
> **`clipBehavior: Clip.antiAlias`**: "Clip child widgets that overflow the card's edges, and make the clipping smooth (anti-aliased)." Without this, images would peek out past the rounded corners.

```dart
      child: InkWell(
        onTap: onTap,
```
> **`InkWell`**: Makes its child **tappable** with a ripple animation (the splash effect you see on Android).
> **`onTap: onTap`**: When tapped, run the function we received as a parameter.

```dart
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
```
> **`Column`**: Arranges children **vertically** (top to bottom), like stacking boxes.
> **`crossAxisAlignment: CrossAxisAlignment.start`**: Align children to the **left** (the "cross axis" of a Column is horizontal).
> **`children: [...]`**: The list of widgets inside this Column.

```dart
            Hero(
              tag: event.imageUrl,
```
> **`Hero`**: A widget that creates a "flying" animation between two screens. When you tap this card and navigate to the detail screen, the image **smoothly animates** from this position to its new position.
> **`tag`**: A unique identifier. Flutter finds the `Hero` with the **same tag** on the next screen and animates between them.

```dart
              child: Stack(
                children: [
```
> **`Stack`**: Arranges children **on top of each other** (like stacking papers). The first child is at the bottom, the last is on top.

```dart
                  FadeInImage.memoryNetwork(
                    placeholder: kTransparentImage,
                    image: event.imageUrl,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
```
> **`FadeInImage.memoryNetwork`**: Shows a placeholder first, then **fades in** the real image once loaded.
> **`kTransparentImage`**: A tiny transparent image from the `transparent_image` package.
> **`height: 200`**: Image is 200 pixels tall.
> **`width: double.infinity`**: Image stretches to fill the full width of its parent.
> **`fit: BoxFit.cover`**: Crops the image to fill the box completely (like "cover" in CSS).

```dart
                  Positioned(
                    bottom: 0, left: 0, right: 0,
                    child: Container(
                      height: 80,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.black87, Colors.transparent],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                    ),
                  ),
```
> **`Positioned`**: Only works inside a `Stack`. Pins a child to specific edges.
> **`bottom: 0, left: 0, right: 0`**: Pin to the bottom, stretch left-to-right.
> **`Container`**: A versatile box that can have padding, margins, colors, etc.
> **`BoxDecoration`**: Styles the Container.
> **`LinearGradient`**: A smooth color transition. Here: black at the bottom fading to transparent at the top — makes text readable over the image.

```dart
                  Positioned(
                    top: 16, right: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(event.price, ...),
                    ),
                  ),
```
> A **price tag** badge positioned at the top-right of the image.
> **`EdgeInsets.symmetric`**: Padding. `horizontal: 12` means 12px on left AND right. `vertical: 6` means 6px on top AND bottom.
> **`Theme.of(context).primaryColor`**: Gets our purple color from the global theme.
> **`borderRadius: BorderRadius.circular(20)`**: Makes the container a "pill" shape.

```dart
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 14, color: Theme.of(context).primaryColor),
                  const SizedBox(width: 4),
                  Text(event.date.toLocal().toString().split(' ')[0], ...),
                  const Spacer(),
                  // Category tag...
                ],
              ),
```
> **`Row`**: Arranges children **horizontally** (left to right).
> **`Icon`**: A small graphical symbol. `Icons.calendar_today` is a built-in calendar icon.
> **`SizedBox(width: 4)`**: An invisible box used as a **spacer** — 4 pixels of horizontal space.
> **`Spacer()`**: Pushes everything after it to the **far right** of the Row.
> **`event.date.toLocal().toString().split(' ')[0]`**: Convert date to local time → to text → split by space → take only the date part (not the time).

---

## 🗂️ DAY 3: Backend Integration

---

### File 5: `lib/services/api_service.dart` — Talking to the Server

```dart
import 'dart:convert';
```
> Gives us `jsonDecode()` and `jsonEncode()` — functions to convert between JSON text and Dart objects.

```dart
import 'dart:io';
```
> Gives us `Platform` — lets us check if we're running on Android, iOS, etc.

```dart
import 'package:http/http.dart' as http;
```
> Imports the `http` package (3rd-party). `as http` means we'll prefix everything with `http.` to avoid name clashes.

```dart
import 'package:flutter/foundation.dart';
```
> Gives us `kIsWeb` — a boolean that's `true` if the app is running in a web browser.

```dart
class ApiService {
```
> A class that contains all our networking logic. We keep it separate for clean code.

```dart
  static String get baseUrl {
    if (kIsWeb) {
      return 'http://localhost:3000';
    } else if (Platform.isAndroid) {
      return 'http://10.0.2.2:3000';
    } else {
      return 'http://localhost:3000';
    }
  }
```
> **Why different URLs?** The Android Emulator is a virtual device. It can't use `localhost` (that points to itself). Instead, `10.0.2.2` is a special IP that points to your computer's `localhost` from inside the emulator.
> **`static`**: No need to create an `ApiService` object to access this.
> **`get`**: A getter property — looks like a variable, runs a function.

```dart
  Future<List<Event>> getEvents() async {
```
> **`Future<List<Event>>`**: This function will eventually return a `List` (array) of `Event` objects, but it takes time (network call).
> **`async`**: Marks this function as asynchronous — it won't block the UI while waiting.

```dart
    final url = Uri.parse('$baseUrl/events');
```
> **`Uri.parse()`**: Converts a text string into a URL object that Dart can use for HTTP requests.
> **`$baseUrl`**: String interpolation — inserts the value of `baseUrl` into the string.

```dart
    try {
```
> **`try`**: "Attempt this code. If something goes wrong, jump to `catch` instead of crashing."

```dart
      final response = await http.get(url);
```
> **`await`**: "Pause here and wait for the server to respond." The UI stays responsive during this wait.
> **`http.get(url)`**: Sends a **GET request** — asking the server "give me data."
> **`response`**: The server's reply, containing status code and body.

```dart
      if (response.statusCode == 200) {
```
> **`statusCode`**: HTTP status codes. `200` = "OK, success!" `404` = "Not found." `500` = "Server error."

```dart
        final List<dynamic> body = jsonDecode(response.body);
```
> **`response.body`**: The raw JSON text from the server (a `String`).
> **`jsonDecode()`**: Converts that JSON text into Dart objects (a `List` of `Map`s).
> **`List<dynamic>`**: A list where each item can be any type.

```dart
        return body.map((dynamic item) => Event.fromJson(item)).toList();
```
> **`.map()`**: Loops through every item and transforms it.
> **`(dynamic item) => Event.fromJson(item)`**: For each raw Map, create an `Event` object using our factory constructor.
> **`.toList()`**: Convert the result from a lazy `Iterable` into a concrete `List`.

```dart
    } catch (e) {
      throw Exception('Error fetching events: $e');
    }
```
> **`catch (e)`**: If anything fails (no internet, server down, etc.), `e` holds the error.
> **`throw Exception(...)`**: Re-throw an error so the UI layer can catch it and show a message.

```dart
  Future<bool> rsvpEvent(int eventId, String name) async {
```
> Returns a `bool` (true/false) — did the RSVP succeed?

```dart
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'event_id': eventId, 'name': name}),
      );
```
> **`http.post()`**: Sends a **POST request** — "here's some data for you, server."
> **`headers`**: Metadata about the request. `Content-Type: application/json` tells the server "I'm sending JSON."
> **`jsonEncode()`**: Converts a Dart `Map` into a JSON string.

---

### File 6: `lib/screens/home_screen.dart` — The Main List Screen

```dart
class HomeScreen extends StatefulWidget {
```
> **`StatefulWidget`**: Unlike `StatelessWidget`, this widget **can change** over time (e.g., when data loads, when a filter chip is selected).

```dart
  State<HomeScreen> createState() => _HomeScreenState();
```
> **`createState()`**: Creates the mutable state object. The `_` prefix means it's **private** (only visible in this file).

```dart
class _HomeScreenState extends State<HomeScreen> {
  final ApiService apiService = ApiService();
  late Future<List<Event>> _eventsFuture;
```
> **`late`**: "I promise to set this value before it's used." We assign it inside `initState`.
> **`_eventsFuture`**: Stores the Future (promise) of our event data.

```dart
  String _selectedCategory = 'All';
  final List<String> _categories = ['All', 'Mobile', 'AI', 'Web', 'DevOps'];
```
> State variables for category filtering. `_selectedCategory` tracks which filter chip is active.

```dart
  void initState() {
    super.initState();
    _eventsFuture = apiService.getEvents();
  }
```
> **`initState()`**: Called **exactly once** when the widget first appears. Perfect for starting a data fetch.
> **`super.initState()`**: Always call the parent's version first.

```dart
    return Scaffold(
      body: CustomScrollView(
        slivers: [
```
> **`Scaffold`**: The screen's skeleton — provides the structure (AppBar, body, bottom area).
> **`body`**: The main content area of the Scaffold — everything between the top bar and bottom.
> **`CustomScrollView`**: A scrollable area that uses **Slivers** — special scrollable pieces that enable advanced effects (like collapsing headers).
> **`slivers: [...]`**: The list of scrollable sections.

```dart
          SliverAppBar(
            expandedHeight: 120.0,
            floating: true,
            pinned: true,
```
> **`SliverAppBar`**: A special app bar that **collapses** as you scroll down.
> **`expandedHeight: 120.0`**: The app bar is 120 pixels tall when fully expanded.
> **`floating: true`**: The app bar reappears immediately when you scroll up (even a little).
> **`pinned: true`**: When collapsed, it **stays visible** at the top (doesn't disappear completely).

```dart
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('DevEvents Pro'),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(...),
                ),
              ),
            ),
```
> **`FlexibleSpaceBar`**: The content that stretches/shrinks inside the SliverAppBar.
> **`gradient`**: A smooth color transition from purple to black (top to bottom).

```dart
          SliverToBoxAdapter(
            child: Container(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
```
> **`SliverToBoxAdapter`**: A bridge — puts a normal widget inside a Slivers-based scroll view.
> **`ListView.builder`**: Efficiently creates a scrollable list. Only builds items visible on screen.
> **`scrollDirection: Axis.horizontal`**: Scrolls **sideways** instead of up/down.

```dart
                    child: ChoiceChip(
                      label: Text(category),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          _selectedCategory = category;
                        });
                      },
```
> **`ChoiceChip`**: A Material Design "chip" — a small, rounded button that can be selected/deselected.
> **`selected: isSelected`**: If `true`, the chip looks "active" (highlighted).
> **`onSelected`**: Called when the user taps the chip.
> **`setState(() { ... })`**: "I changed a variable! **Redraw the screen** to reflect the change."

```dart
          FutureBuilder<List<Event>>(
            future: _eventsFuture,
            builder: (context, snapshot) {
```
> **`FutureBuilder`**: A widget that **automatically rebuilds itself** based on the state of a Future.
> **`snapshot`**: Contains the current state — loading? error? data ready?

```dart
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                );
              }
```
> **Loading State**: While waiting for data, show a **spinning loader** centered on screen.
> **`SliverFillRemaining`**: A sliver that fills all remaining space.

```dart
              else if (snapshot.hasError) {
                return SliverFillRemaining(
                  child: Center(child: Text('Error: ${snapshot.error}')),
                );
              }
```
> **Error State**: If the network request failed, show the error message.

```dart
              final events = _selectedCategory == 'All'
                  ? allEvents
                  : allEvents.where((e) => e.category == _selectedCategory).toList();
```
> **Filtering**: If "All" is selected, show everything. Otherwise, filter the list.
> **`?` and `:`**: The **ternary operator** — `condition ? valueIfTrue : valueIfFalse`. A compact if/else.
> **`.where()`**: Filters a list — keeps only items where the condition is `true`.

```dart
              return SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      return EventCard(event: events[index], onTap: () { ... });
                    },
                    childCount: events.length,
                  ),
                ),
              );
```
> **`SliverPadding`**: Adds padding around a Sliver.
> **`SliverList`**: The Slivers version of `ListView.builder`.
> **`SliverChildBuilderDelegate`**: Builds list items on-demand (efficiently).
> **`childCount`**: Total number of items.
> **`Navigator.push(...)`**: Navigate to the detail screen (explained next).

---

### File 7: `lib/screens/detail_screen.dart` — Event Details & RSVP

```dart
class DetailScreen extends StatefulWidget {
  final Event event;
  const DetailScreen({super.key, required this.event});
```
> **`required this.event`**: When navigating here, the caller MUST pass an `Event`. This is how we "pass data" between screens.

```dart
  final _formKey = GlobalKey<FormState>();
```
> **`GlobalKey<FormState>`**: A unique key that identifies our Form. We use it to trigger validation.

```dart
  final _nameController = TextEditingController();
```
> **`TextEditingController`**: A controller that **reads and manages** the text inside an input field.

```dart
  bool _isSubmitting = false;
```
> A flag to track if we're currently sending data. Used to show a loading spinner on the button.

```dart
  Future<void> _submitRsvp() async {
    if (_formKey.currentState!.validate()) {
```
> **`_formKey.currentState!.validate()`**: Runs the `validator` function on every field in the form. Returns `true` if all pass.
> **`!`**: "I guarantee this is not null." Called the **null assertion operator**.

```dart
      setState(() { _isSubmitting = true; });
```
> Start showing the loading spinner.

```dart
      final success = await _apiService.rsvpEvent(
        widget.event.id,
        _nameController.text,
      );
```
> **`widget.event.id`**: Access the `event` property of the **parent widget** (`DetailScreen`).
> **`_nameController.text`**: Get the text the user typed into the input field.

```dart
      if (!mounted) return;
```
> **Safety check**: If the user navigated away during the API call, `mounted` is `false`. We stop here to avoid errors.

```dart
        Navigator.pop(context);
```
> **`Navigator.pop(context)`**: "Go back" to the previous screen (removes this screen from the stack).

```dart
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('RSVP Confirmed!'), behavior: SnackBarBehavior.floating),
        );
```
> **`ScaffoldMessenger`**: Shows temporary messages on screen.
> **`SnackBar`**: A small bar that slides up from the bottom with a message.
> **`behavior: SnackBarBehavior.floating`**: The snackbar floats above other content instead of sitting flat.

```dart
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
```
> **`dispose()`**: Called when the widget is permanently removed. We **clean up** the controller to prevent memory leaks.

```dart
      bottomSheet: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: [...],
        ),
```
> **`bottomSheet`**: A persistent panel at the bottom of the Scaffold (stays visible always).
> **`double.infinity`**: "As wide as possible."
> **`BorderRadius.vertical(top: ...)`**: Rounds only the **top** corners.
> **`boxShadow`**: Adds a shadow above the sheet so it looks like it's floating.

```dart
  void _showRsvpDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(...)
    );
  }
```
> **`showModalBottomSheet`**: Opens a **slide-up panel** from the bottom of the screen.
> **`isScrollControlled: true`**: Allows the sheet to resize when the keyboard appears (so the input field isn't hidden).
> **`backgroundColor: Colors.transparent`**: We handle the background ourselves with rounded corners.

```dart
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'Enter your full name',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.person),
                ),
                validator: (val) => val != null && val.isNotEmpty ? null : 'Required',
              ),
```
> **`TextFormField`**: An input field that works with `Form` for validation.
> **`controller`**: Links this field to our `_nameController`.
> **`InputDecoration`**: Visual styling for the input (label, border, icon).
> **`prefixIcon`**: An icon shown inside the field on the left.
> **`validator`**: A function that checks the input. Returns `null` = valid. Returns a String = error message shown below the field.

---

## 🎯 Quick Reference: Widget Hierarchy

```
MaterialApp
  └── Scaffold                    ← The screen frame
        ├── AppBar / SliverAppBar ← Top bar
        ├── body                  ← Main content
        │     └── Column / Row / Stack / ListView / CustomScrollView
        │           └── Card / Container / Text / Image / Icon / ...
        ├── bottomSheet           ← Persistent bottom panel
        └── floatingActionButton  ← The round "+" button
```

---

## 🖥️ File 8: `backend/server.js` — The Node.js Server

This is the **backend** — the server that stores events and responds to Flutter's requests.

### 📖 Backend Glossary

| Term | Meaning |
|---|---|
| `require()` | Node.js version of `import`. Loads a library/package. |
| `express` | A mini web server framework. Makes building APIs easy. |
| `cors` | "Cross-Origin Resource Sharing." Allows Flutter (running on a different port) to talk to this server. |
| `bodyParser` | Reads incoming JSON data from requests and converts it into JavaScript objects. |
| `app.get()` | "When someone sends a GET request to this URL, run this function." |
| `app.post()` | "When someone sends a POST request to this URL, run this function." |
| `app.delete()` | "When someone sends a DELETE request to this URL, run this function." |
| `req` | The incoming **request** — contains the URL, headers, and body data. |
| `res` | The **response** object — used to send data back to the client (Flutter). |
| `res.json()` | Send a JSON response back to the client. |
| `res.status()` | Set the HTTP status code (200=OK, 201=Created, 400=Bad Request, 404=Not Found). |
| `let` | Declares a variable that **can be changed** later (like a whiteboard you can erase). |
| `const` | Declares a variable that **cannot be reassigned** (like carving in stone). |
| `Set` | A collection that stores **unique values only** — no duplicates allowed. |
| `setTimeout` | "Wait X milliseconds, then run this function." Used here to simulate network delay. |

### Line-by-Line Walkthrough

```javascript
const express = require('express');
const cors = require('cors');
const bodyParser = require('body-parser');
```
> Load three libraries: `express` (web server), `cors` (allow cross-origin requests), `bodyParser` (parse JSON payloads).

```javascript
const app = express();
const PORT = 3000;
```
> **`app`**: Our server instance — the main object we attach routes to.
> **`PORT = 3000`**: The server listens on port 3000 (like a door number for network traffic).

```javascript
app.use(cors());
app.use(bodyParser.json());
```
> **`app.use()`**: "Apply this **middleware** to every request." Middleware = code that runs BEFORE your route handler.
> **`cors()`**: Allows Flutter to make requests to this server.
> **`bodyParser.json()`**: Automatically parses JSON in request bodies into JavaScript objects.

```javascript
let events = [ { id: 1, title: "Flutter Forward 2026", ... }, ... ];
```
> **`let`**: This array CAN be modified (events can be added/deleted).
> This is our "fake database" — in a real app, you'd use MongoDB or PostgreSQL.

```javascript
app.get('/events', (req, res) => {
    setTimeout(() => {
        res.json(events);
    }, 800);
});
```
> **Route**: When Flutter sends `GET /events`, we respond with the full events array.
> **`setTimeout(..., 800)`**: Wait 800ms before responding — simulates real network delay so students see loading spinners.
> **`res.json(events)`**: Convert the `events` array to JSON and send it back.

```javascript
app.post('/events', (req, res) => {
    const { title, date, location, description } = req.body;
```
> **Route**: When Flutter sends `POST /events` (creating a new event).
> **`const { title, date, ... } = req.body`**: **Destructuring** — extract specific properties from the request body in one line. Instead of writing `req.body.title`, `req.body.date`, etc.

```javascript
    if (!title || !date || !location || !description) {
        return res.status(400).json({ error: "Missing required fields" });
    }
```
> **Validation**: If any required field is missing, respond with status `400` (Bad Request) and an error message.
> **`!title`**: In JavaScript, `!` means "not." An empty string or `null` is treated as `false`, so `!title` catches missing or empty titles.

```javascript
    const newId = events.length > 0 ? Math.max(...events.map(e => e.id)) + 1 : 1;
```
> Generate a unique ID. `Math.max(...events.map(e => e.id))` finds the highest existing ID, then adds 1.
> **`...`** (spread operator): Spreads the array items as separate arguments to `Math.max`.

```javascript
    events.push(newEvent);
    res.status(201).json(newEvent);
```
> **`push()`**: Add the new event to the end of the array.
> **`status(201)`**: "201 Created" — means a new resource was successfully made.

```javascript
app.delete('/events/:id', (req, res) => {
    const eventId = Number(req.params.id);
```
> **`:id`**: A **URL parameter** — a placeholder. `/events/3` means `req.params.id` = `"3"`.
> **`Number()`**: Convert the string `"3"` to the number `3`.

```javascript
    events.splice(index, 1);
```
> **`splice(index, 1)`**: Remove 1 item at the given index from the array. This is how we "delete" an event.

```javascript
app.listen(PORT, () => {
    console.log(`Server running on http://localhost:${PORT}`);
});
```
> **`app.listen()`**: Start the server, begin accepting connections on port 3000.
> **`` `...${PORT}` ``**: JavaScript template literal (like Dart's `$variable` string interpolation).

---

## 🛡️ File 9: `lib/screens/admin_screen.dart` — Admin Panel

The admin screen lets you **create** and **delete** events. It teaches CRUD operations (Create, Read, Update, Delete).

### 📖 Admin Screen Glossary

| Term | Meaning |
|---|---|
| `FloatingActionButton` | The round button that "floats" above the screen content (usually bottom-right). |
| `FloatingActionButton.extended` | An FAB with **both** an icon AND a label (wider than normal). |
| `AlertDialog` | A popup box that asks the user a question and waits for their answer. |
| `showDialog` | Opens an `AlertDialog` (or any widget) as a popup over the current screen. |
| `showModalBottomSheet` | Opens a sheet that slides up from the bottom of the screen. |
| `DraggableScrollableSheet` | A bottom sheet that the user can **drag** up and down to resize. |
| `SingleChildScrollView` | Makes its child scrollable if it's too tall for the screen. |
| `DropdownButton` | A dropdown menu — tap it to see a list of options. |
| `SwitchListTile` | A toggle switch (on/off) with a title and subtitle. |
| `showDatePicker` | Opens Flutter's built-in calendar popup to select a date. |
| `showTimePicker` | Opens a clock popup to select a time. |
| `TextEditingController` | An object that reads and controls the text inside a `TextFormField`. |
| `.dispose()` | "Clean up this resource." Called when the widget is removed to free memory. |
| `.trim()` | Remove spaces from the beginning and end of a string. `"  hello  "` → `"hello"`. |
| `ListTile` | A pre-built row widget with a leading icon, title, subtitle, and trailing widget. |
| `ClipRRect` | Clips (cuts) its child widget to have rounded corners. |
| `TextOverflow.ellipsis` | If text is too long, cut it off with "..." instead of overflowing. |
| `Expanded` | "Take up all remaining space." Used inside `Row` or `Column`. |
| `mainAxisAlignment: MainAxisAlignment.spaceAround` | Distribute children evenly with equal space around them. |
| `Function(Event) onCreated` | A callback — "when the event is created, run this function and pass the event to it." |

### Key Patterns Explained

```dart
Future<void> _deleteEvent(Event event) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Event'),
        content: Text('Are you sure you want to delete "${event.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
```
> **`showDialog<bool>`**: Opens a popup and returns a `bool` (true/false) based on which button the user taps.
> **`await`**: Wait for the user to make their choice before continuing.
> **`Navigator.pop(ctx, false)`**: Close the dialog and return `false` (= user canceled).
> **`Navigator.pop(ctx, true)`**: Close the dialog and return `true` (= user confirmed deletion).
> **`actions`**: The buttons at the bottom of the dialog.

```dart
floatingActionButton: FloatingActionButton.extended(
    onPressed: _openCreateEventSheet,
    icon: const Icon(Icons.add),
    label: const Text('New Event'),
),
```
> **`FloatingActionButton.extended`**: A wide floating button with icon + text.
> **`onPressed: _openCreateEventSheet`**: When tapped, open the "Create Event" bottom sheet.

```dart
DraggableScrollableSheet(
    initialChildSize: 0.92,
    minChildSize: 0.5,
    maxChildSize: 0.95,
    builder: (_, scrollController) => Container(...)
)
```
> **`DraggableScrollableSheet`**: A bottom sheet the user can drag to resize.
> **`initialChildSize: 0.92`**: Starts at 92% of screen height.
> **`minChildSize: 0.5`**: Can be dragged down to 50% minimum.
> **`maxChildSize: 0.95`**: Can be dragged up to 95% maximum.
> **`scrollController`**: Must be attached to the inner `SingleChildScrollView` so dragging and scrolling work together.

```dart
DropdownButton<String>(
    value: _selectedCategory,
    items: _categories.map((c) => DropdownMenuItem(
        value: c,
        child: Text(c),
    )).toList(),
    onChanged: (v) => setState(() => _selectedCategory = v!),
)
```
> **`DropdownButton<String>`**: A dropdown menu where each option is a String.
> **`value`**: The currently selected option.
> **`items`**: The list of options, each wrapped in a `DropdownMenuItem`.
> **`onChanged`**: When the user picks a new option, update the state.
> **`v!`**: The `!` asserts "I know this is not null."

```dart
SwitchListTile(
    title: const Text('Featured Event'),
    value: _isFeatured,
    onChanged: (v) => setState(() => _isFeatured = v),
)
```
> **`SwitchListTile`**: A toggle switch with a title. `value` is the current state (true/false). `onChanged` flips it.

---

## 📋 File 10: `lib/main_admin.dart` — Admin Entry Point

This is the **separate entry point** for running the Admin Panel (instead of the user-facing app).

```dart
import 'package:flutter/material.dart';
import 'screens/admin_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const AdminApp());
}

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DevEvents Admin',
      theme: AppTheme.darkTheme,
      home: const AdminScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
```
> Same structure as `main.dart` but points to `AdminScreen` instead of `HomeScreen`.
> **Run it with**: `flutter run -t lib/main_admin.dart` (the `-t` flag specifies a different entry point file).

---

## 📅 DAY 2: What to Implement Today

Today focuses on **Data, Navigation, and the Admin Panel**. Here's your checklist:

### ✅ Session Goals
| # | What to Build | Key Concepts Learned |
|---|---|---|
| 1 | `event_model.dart` | `class`, `final`, `factory`, `Map`, `fromJson`, type casting (`as`) |
| 2 | `api_service.dart` | `async/await`, `Future`, `http.get`, `http.post`, `jsonDecode`, `try/catch` |
| 3 | `home_screen.dart` | `StatefulWidget`, `setState`, `FutureBuilder`, `SliverList`, `ChoiceChip`, filtering |
| 4 | `event_card.dart` | `Hero` animation, `Stack`, `Positioned`, `FadeInImage`, `InkWell`, `VoidCallback` |
| 5 | `detail_screen.dart` | `Navigator.push/pop`, Parallax effect, `bottomSheet`, `Form`, `TextFormField`, `showModalBottomSheet` |
| 6 | `admin_screen.dart` | `AlertDialog`, `showDialog`, `FloatingActionButton`, `DraggableScrollableSheet`, `DropdownButton`, `SwitchListTile`, `showDatePicker` |

### 🔨 Step-by-Step Implementation Order

1. **Create the Data Model** (`lib/models/event_model.dart`)
   - Define the `Event` class with all fields
   - Write the `fromJson` factory constructor
   - *Concept taught*: How the app converts server JSON into Dart objects

2. **Create the API Service** (`lib/services/api_service.dart`)
   - Write `getEvents()` — fetch data from server
   - Write `rsvpEvent()` — send RSVP to server
   - Write `createEvent()` and `deleteEvent()` — admin operations
   - *Concept taught*: Networking, async/await, error handling

3. **Build the Event Card** (`lib/widgets/event_card.dart`)
   - Create a reusable card with image, gradient overlay, price tag
   - Add `Hero` animation for smooth screen transitions
   - *Concept taught*: Reusable widgets, Stack layout, animations

4. **Build the Home Screen** (`lib/screens/home_screen.dart`)
   - Wire up `FutureBuilder` to load events from the API
   - Add category chips for filtering
   - Navigate to detail screen on tap
   - *Concept taught*: StatefulWidget, async data loading, navigation

5. **Build the Detail Screen** (`lib/screens/detail_screen.dart`)
   - Display event details with parallax header
   - Add RSVP bottom sheet with form validation
   - *Concept taught*: Forms, input validation, Modal sheets

6. **Build the Admin Panel** (`lib/screens/admin_screen.dart`)
   - Show event list with delete buttons
   - Create event form with date/time pickers
   - *Concept taught*: CRUD operations, dialogs, dropdowns, switches

---

## ✅ Summary of ALL Patterns Taught

| Day | Concept | Widget/Code Used |
|-----|---------|------------------|
| 1 | Screen Structure | `Scaffold`, `AppBar`, `body` |
| 1 | Vertical Layout | `Column` |
| 1 | Horizontal Layout | `Row` |
| 1 | Layering | `Stack` + `Positioned` |
| 1 | Styling | `Container`, `BoxDecoration`, `LinearGradient` |
| 1 | Theming | `ThemeData`, `GoogleFonts`, `Color()` |
| 2 | Data Models | `class`, `final`, `factory`, `fromJson` |
| 2 | Efficient Lists | `ListView.builder`, `SliverList` |
| 2 | Navigation | `Navigator.push()`, `Navigator.pop()` |
| 2 | Passing Data | Constructor parameters (`required this.event`) |
| 2 | Hero Animation | `Hero` widget with matching `tag` |
| 2 | Filter Chips | `ChoiceChip`, `setState`, `.where()` |
| 3 | Async Programming | `async`, `await`, `Future`, `FutureBuilder` |
| 3 | GET Requests | `http.get()`, `jsonDecode()` |
| 3 | POST Requests | `http.post()`, `jsonEncode()` |
| 3 | DELETE Requests | `http.delete()` |
| 3 | Loading States | `CircularProgressIndicator`, `snapshot.connectionState` |
| 3 | User Input | `Form`, `TextFormField`, `TextEditingController` |
| 3 | Dialogs | `showDialog`, `AlertDialog` |
| 3 | Dropdowns & Toggles | `DropdownButton`, `SwitchListTile` |
| 3 | Date/Time Pickers | `showDatePicker`, `showTimePicker` |
| 3 | Error Handling | `try/catch`, `throw Exception` |
| Backend | REST API | `express`, `app.get()`, `app.post()`, `app.delete()` |
| Backend | Middleware | `cors()`, `bodyParser.json()` |
