enum WeatherCondition { clear, cloudy, rain, storm }

class WeatherDay {
  const WeatherDay({
    required this.date,
    required this.minC,
    required this.maxC,
    required this.rainfallMm,
    required this.rainChance,
    required this.condition,
  });

  final DateTime date;
  final double minC;
  final double maxC;
  final double rainfallMm;
  final int rainChance;
  final WeatherCondition condition;
}

class WeatherForecast {
  const WeatherForecast({
    required this.locationLabel,
    required this.days,
    required this.temperatureC,
    required this.humidityPct,
    required this.windKph,
    required this.condition,
    required this.fetchedAt,
  });

  final String locationLabel;
  final List<WeatherDay> days;
  final double temperatureC;
  final double humidityPct;
  final double windKph;
  final WeatherCondition condition;
  final DateTime fetchedAt;

  WeatherDay? get today => days.isEmpty ? null : days.first;
}
