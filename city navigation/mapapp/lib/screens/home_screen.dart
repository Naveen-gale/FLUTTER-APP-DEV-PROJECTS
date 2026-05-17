import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../services/route_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController startController = TextEditingController();
  final TextEditingController endController = TextEditingController();

  final MapController mapController = MapController();

  List<LatLng> routePoints = [];
  bool isLoading = false;
  String errorMsg = '';

  Future<void> fetchRoute() async {
    setState(() {
      isLoading = true;
      errorMsg = '';
      routePoints = [];
    });

    try {
      final points = await RouteService.getRoute(
        startController.text,
        endController.text,
      );
      setState(() => routePoints = points);

      // Focus map on route
      if (points.isNotEmpty) {
        mapController.fitCamera(CameraFit.bounds(
          bounds: LatLngBounds.fromPoints(points),
          padding: const EdgeInsets.all(50),
        ));
      }
    } catch (e) {
      setState(() => errorMsg = e.toString());
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('City Navigation System')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextField(
                controller: startController,
                decoration: const InputDecoration(
                  labelText: 'Start Location (lat,lng)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: endController,
                decoration: const InputDecoration(
                  labelText: 'End Location (lat,lng)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: isLoading ? null : fetchRoute,
                child: isLoading
                    ? const CircularProgressIndicator()
                    : const Text('Find Route'),
              ),
              const SizedBox(height: 10),
              if (errorMsg.isNotEmpty)
                Text(errorMsg, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 20),
              SizedBox(
                height: 400,
                child: FlutterMap(
                  mapController: mapController,
                  options: MapOptions(
                    initialCenter: LatLng(20.5937, 78.9629),
                    initialZoom: 5,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName:
                          'com.example.city_navigation_system',
                    ),
                    if (routePoints.isNotEmpty)
                      PolylineLayer(
                        polylines: [
                          Polyline(
                            points: routePoints,
                            strokeWidth: 4,
                            color: Colors.blue,
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
