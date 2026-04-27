import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class WeatherService {
  static const String _baseUrl = 'https://api.weatherapi.com/v1';

  // Gets the API key safely from the .env file
  String get _apiKey {
    final key = dotenv.env['WEATHER_API_KEY'];
    if (key == null) {
      throw Exception('WEATHER_API_KEY not found in .env file');
    }
    return key;
  }

  Future<Map<String, dynamic>> fetchWeather(String query) async {
    final url = Uri.parse('$_baseUrl/current.json?key=$_apiKey&q=$query');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load weather data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching weather: $e');
    }
  }
}
