# syria-bus-booking — Intercity Bus Booking App for Syria

A cross-platform **Flutter** app for booking and managing intercity bus trips across Syrian governorates, built with a feature-based architecture and **BLoC** state management.

> A unified platform to book and manage transportation trips in Syria — compare schedules and prices between companies, pick your seat, and pay in seconds.

---

## Features

- **Onboarding & Splash** — welcome and intro screens on first launch.
- **Authentication** — login and sign-up.
- **Home** — browse available transport companies and destinations.
- **Company / City Selection** — pick departure and destination among 14 Syrian governorates, with live search.
- **Booking** —
  - Interactive seat selection from a bus seat layout.
  - Payment confirmation with local payment methods (Sham Cash, Bank Al Baraka).
- **My Bookings** — view current and past bookings.
- **Profile** — manage user account details.
- Full Arabic language and **RTL** support, Cairo font, and responsive design via `flutter_screenutil`.

---

## Architecture and Tech Stack

| Category | Technology |
|---|---|
| State management | `flutter_bloc`, `bloc`, `equatable` |
| Dependency injection | `get_it` |
| Networking and images | `http`, `cached_network_image` |
| Graphics | `flutter_svg` |
| Responsive layout | `flutter_screenutil` |
| Splash screen | `flutter_native_splash` |
| Internationalization | `flutter_localizations` |

The project follows a feature-first structure:

```
lib/
├── core/                     # Shared building blocks: colors, theme, base widgets (button, dropdown, bottom nav)
├── features/
│   ├── splash/                # Splash screen + Bloc
│   ├── onboarding/            # Onboarding screen
│   ├── auth/                  # Login / Sign up
│   ├── home/                  # Home screen
│   ├── company/               # City/company selection + company trips
│   ├── booking/                # Seat selection + payment confirmation (Bloc + Models)
│   ├── mybooking/              # Bookings list
│   └── profile/                # User profile
├── injection_container.dart    # get_it setup (Service Locator)
└── main.dart                   # App entry point
```

---

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (stable channel)
- Dart >= 3.7.2
- An editor such as Android Studio or VS Code with the Flutter plugin

### Install and Run

```bash
# 1. Clone the repository
git clone <repository-url>
cd busapp

# 2. Install dependencies
flutter pub get

# 3. Run the app (pick the target device)
flutter run                # first connected device
flutter run -d windows     # Windows desktop
flutter run -d chrome      # web browser
flutter run -d <device-id> # specific Android/iOS device

# Run static analysis
flutter analyze
```

---

## Supported Platforms

Android, iOS, Windows, Web, macOS, Linux (per the platform-specific configuration in each corresponding folder).

---

## Contributing

Contributions are welcome. Please open an issue to discuss any significant change before submitting a pull request.

## License

No license has been specified for this project yet.
