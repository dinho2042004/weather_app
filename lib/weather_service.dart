import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  final String apiKey = "af75b16a15127c1b49038fdd87ad76c3";

  Future<Map<String, dynamic>> getWeather(String city) async {
    final url =
        "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric&lang=vi";

    final res = await http.get(Uri.parse(url));

    return json.decode(res.body);
  }
}
