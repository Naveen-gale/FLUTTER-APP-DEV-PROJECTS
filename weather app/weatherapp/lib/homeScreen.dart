import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import 'package:weather_icons/weather_icons.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String apiKey = "YOUR_API_KEY"; // Replace with your OpenWeather API key
  var weatherData;
  TextEditingController cityController = TextEditingController();

  Future<void> fetchWeatherByCity(String city) async {
    final url =
        "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric";
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      setState(() {
        weatherData = jsonDecode(response.body);
      });
    }
  }

  Future<void> fetchWeatherByLocation() async {
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    final url =
        "https://api.openweathermap.org/data/2.5/weather?lat=${position.latitude}&lon=${position.longitude}&appid=$apiKey&units=metric";
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      setState(() {
        weatherData = jsonDecode(response.body);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchWeatherByLocation(); // Fetch GPS weather on startup
  }

  IconData getWeatherIcon(String main) {
    switch (main.toLowerCase()) {
      case "clear":
        return WeatherIcons.day_sunny;
      case "clouds":
        return WeatherIcons.cloud;
      case "rain":
        return WeatherIcons.rain;
      case "snow":
        return WeatherIcons.snow;
      case "thunderstorm":
        return WeatherIcons.thunderstorm;
      default:
        return WeatherIcons.na;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.indigo],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: weatherData == null
              ? const Center(child: CircularProgressIndicator())
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Search box
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: TextField(
                        controller: cityController,
                        decoration: InputDecoration(
                          hintText: "Enter city name",
                          fillColor: Colors.white.withOpacity(0.2),
                          filled: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.search, color: Colors.white),
                            onPressed: () {
                              fetchWeatherByCity(cityController.text);
                            },
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Animated weather icon
                    AnimatedContainer(
                      duration: const Duration(seconds: 1),
                      curve: Curves.easeInOut,
                      child: Icon(
                        getWeatherIcon(weatherData['weather'][0]['main']),
                        size: 100,
                        color: Colors.yellowAccent,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      "${weatherData['name']}",
                      style: const TextStyle(
                          fontSize: 35, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "${weatherData['main']['temp']} °C",
                      style: const TextStyle(fontSize: 50),
                    ),
                    Text(
                      "${weatherData['weather'][0]['description']}",
                      style: const TextStyle(fontSize: 20),
                    ),

                    const SizedBox(height: 30),

                    // Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: fetchWeatherByLocation,
                          icon: const Icon(Icons.my_location),
                          label: const Text("My Location"),
                        ),
                        const SizedBox(width: 15),
                        ElevatedButton.icon(
                          onPressed: () {
                            if (cityController.text.isNotEmpty) {
                              fetchWeatherByCity(cityController.text);
                            }
                          },
                          icon: const Icon(Icons.search),
                          label: const Text("Search City"),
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
