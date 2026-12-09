# TUI Mobility Hub — Trip Planner

<img width="1320" height="2868" alt="Simulator Screenshot - iPhone 17 Pro Max - 2026-12-09 at 11 49 45" src="https://github.com/user-attachments/assets/3bbe6244-bcaa-44e3-9de8-935a97e65f04" />
<img width="1320" height="2868" alt="Simulator Screenshot - iPhone 17 Pro Max - 2026-12-09 at 11 49 19" src="https://github.com/user-attachments/assets/005f61bd-30ea-4c8c-aead-a18315cb82ec" />
<img width="1320" height="2868" alt="Simulator Screenshot - iPhone 17 Pro Max - 2026-12-09 at 11 48 43" src="https://github.com/user-attachments/assets/9514bf9c-07c0-4040-a00f-1be7dd32e2f9" />


A Flutter mobility and trip-planning application built using **Feature-First Clean Architecture**, **Provider** state management, **GetIt** dependency injection, and **Dio** for REST API communication, with runtime environment configuration through `--dart-define`.

## Features

* **Destination Carousel (`DestinationsProvider` & `DestinationCarousel`)**: Fetches destination cities from `GET /cities`, renders city SVG illustrations using `flutter_svg`, and displays them in a swipeable `PageView`. Selecting a destination prefills the route destination.
* **Smart Route Search (`RouteSearchCard`)**: Provides city autocomplete (`RawAutocomplete`) derived from `/cities` and `/connections`, swap-city controls, and validation for identical departure and destination inputs.
* **Cheapest Route Finder (`FindCheapestRoute` & `RoutePlannerProvider`)**: Computes direct and multi-leg cheapest flight itineraries using Dijkstra's shortest-path algorithm, displaying ordered legs, per-leg coordinates and fares, and total price.
* **Interactive Route Map (`RouteMapView`)**: Plots every leg of the selected itinerary on an OpenStreetMap view using `flutter_map` and `latlong2`, with polylines and labeled city markers.
* **Resilient UI States**: Handles loading, empty, network/server error (with retry and pull-to-refresh), and no-route-found states.

## Architecture & Tech Stack

* **Framework & Language**: Flutter / Dart (3.x+)
* **Architecture**: Feature-First Clean Architecture (`data`, `domain`, `presentation` per feature, with shared `core` modules).
* **State Management**: `provider` using `ChangeNotifier`, `Consumer`, and `MultiProvider`.
* **Dependency Injection**: `get_it` with modular, feature-level dependency registration.
* **Networking**: `dio` with a centralized, injectable `DioClient`, shared `BaseOptions`, configurable base URL, and request/response handling.
* **Data Parsing**: Typed JSON models and model-to-domain mapping, with centralized error handling.
* **Maps & Graphics**: `flutter_map`, `latlong2`, and `flutter_svg`.
* **Algorithms & Testing**: `collection` (`PriorityQueue`), `flutter_test`, and unit/widget testing.

## Project Structure (`lib/`)

```text
lib/
├── main.dart
├── core/
│   ├── config/          # Compile-time API_BASE_URL configuration
│   ├── network/         # Centralized DioClient and API configuration
│   ├── di/              # Root GetIt service locator orchestrator
│   ├── error/           # Custom exceptions and sealed Failure types
│   └── usecase/         # Generic UseCase interfaces and Result types
└── features/
    ├── destinations/
    │   ├── data/        # CityModel, Dio-based remote datasource, repository implementation
    │   ├── di/          # Destinations GetIt registrations
    │   ├── domain/      # City entity, repository contract, GetCities use case
    │   └── presentation/# DestinationsProvider and DestinationCarousel
    └── route_planner/
        ├── data/        # FlightConnectionModel, Dio-based remote datasource, repository implementation
        ├── di/          # Route planner GetIt registrations
        ├── domain/      # FlightConnection, RouteResult, FindCheapestRoute use case
        └── presentation/# RoutePlannerProvider, TripPlannerScreen, Search, Results and Map
```

## Data Flow & Dependency Management

The application follows Clean Architecture dependency rules:

**API → Data Source → Repository → Use Case → Provider → UI**

* **DioClient**: A centralized networking client configured with the API base URL and shared by remote data sources.
* **Remote Data Sources**: Use the injected `DioClient` to fetch and parse API responses.
* **Repositories**: Implement domain repository contracts and abstract away data-source details.
* **Use Cases**: Encapsulate application-specific business operations.
* **Providers**: Expose UI state through `ChangeNotifier` and notify widgets when data changes.
* **GetIt**: Registers and injects dependencies, keeping object creation outside feature logic.

SVG image paths returned by FastAPI are resolved against the configured API base URL before being passed to `SvgPicture.network`.

## Cheapest-Route Algorithm & Trade-offs

* **Algorithm**: Dijkstra's shortest-path algorithm backed by a binary min-heap (`PriorityQueue`) over an adjacency list of directed flight legs.
* **Complexity**:
  * **Time Complexity**: \(O((V + E) \log V)\), where \(V\) is the number of unique cities and \(E\) is the number of flight connections.
  * **Space Complexity**: \(O(V + E)\) for the adjacency list, visited set, minimum-cost map, and parent backpointers.
* **Trade-offs & Future Improvements**:
  * Optimizes strictly for the lowest total ticket price across cyclic graphs, for example, choosing a multi-leg €270 itinerary over a direct €350 flight without penalizing stop count or travel duration.
  * Potential improvements include multi-criteria sorting (cheapest, fewest stops, or shortest Haversine distance), local offline caching, and expanded widget/golden test coverage.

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

Ensure `pubspec.yaml` includes:

```yaml
dependencies:
  dio: ^5.0.0
  get_it: ^8.0.0
  provider: ^6.0.0
  flutter_svg: ^2.0.0
  flutter_map: any
  latlong2: any
  collection: any
```

Use versions compatible with your Flutter SDK and existing dependency constraints.

### 3. Run the App

**iOS Simulator, Desktop, or Web (default `http://localhost:8000`):**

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

### 4. API Configuration

The API base URL is configured centrally using Dart compile-time environment variables:

```dart
const apiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://localhost:8000',
);
```

The `DioClient` uses this value in `BaseOptions`, allowing all feature data sources to share the same configured client.

**Android Cleartext HTTP Note:** Since the local API uses plain HTTP, ensure `android:usesCleartextTraffic="true"` is enabled inside the `<application>` element in `android/app/src/main/AndroidManifest.xml` for debug builds. For production, use HTTPS.

## Testing & Static Analysis

Run static analysis:

```bash
flutter analyze
```

Run unit and widget tests (JSON model parsing, repository behavior, Provider state changes, and Dijkstra pathfinding):

```bash
flutter test
```

## Build

Build a release APK with a custom API base URL:

```bash
flutter build apk --dart-define=API_BASE_URL=https://<your-api-host>
```

