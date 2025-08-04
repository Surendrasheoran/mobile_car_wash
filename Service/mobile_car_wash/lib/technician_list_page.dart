import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mobile_car_wash/utility_helper.dart';

class TechnicianListPage extends StatefulWidget {
  const TechnicianListPage({super.key});

  @override
  State<TechnicianListPage> createState() => _TechnicianListPageState();
}

class _TechnicianListPageState extends State<TechnicianListPage> {
  String _searchQuery = '';
  String _sortBy = 'distance';
  bool _isMapView = false;
  Position? _userLocation = Position(latitude: 12.960, longitude: 77.737, accuracy: 100, altitude: 0, heading: 0, speed: 0, speedAccuracy: 0, timestamp: DateTime.now()
        , isMocked: false, floor: null,headingAccuracy: 0, altitudeAccuracy: 0);

  final List<Map<String, dynamic>> _allTechs = [
    {'name': 'Ravi Kumar', 'availableDate': '2025-08-06', 'charges': 200, 'lat': 12.961, 'lng': 77.638, 'profilePic': 'https://i.pravatar.cc/150?img=11'},
    {'name': 'Sneha Mehta', 'availableDate': '2025-08-04', 'charges': 250, 'lat': 12.958, 'lng': 77.640, 'profilePic': 'https://i.pravatar.cc/150?img=47'},
    {'name': 'Arun Singh', 'availableDate': '2025-08-05', 'charges': 180, 'lat': 12.964, 'lng': 77.635, 'profilePic': 'https://i.pravatar.cc/150?img=33'},
  ];

  @override
  void initState() {
    super.initState();
    _fetchUserLocation();
  }

  Future<void> _fetchUserLocation() async {
    final pos = await getCurrentLocation(context);
    if (pos != null) {
      setState(() => _userLocation = pos);
    }
  }

  double _distanceKm(double lat, double lng) {
    
    return Geolocator.distanceBetween(
          _userLocation!.latitude,
          _userLocation!.longitude,
          lat,
          lng,
        ) / 1000;
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _allTechs
        .where((t) => t['name'].toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();

    for (var t in filtered) {
      t['distance'] = double.parse((_distanceKm(t['lat'], t['lng'])).toStringAsFixed(2));
    }

    filtered.sort((a, b) {
      if (_sortBy == 'price') return a['charges'].compareTo(b['charges']);
      return a['distance'].compareTo(b['distance']);
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nearby Technicians'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SwitchListTile(
            title: const Text('Show Map View'),
            value: _isMapView,
            onChanged: (val) => setState(() => _isMapView = val),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search technician by name',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (val) => setState(() => _searchQuery = val),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
            child: Row(
              children: [
                const Text('Sort by:'),
                const SizedBox(width: 12),
                ChoiceChip(
                  label: const Text('Distance'),
                  selected: _sortBy == 'distance',
                  onSelected: (_) => setState(() => _sortBy = 'distance'),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Price'),
                  selected: _sortBy == 'price',
                  onSelected: (_) => setState(() => _sortBy = 'price'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          Expanded(
            child: _userLocation == null
                ? const Center(child: CircularProgressIndicator())
                : _isMapView
                    ? GoogleMap(
                        initialCameraPosition: CameraPosition(
                          target: LatLng(_userLocation!.latitude, _userLocation!.longitude),
                          zoom: 14,
                        ),
                        myLocationEnabled: true,
                        markers: filtered.map((tech) {
                          return Marker(
                            markerId: MarkerId(tech['name']),
                            position: LatLng(tech['lat'], tech['lng']),
                            infoWindow: InfoWindow(
                              title: tech['name'],
                              snippet: '₹${tech['charges']} - ${tech['distance']} km',
                            ),
                          );
                        }).toSet(),
                      )
                    : ListView.builder(
                        itemCount: filtered.length,
                        padding: const EdgeInsets.all(12),
                        itemBuilder: (context, index) {
                          final tech = filtered[index];
                          return Card(
                            elevation: 2,
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            child: ListTile(
                              contentPadding: const EdgeInsets.all(16),
                              leading: CircleAvatar(
                                radius: 30,
                                backgroundImage: NetworkImage(tech['profilePic']),
                              ),
                              title: Text(
                                tech['name'],
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Available: ${tech['availableDate']}'),
                                  Text('Charges: ₹${tech['charges']}'),
                                  Text('Distance: ${tech['distance']} km'),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}



// ios map keys ===== AIzaSyC81gkr6VD5f8sxtXKFNkg6h5XuwPPdAj4.  ///com.foxmedia.carwash
// android map keys ===== AIzaSyCqPu4KIOxvWFnovOZiNZhgrWFMk_PBPkw