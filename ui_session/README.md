# 🎨 UI Session — Workshop Snippets

> **Today's Focus:** Building beautiful Flutter UIs — no backend needed!

These are the **reference snippets** for today's UI session. Students build the UI themselves; share these files as guidance.

## 📁 Folder Structure

```
ui_session/lib/
├── main.dart                  ← Student app entry point
├── main_admin.dart            ← Admin app entry point
├── theme/
│   └── app_theme.dart         ← Dark theme + design tokens
├── models/
│   └── event_model.dart       ← Event class + mock data (no API!)
├── screens/
│   ├── home_screen.dart       ← Event listing + category filters
│   ├── detail_screen.dart     ← Parallax header + RSVP button
│   └── admin_screen.dart      ← Admin panel + create event form
└── widgets/
    └── event_card.dart        ← Reusable card with Hero animation
```

## 🚀 How to Use

Students should copy these files into their project's `lib/` folder:

```bash
# From the workshop root
cp -r ui_session/lib/* lib/
```

Then run:
```bash
# Student app
flutter run -t lib/main.dart

# Admin app
flutter run -t lib/main_admin.dart
```

## 📦 Required Dependencies (pubspec.yaml)

```yaml
dependencies:
  flutter:
    sdk: flutter
  google_fonts: ^6.1.0
  transparent_image: ^2.0.1
```

> **Note:** No `http` package needed! All data is hardcoded in `models/event_model.dart` as `mockEvents`.

## 📝 What Students Learn

| Snippet | Concepts |
|---------|----------|
| `app_theme.dart` | ThemeData, ColorScheme, Google Fonts, Material 3 |
| `event_card.dart` | Hero animation, Stack, FadeInImage, gradient overlays |
| `home_screen.dart` | CustomScrollView, SliverAppBar, ChoiceChip, SliverList |
| `detail_screen.dart` | Parallax headers, bottomSheet, state management, SnackBar |
| `admin_screen.dart` | Forms, DatePicker, DraggableScrollableSheet, SwitchListTile |
