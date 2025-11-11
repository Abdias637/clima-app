import 'package:flutter/material.dart';
import 'screens/weather_screen.dart';
import 'services/weather_service.dart';
import 'package:provider/provider.dart';
import 'providers/weather_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => WeatherProvider(WeatherService())),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Clima Seguro',
        home: WeatherScreen(),
      ),
    );
  }
}