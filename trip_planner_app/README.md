# tui_mobility_hub

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

Architecture & Key Technical Decisions

• Feature-First Clean Architecture: The codebase is organized under lib/features/ into two independent vertical slices—destinations (city carousel) and route_planner (connection graph, route search, pathfinding, and map visualization)—supported by shared abstractions in lib/core/.
• Strict Dependency Rule: Each feature separates Domain (pure Dart entities, repository interfaces, and use cases with zero Flutter/HTTP dependencies), Data (DTO models with defensive JSON parsing, remote data sources, and repository implementations that translate exceptions into sealed Failure types), and Presentation (ChangeNotifier providers and modular widgets).
• Dependency Injection & State Management: get_it acts as a modular service locator (initDestinationsFeature and initRoutePlannerFeature), registering stateless use cases, repositories, and data sources as lazy singletons and ChangeNotifier providers as factories. Provider (MultiProvider) binds those notifiers to the widget tree and manages their disposal lifecycle.
• Mapping & SVG Support: Used flutter_map with latlong2 (OpenStreetMap tiles, requiring no external API keys) to render multi-leg polylines and city markers, and flutter_svg to render the SVG illustrations served by /assets/cities/<file>.svg.
• Configurable Environment: The API base URL is injected at compile/run time via --dart-define=API_BASE_URL=... (defaulting to http://localhost:8000).

Cheapest-Route Algorithm & Complexity

• Algorithm: Implemented Dijkstra’s shortest-path algorithm in FindCheapestRoute using an adjacency list representation of the directed flight graph and a binary min-heap (PriorityQueue from package:collection).
• Time Complexity: \(O((V + E) \log V)\), where V is the number of unique cities and E is the number of flight connections. Each vertex and edge is relaxed at most once, with logarithmic priority-queue operations.
• Space Complexity: O(V + E) to store the adjacency list, visited set, minimum-cost table, and parent-leg backpointers for path reconstruction.

Trade-offs & Future Improvements

• Trade-offs: Dijkstra optimizes strictly for the lowest total ticket price (assuming non-negative fares) and safely handles cyclic flight networks, though it does not penalize longer layover counts when total cost is lower (e.g., choosing a 3-leg €270 route over a direct €350 flight).
• With More Time:
	1. Add multi-criteria route options (e.g., Cheapest vs. Fewest Stops / Shortest Distance using Haversine distance from the supplied coordinates).
	2. Add local caching (shared_preferences or Hive) for offline fallback when the API is unreachable.
	3. Expand test coverage with widget tests using get_it mock overrides for all UI states (loading, error/retry, empty, and no-route-found).
