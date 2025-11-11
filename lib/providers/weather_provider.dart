import 'package:flutter/material.dart';
import '../services/weather_service.dart';

class WeatherProvider with ChangeNotifier {
  final WeatherService _weatherService;
  Map<String, dynamic>? weatherData;

  WeatherProvider(this._weatherService);

  Future<void> getWeather(double lat, double lon) async {
    try {
      weatherData = await _weatherService.fetchWeather(lat, lon);
      notifyListeners();
    } catch (e) {
      weatherData = {'error': e.toString()};
      notifyListeners();
    }
  }
}
