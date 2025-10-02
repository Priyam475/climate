
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Screen1 extends StatefulWidget {
  const Screen1({super.key});

  @override
  State<Screen1> createState() => _Screen1State();
}

class _Screen1State extends State<Screen1> {
  final String apiKey = "65fe3c091769bbd7b4c71aee83b20013"; // Made final
  String cityNameForDisplay = "Loading..."; // For displaying city name
  String temperatureForDisplay = "--"; // For displaying temperature
  String emoji = "❓"; // For displaying weather icon/emoji
  // var currentweater; // This was unused, can be removed or used to store full weatherdata if needed

  // It's good practice to fetch initial data in initState or provide a way for the user to search.
  // For now, let's assume getweathercity will be called (e.g., by a search button not yet implemented, or a default city in initState)
  // Example:
  // @override
  // void initState() {
  //   super.initState();
  //   getweathercity("London"); // Load initial data for a default city
  // }

  void getweathercity(String citynameInput) async {
    var url = Uri.https("api.openweathermap.org", "/data/2.5/weather",
        {'q': citynameInput, 'appid': apiKey, 'units': 'metric'}); // Added units=metric for Celsius directly
    try {
      var responce = await http.get(url);
      if (responce.statusCode == 200) {
        var weatherdata = jsonDecode(responce.body);
        updateui(weatherdata); // Call to update emoji

        setState(() {
          if (weatherdata['name'] != null) {
            cityNameForDisplay = weatherdata['name'];
          } else {
            cityNameForDisplay = "Unknown City";
          }
          if (weatherdata['main'] != null && weatherdata['main']['temp'] != null) {
            // If using units=metric, temp is already in Celsius
            // temperatureForDisplay = klvcal(weatherdata['main']['temp']); // klvcal converts Kelvin
            temperatureForDisplay = weatherdata['main']['temp'].round().toString();
          } else {
            temperatureForDisplay = "--";
          }
        });
      } else {
        // Handle HTTP error
        setState(() {
          cityNameForDisplay = "City not found";
          temperatureForDisplay = "N/A";
          emoji = "⁉️";
        });
        print('Failed to load weather data: ${responce.statusCode}');
      }
    } catch (e) {
      // Handle other errors like network issues
      setState(() {
        cityNameForDisplay = "Error";
        temperatureForDisplay = "N/A";
        emoji = "❌";
      });
      print('Error fetching weather: $e');
    }
  }

  void updateui(dynamic weatherdata) {
    String newDeterminedEmoji = "❓"; // Default emoji

    if (weatherdata != null &&
        weatherdata['weather'] != null &&
        weatherdata['weather'].isNotEmpty) {
      var weatherInfo = weatherdata['weather'][0];
      if (weatherInfo != null && weatherInfo['id'] != null) {
        int weatherid = weatherInfo['id'];

        if (weatherid >= 200 && weatherid < 300) { //Thunderstorm
          newDeterminedEmoji = "🌩";
        } else if (weatherid >= 300 && weatherid < 400) { //Drizzle
          newDeterminedEmoji = "🌧";
        } else if (weatherid >= 500 && weatherid < 600) { //Rain
          newDeterminedEmoji = "☔️";
        } else if (weatherid >= 600 && weatherid < 700) { //Snow
          newDeterminedEmoji = "☃️";
        } else if (weatherid >= 700 && weatherid < 800) { //Atmosphere (fog, mist etc)
          newDeterminedEmoji = "🌫";
        } else if (weatherid == 800) { //Clear
          newDeterminedEmoji = "☀️";
        } else if (weatherid > 800 && weatherid < 900) { //Clouds (801-804)
          newDeterminedEmoji = "☁️";
        } else {
          newDeterminedEmoji = "🤷"; // For unknown codes
        }
      }
    } else {
      newDeterminedEmoji = "⚠️"; // Data error emoji
    }

    setState(() {
      emoji = newDeterminedEmoji;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Temporary: Add a TextField to allow users to search for a city
    TextEditingController cityInputController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Current Weather",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start, // Align to top
            crossAxisAlignment: CrossAxisAlignment.stretch, // Stretch children horizontally
            children: [
              TextField(
                controller: cityInputController,
                decoration: InputDecoration(
                  hintText: "Enter city name",
                  suffixIcon: IconButton(
                    icon: Icon(Icons.search),
                    onPressed: () {
                      if (cityInputController.text.isNotEmpty) {
                        getweathercity(cityInputController.text);
                      }
                    },
                  ),
                ),
                onSubmitted: (value) {
                  if (value.isNotEmpty) {
                    getweathercity(value);
                  }
                },
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.location_on, size: 45),
                  SizedBox(width: 15),
                  Expanded( // To prevent overflow if city name is long
                    child: Text(
                      cityNameForDisplay,
                      style: TextStyle(
                        fontSize: 40, // Adjusted for potentially longer names
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Center(
                child: Text(
                  emoji, // Display weather emoji
                  style: TextStyle(fontSize: 80), // Made emoji bigger
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: Text(
                  "$temperatureForDisplay °C", // Display temperature
                  style: TextStyle(fontSize: 60), // Made temp bigger
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// klvcal converts Kelvin to Celsius.
// If API returns Celsius (e.g. with 'units=metric'), this might not be needed for temp display.
String klvcal(dynamic tempInKelvin) { // Changed 'var' to 'dynamic' for clarity
  if (tempInKelvin is num) {
    double cel = tempInKelvin - 273.15;
    return cel.floor().toString();
  }
  return "--"; // Return default if temp is not a number
}
