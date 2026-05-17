import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

class NominatimService {
  static Future<LatLng> getCoordinates(String city) async {
    final url =
        'https://nominatim.openstreetmap.org/search?format=json&q=${Uri.encodeComponent(city)}';
    final res = await http.get(Uri.parse(url));
    final data = jsonDecode(res.body);
    if (data.isEmpty) throw Exception("City not found: $city");
    return LatLng(double.parse(data[0]['lat']), double.parse(data[0]['lon']));
  }
}
