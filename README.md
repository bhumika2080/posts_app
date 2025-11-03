# posts_app

A new Flutter project.

## Getting Started

A Flutter application demonstrating posts management with state management, API integration, local caching, and form validation.

## Features

- 📝 Fetch and display posts from JSONPlaceholder API
- ✏️ Edit post title and body
- 💾 Local data caching with Flutter Secure Storage
- 🔄 Pull-to-refresh functionality
- ✅ Real-time form validation

## Tech Stack

- Flutter 3.27.2
- Riverpod (State Management)
- Dio (HTTP Client)
- Flutter Secure Storage

## Getting Started

1. **Clone the repository**
   ```bash
   git clone https://github.com/bhumika2080/posts_app.git
   cd posts_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── core/                           # Utilities & validators
├── models/                         # Data models
├── providers/                      # Riverpod state management
    └── provider_states/            # Provider state classes
├── screens/                        # UI screens
    └── widgets/                    # Reusable UI components
└── services/                       # API & Storage services
```

## Requirements

- Flutter SDK: 3.27.2+
- Dart: 3.6.1+
- Android: Min SDK 23
- iOS: Min version 12.0
