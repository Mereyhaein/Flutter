import 'package:flutter/material.dart';

class CityFilterBar extends StatelessWidget {
  const CityFilterBar({super.key, required this.city, required this.onClear});

  final String city;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          Text('City: $city'),
          const Spacer(),
          TextButton(onPressed: onClear, child: const Text('Clear')),
        ],
      ),
    );
  }
}
