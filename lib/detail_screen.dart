import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final Map data;

  const DetailScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    var temp = data["main"]["temp"];
    var city = data["name"];
    var desc = data["weather"][0]["description"];
    var humidity = data["main"]["humidity"];
    var wind = data["wind"]["speed"];
    var pressure = data["main"]["pressure"];

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4FACFE), Color(0xFF00F2FE)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(city,
                style: const TextStyle(
                    fontSize: 28, color: Colors.white)),

            const SizedBox(height: 20),

            const Icon(Icons.wb_sunny,
                size: 80, color: Colors.orange),

            const SizedBox(height: 20),

            Text("${temp.toStringAsFixed(1)}°",
                style: const TextStyle(
                    fontSize: 60, color: Colors.white)),

            Text(desc,
                style: const TextStyle(color: Colors.white70)),

            const SizedBox(height: 40),

            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          const Icon(Icons.thermostat,
                              color: Colors.white),
                          Text("$temp°C",
                              style: const TextStyle(
                                  color: Colors.white))
                        ],
                      ),
                      Column(
                        children: [
                          const Icon(Icons.water_drop,
                              color: Colors.white),
                          Text("$humidity%",
                              style: const TextStyle(
                                  color: Colors.white))
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          const Icon(Icons.air,
                              color: Colors.white),
                          Text("$wind m/s",
                              style: const TextStyle(
                                  color: Colors.white))
                        ],
                      ),
                      Column(
                        children: [
                          const Icon(Icons.speed,
                              color: Colors.white),
                          Text("$pressure hPa",
                              style: const TextStyle(
                                  color: Colors.white))
                        ],
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}