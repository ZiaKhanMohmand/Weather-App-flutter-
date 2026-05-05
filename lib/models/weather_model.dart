class Weather {
  final String cityName;
  final double temperature;
  final String description;
  final int humidity;
  final double windSpeed;
  final int sunRise;
  final int sunSet;
  final int timeZoneOffset;

  Weather({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.windSpeed,
    required this.sunRise,
    required this.sunSet,
    required this.timeZoneOffset,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      cityName: json['name'],
      temperature: json['main']['temp'],
      description: json['weather'][0]['description'],
      humidity: json['main']['humidity'],
      windSpeed: json['wind']['speed'],
      sunRise: json['sys']['sunrise'],
      sunSet: json['sys']['sunset'],
      timeZoneOffset: json['timezone'],
    );
  }
}
