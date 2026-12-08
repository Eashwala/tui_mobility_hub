import 'package:flutter/material.dart';

import '../../domain/entities/route_result.dart';
import 'route_map_view.dart';

class RouteResultsSection extends StatelessWidget {
  final RouteResult route;

  const RouteResultsSection({super.key, required this.route});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: Padding(
        key: ValueKey(route.legs.map((e) => '${e.from}-${e.to}').join(',')),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: theme.colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Cheapest Route',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          route.stops == 0
                              ? 'Direct flight • 1 leg'
                              : '${route.stops} ${route.stops == 1 ? 'stop' : 'stops'} • ${route.legs.length} legs',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '€${route.totalPrice.toStringAsFixed(2)}',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            ...route.legs.asMap().entries.map((entry) {
              final legNumber = entry.key + 1;
              final leg = entry.value;

              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: theme.colorScheme.secondaryContainer,
                    child: Text(
                      '$legNumber',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onSecondaryContainer,
                      ),
                    ),
                  ),
                  title: Text(
                    '${leg.from} → ${leg.to}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    '(${leg.fromCoordinates.latitude.toStringAsFixed(2)}, '
                    '${leg.fromCoordinates.longitude.toStringAsFixed(2)}) → '
                    '(${leg.toCoordinates.latitude.toStringAsFixed(2)}, '
                    '${leg.toCoordinates.longitude.toStringAsFixed(2)})',
                  ),
                  trailing: Text(
                    '€${leg.price.toStringAsFixed(2)}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 12),
            RouteMapView(route: route),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
