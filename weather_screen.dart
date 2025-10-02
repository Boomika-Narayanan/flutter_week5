import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/weather_provider.dart';

class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cities = ref.watch(citiesProvider); // list of Indian cities
    final selectedCity = ref.watch(cityProvider); // currently selected city
    final weatherAsync = ref.watch(weatherProvider);

    return Scaffold(
      appBar: AppBar(
  title: Row(
    mainAxisAlignment: MainAxisAlignment.center, // center the row content
    children: const [
      Icon(Icons.cloud, color: Color.fromARGB(255, 83, 195, 236)), // cloud icon
      SizedBox(width: 10), // spacing
      Text("Welcome to Desi Weather App"),
    ],
  ),
  centerTitle: true, // keeps title centered
),

      body: Center(
        // ✅ This centers everything
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // ✅ Center vertically
            crossAxisAlignment:
                CrossAxisAlignment.center, // ✅ Center horizontally
            children: [
              // Dropdown
              DropdownButton<String>(
                value: selectedCity,
                onChanged: (value) {
                  if (value != null) {
                    ref.read(cityProvider.notifier).state = value;
                  }
                },
                items: cities.map((city) {
                  return DropdownMenuItem(value: city, child: Text(city));
                }).toList(),
              ),

              const SizedBox(height: 30),

              // Weather details
              weatherAsync.when(
                data: (weather) => Column(
                  children: [
                    Text(
                      "City: ${weather.cityName}",
                      style: const TextStyle(fontSize: 20),
                    ),
                    Text(
                      "Temp: ${weather.temperature.toStringAsFixed(1)}°C",
                      style: const TextStyle(fontSize: 20),
                    ),
                    Text(
                      "Condition: ${weather.description}",
                      style: const TextStyle(fontSize: 20),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        ref.invalidate(weatherProvider);
                      },
                      child: const Text("Refresh"),
                    ),
                  ],
                ),
                loading: () => const CircularProgressIndicator(),
                error: (err, stack) => Text("Error: $err"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
