import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class WeatherScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xfff3e9ff),
      appBar: AppBar(title: const Text('Clima')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                provider.getWeather(20.59, -100.39); // Querétaro
              },
              child: const Text('Obtener clima de Querétaro'),
            ),
            const SizedBox(height: 20),
            if (provider.weatherData != null)
              Text(
                provider.weatherData!['current_weather'] != null
                    ? 'Temperatura: ${provider.weatherData!['current_weather']['temperature']} °C'
                    : 'Error: ${provider.weatherData!['error']}',
                style: const TextStyle(fontSize: 18),
              ),
          ],
        ),
      ),
    );
  }
}
