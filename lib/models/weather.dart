class Weather {
  final String city;
  final double temp;
  final String description;

  Weather({required this.city, required this.temp, required this.description});

  factory Weather.fromJson(Map<String, dynamic> json) {
    final city = json['name'] ?? 'Desconocido';
    final main = json['main'] ?? {};
    final weatherList = json['weather'] ?? [];
    final description = weatherList.isNotEmpty
        ? weatherList[0]['description'] ?? ''
        : '';
    final temp = (main['temp'] as num?)?.toDouble() ?? 0.0;
    return Weather(city: city, temp: temp, description: description);
  }
}