import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  static const apiKey = "4eed3e473451a967e51d56e38171ecd7"; // replace with your real OpenWeather API key

  Future<Weather> fetchWeather(String city) async {
    final url = Uri.parse(
      "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return Weather.fromJson(data);
    } else {
      // More detailed error output
      throw Exception(
        "Failed to load weather. "
        "Status Code: ${response.statusCode}, "
        "Response: ${response.body}",
      );
    }
  }
}
