import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _controller;
  final Location _location = Location();
  final Set<Marker> _markers = {};

  // Example problem markers
  final List<ProblemMarkerData> _problemMarkers = [
    ProblemMarkerData(LatLng(28.6139, 77.2090), 'Water Issue', 15),
    ProblemMarkerData(LatLng(28.6145, 77.2100), 'Road Problem', 23),
    ProblemMarkerData(LatLng(28.6150, 77.2080), 'Electricity', 8),
    ProblemMarkerData(LatLng(28.6160, 77.2110), 'Sanitation', 17),
  ];

  @override
  void initState() {
    super.initState();
    _setMarkers();
  }

  void _setMarkers() {
    for (var problem in _problemMarkers) {
      _markers.add(
        Marker(
          markerId: MarkerId(problem.problemType),
          position: problem.latLng,
          infoWindow: InfoWindow(
            title: problem.problemType,
            snippet: '${problem.count} complaints',
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            problem.count <= 5
                ? BitmapDescriptor.hueGreen
                : problem.count <= 15
                ? BitmapDescriptor.hueYellow
                : BitmapDescriptor.hueRed,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Problem Heat Map')),
      body: Column(
        children: [
          Expanded(
            child: GoogleMap(
              initialCameraPosition: const CameraPosition(
                target: LatLng(28.6139, 77.2090), // default to Delhi
                zoom: 14,
              ),
              markers: _markers,
              myLocationEnabled: true,
              myLocationButtonEnabled: true,
              onMapCreated: (controller) {
                _controller = controller;
                _trackUserLocation();
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey[100],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Problem Heat Map',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Areas with more complaints are shown in warmer colors',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 16),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: const [
                      LegendItem(color: Colors.green, label: 'Low (1-5 complaints)'),
                      SizedBox(width: 16),
                      LegendItem(color: Colors.yellow, label: 'Medium (6-15 complaints)'),
                      SizedBox(width: 16),
                      LegendItem(color: Colors.red, label: 'High (16+ complaints)'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _trackUserLocation() async {
    bool _serviceEnabled;
    PermissionStatus _permissionGranted;

    _serviceEnabled = await _location.serviceEnabled();
    if (!_serviceEnabled) {
      _serviceEnabled = await _location.requestService();
      if (!_serviceEnabled) return;
    }

    _permissionGranted = await _location.hasPermission();
    if (_permissionGranted == PermissionStatus.denied) {
      _permissionGranted = await _location.requestPermission();
      if (_permissionGranted != PermissionStatus.granted) return;
    }

    _location.onLocationChanged.listen((locationData) {
      if (_controller != null && locationData.latitude != null && locationData.longitude != null) {
        _controller!.animateCamera(
          CameraUpdate.newLatLng(LatLng(locationData.latitude!, locationData.longitude!)),
        );
      }
    });
  }
}

// Problem marker data
class ProblemMarkerData {
  final LatLng latLng;
  final String problemType;
  final int count;

  ProblemMarkerData(this.latLng, this.problemType, this.count);
}

// Legend item widget
class LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const LegendItem({super.key, required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 16, height: 16, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
