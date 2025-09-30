import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  final String apiKey = "443964dff4210f9b838f26525b311714"; // এখানে তোমার OpenWeather API Key বসাও
  final String baseUrl = "https://api.openweathermap.org/data/2.5/weather?";

  Future<Map<String, dynamic>> fetchWeather(String city) async {
    final url = Uri.parse("$baseUrl?q=$city&appid=$apiKey&units=metric&lang=bn");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Weather data লোড করা যায়নি");
    }
  }
}
