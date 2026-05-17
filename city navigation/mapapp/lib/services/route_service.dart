import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

class RouteService {
  static const String apiKey = 'YOUR_OPENROUTESERVICE_API_KEY';

  static Future<List<LatLng>> getRoute(String start, String end) async {
    final startCoords = start.split(',').map((e) => double.parse(e.trim())).toList();
    final endCoords = end.split(',').map((e) => double.parse(e.trim())).toList();

    final url = Uri.parse(
      'https://api.openrouteservice.org/v2/directions/driving-car?api_key=$apiKey&start=${startCoords[1]},${startCoords[0]}&end=${endCoords[1]},${endCoords[0]}',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final coords = data['features'][0]['geometry']['coordinates'];
      return coords.map<LatLng>((c) => LatLng(c[1], c[0])).toList();
    } else {
      throw Exception('Error fetching route! Check API key or request limit.');
    }
  }
}
