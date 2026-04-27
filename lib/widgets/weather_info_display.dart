import 'package:flutter/material.dart';
import 'weather_detail_item.dart';

class WeatherInfoDisplay extends StatelessWidget {
  final Map<String, dynamic> weatherData;

  const WeatherInfoDisplay({super.key, required this.weatherData});

  @override
  Widget build(BuildContext context) {
    final locationName = weatherData['location']['name'];
    final tempC = weatherData['current']['temp_c'].round();
    final conditionText = weatherData['current']['condition']['text'];
    final iconUrl = 'https://${weatherData['current']['condition']['icon']}';
    final humidity = weatherData['current']['humidity'];
    final windKph = weatherData['current']['wind_kph'];

    return Expanded(
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                locationName,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              Image.network(
                iconUrl,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.cloud_outlined,
                    size: 100,
                    color: Colors.white,
                  );
                },
              ),
              const SizedBox(height: 16),
              Text(
                '$tempC°C',
                style: const TextStyle(
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                conditionText,
                style: const TextStyle(fontSize: 24, color: Colors.white70),
              ),
              const SizedBox(height: 48),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  WeatherDetailItem(
                    icon: Icons.water_drop,
                    label: 'Humidity',
                    value: '$humidity%',
                  ),
                  WeatherDetailItem(
                    icon: Icons.air,
                    label: 'Wind',
                    value: '$windKph km/h',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
