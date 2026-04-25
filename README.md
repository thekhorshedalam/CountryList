# 🌍 Country List App

A Flutter application that displays a list of countries with their flags using the [REST Countries API](https://restcountries.com/).

## Features

- Fetches all countries with flags from REST Countries API
- Search countries by name in real-time
- Pull-to-refresh support
- Clean gradient AppBar UI

## Architecture

This project follows a **BLoC (Business Logic Component)** pattern:
# 🌍 Country List App

A Flutter application that displays a list of countries with their flags using the [REST Countries API](https://restcountries.com/).

## Features

- Fetches all countries with flags from REST Countries API
- Search countries by name in real-time
- Pull-to-refresh support
- Clean gradient AppBar UI

## Architecture

This project follows a **BLoC (Business Logic Component)** pattern:

```
lib/
├── bloc/
│   ├── country_bloc.dart       # Handles FetchCountry & SearchCountry events
│   ├── country_event.dart      # FetchCountry, SearchCountry
│   └── country_state.dart      # CountryInitial, CountryLoading, CountryLoaded, CountryError
├── data/
│   ├── model/
│   │   └── country_model.dart  # CountryModel, Flags, Name
│   └── repository/
│       └── country_repository.dart  # API calls via http
├── presentation/
│   └── country_screen.dart     # Main UI screen
└── main.dart
```

## Dependencies

| Package | Purpose |
|---|---|
| `flutter_bloc` | State management |
| `equatable` | Value equality for BLoC states/events |
| `http` | REST API calls |

## Getting Started

```bash
flutter pub get
flutter run
```

## API

Uses `https://restcountries.com/v3.1/all?fields=name,flags` to fetch country names and flag images.

```
lib/
├── bloc/
│   ├── country_bloc.dart       # Handles FetchCountry & SearchCountry events
│   ├── country_event.dart      # FetchCountry, SearchCountry
│   └── country_state.dart      # CountryInitial, CountryLoading, CountryLoaded, CountryError
├── data/
│   ├── model/
│   │   └── country_model.dart  # CountryModel, Flags, Name
│   └── repository/
│       └── country_repository.dart  # API calls via http
├── presentation/
│   └── country_screen.dart     # Main UI screen
└── main.dart
```

## Dependencies

| Package | Purpose |
|---|---|
| `flutter_bloc` | State management |
| `equatable` | Value equality for BLoC states/events |
| `http` | REST API calls |

## Getting Started

```bash
flutter pub get
flutter run
```

## API

Uses `https://restcountries.com/v3.1/all?fields=name,flags` to fetch country names and flag images.
