import 'package:flutter/material.dart';

class RouteSearchCard extends StatelessWidget {
  final List<String> cityNames;
  final String? departure;
  final String? destination;
  final ValueChanged<String?> onDepartureChanged;
  final ValueChanged<String?> onDestinationChanged;
  final VoidCallback onSwap;

  const RouteSearchCard({
    super.key,
    required this.cityNames,
    required this.departure,
    required this.destination,
    required this.onDepartureChanged,
    required this.onDestinationChanged,
    required this.onSwap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _CityAutocompleteField(
              label: 'Departure City',
              icon: Icons.flight_takeoff,
              selectedValue: departure,
              options: cityNames,
              onSelected: onDepartureChanged,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  onPressed: onSwap,
                  icon: const Icon(Icons.swap_vert),
                  label: const Text('Swap'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _CityAutocompleteField(
              label: 'Destination City',
              icon: Icons.flight_land,
              selectedValue: destination,
              options: cityNames,
              onSelected: onDestinationChanged,
            ),
          ],
        ),
      ),
    );
  }
}

class _CityAutocompleteField extends StatefulWidget {
  final String label;
  final IconData icon;
  final String? selectedValue;
  final List<String> options;
  final ValueChanged<String?> onSelected;

  const _CityAutocompleteField({
    required this.label,
    required this.icon,
    required this.selectedValue,
    required this.options,
    required this.onSelected,
  });

  @override
  State<_CityAutocompleteField> createState() => _CityAutocompleteFieldState();
}

class _CityAutocompleteFieldState extends State<_CityAutocompleteField> {
  late final TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.selectedValue ?? '');
  }

  @override
  void didUpdateWidget(covariant _CityAutocompleteField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedValue != _controller.text) {
      _controller.text = widget.selectedValue ?? '';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return RawAutocomplete<String>(
          textEditingController: _controller,
          focusNode: _focusNode,
          optionsBuilder: (TextEditingValue textEditingValue) {
            final query = textEditingValue.text.trim().toLowerCase();
            if (query.isEmpty) return widget.options;
            return widget.options.where(
              (city) => city.toLowerCase().contains(query),
            );
          },
          onSelected: widget.onSelected,
          fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
            return TextField(
              controller: controller,
              focusNode: focusNode,
              onChanged: (value) {
                final exactMatch = widget.options.where(
                  (c) => c.toLowerCase() == value.trim().toLowerCase(),
                );
                if (exactMatch.isNotEmpty) {
                  widget.onSelected(exactMatch.first);
                } else if (value.isEmpty) {
                  widget.onSelected(null);
                }
              },
              decoration: InputDecoration(
                labelText: widget.label,
                prefixIcon: Icon(widget.icon),
                border: const OutlineInputBorder(),
                suffixIcon: controller.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          controller.clear();
                          widget.onSelected(null);
                        },
                      )
                    : null,
              ),
            );
          },
          optionsViewBuilder: (context, onSelected, options) {
            return Align(
              alignment: Alignment.topLeft,
              child: Material(
                elevation: 4,
                borderRadius: BorderRadius.circular(8),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: 200,
                    maxWidth: constraints.maxWidth,
                  ),
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    itemCount: options.length,
                    itemBuilder: (context, index) {
                      final option = options.elementAt(index);
                      return ListTile(
                        dense: true,
                        leading: const Icon(
                          Icons.location_on_outlined,
                          size: 18,
                        ),
                        title: Text(option),
                        onTap: () => onSelected(option),
                      );
                    },
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
