# TUI Mobility Hub — Trip Planner

A Flutter mobility and trip-planning application built with Feature-First Clean Architecture, `Provider` state management, `get_it` dependency injection, and runtime environment configuration via `--dart-define`.

## Features

* **Destination Carousel (`DestinationsProvider` & `DestinationCarousel`)**: Fetches destination cities from `GET /cities`, renders city SVG illustrations (`flutter_svg`) in a swipeable `PageView`, and prefills the selected city as the route destination.
* **Smart Route Search (`RouteSearchCard`)**: Provides city autocomplete (`RawAutocomplete`) derived from `/cities` and `/connections`, swap-city controls, and validation for identical departure/destination inputs.
* **Cheapest Route Finder (`FindCheapestRoute` & `RoutePlannerProvider`)**: Computes direct and multi-leg cheapest flight itineraries using Dijkstra's shortest-path algorithm, displaying ordered legs, per-leg coordinates and fares, and total price.
* **Interactive Route Map (`RouteMapView`)**: Plots every leg of the selected itinerary on an OpenStreetMap view (`flutter_map` & `latlong2`) with polylines and labeled city markers.
* **Resilient UI States**: Handles loading, empty, network/server error (with retry & pull-to-refresh), and "no route found" states.

## Architecture & Tech Stack

* **Framework & Language**: Flutter / Dart (3.x+)
* **Architecture**: Feature-First Clean Architecture (`data`, `domain`, `presentation` per feature + shared `core`)
* **State Management**: `provider` (`ChangeNotifier`, `MultiProvider`)
* **Dependency Injection**: `get_it` (modular feature registration)
* **Networking & Parsing**: `http` with typed `Result` records and sealed `Failure` models
* **Maps & Graphics**: `flutter_map`, `latlong2`, `flutter_svg`
* **Algorithms & Testing**: `collection` (`PriorityQueue`), `flutter_test`

## Project Structure (`lib/`)

```text
lib/
├── main.dart
├── core/
│   ├── config/          # Compile-time API_BASE_URL configuration
│   ├── di/              # Root GetIt service locator orchestrator
│   ├── error/           # Custom exceptions & sealed Failure types
│   └── usecase/         # Generic UseCase interfaces & Result typedefs
└── features/
    ├── destinations/
    │   ├── data/        # CityModel, remote datasource, repository impl
    │   ├── di/          # Destinations GetIt registrations
    │   ├── domain/      # City entity, repository contract, GetCities
    │   └── presentation/# DestinationsProvider & DestinationCarousel
    └── route_planner/
        ├── data/        # FlightConnectionModel, remote datasource, repository impl
        ├── di/          # Route planner GetIt registrations
        ├── domain/      # FlightConnection, RouteResult, FindCheapestRoute
        └── presentation/# RoutePlannerProvider, TripPlannerScreen, Search, Results & Map
```

## Cheapest-Route Algorithm & Trade-offs

* **Algorithm**: Uses **Dijkstra's shortest-path algorithm** backed by a binary min-heap (`PriorityQueue`) over an adjacency list of directed flight legs.
* **Complexity**:
  * **Time Complexity**: $O((V + E) \log V)$, where $V$ is the number of unique cities and $E$ is the number of flight connections.
  * **Space Complexity**: $O(V + E)$ for the adjacency list, visited set, minimum-cost map, and parent backpointers.
* **Trade-offs & Future Improvements**:
  * Optimizes strictly for the lowest total ticket price across cyclic graphs (e.g., choosing a multi-leg €270 itinerary over a direct €350 flight) without penalizing stop count or travel duration.
  * With more time: add multi-criteria sorting (cheapest vs. fewest stops / shortest Haversine distance), local offline caching, and full widget/golden test coverage.

## Getting Started

### 1. Start the Local Connections API

```bash
cd api
python3 simple_server.py
# Or using FastAPI:
# uvicorn main:app --reload --port 8000
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Run the App

**iOS Simulator, Desktop, or Web (Default `http://localhost:8000`):**

```bash
flutter run
```

**Android Emulator:**

```bash
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000
```

**Physical Device (same Wi-Fi network):**

```bash
flutter run --dart-define=API_BASE_URL=http://<your-computer-LAN-IP>:8000
```

> **Android Cleartext HTTP Note**: Because the local API runs over plain `http://`, ensure `android:usesCleartextTraffic="true"` is enabled inside `<application>` in `android/app/src/main/AndroidManifest.xml` for debug builds.

## Testing & Static Analysis

Run static analysis:

```bash
flutter analyze
```

Run unit tests (JSON model parsing & Dijkstra pathfinding):

```bash
flutter test
```

## Build

Build a release APK with a custom API base URL:

```bash
flutter build apk --dart-define=API_BASE_URL=https://<your-api-host>
```
