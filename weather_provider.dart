import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';

/// List of cities in and around India
final citiesProvider = Provider<List<String>>((ref) => [
  "Delhi",
  "Mumbai",
  "Chennai",
  "Kolkata",
  "Bangalore",
  "Hyderabad",
  "Pune",
  "Ahmedabad",
  "Jaipur",
  "Lucknow",
]);

/// Selected city provider (default: Delhi)
final cityProvider = StateProvider<String>((ref) => "Delhi");

/// Weather provider (fetches data for selected city)
final weatherProvider = FutureProvider<Weather>((ref) async {
  final city = ref.watch(cityProvider);
  final service = WeatherService();
  return service.fetchWeather(city);
});
