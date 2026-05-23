import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

class MyMap extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MapScreen(),
    );
  }
}

class MapScreen extends StatefulWidget {
  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController mapController;
  Map<String, Marker> _markers = {};
  late double latitude;
  late double longitude;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
        onMapCreated: (controller) {
          mapController = controller;
          addAMarker('test', LatLng(0.321217, 32.604473));
        },
        initialCameraPosition: CameraPosition(
          //target: LatLng(0.321217, 32.604473),
          target: LatLng(0.321217, 32.604473),
          zoom: 17.0,
        ),
        markers: _markers.values.toSet(),
      ),
    );
  }

  void _getUserLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      LatLng userLocation = LatLng(position.latitude, position.longitude);

      setState(() {
        latitude = userLocation.latitude;
        longitude = userLocation.longitude;
      });

      mapController.animateCamera(CameraUpdate.newLatLng(userLocation));
      addAMarker('user', userLocation); // Add a marker for the user's location
    } catch (e) {
      print("Error getting user location: $e");
    }
  }

  void addAMarker(String id, LatLng location) {
    var marker = Marker(
      markerId: MarkerId(id),
      position: location,
      infoWindow: InfoWindow(
        title: 'Me',
        snippet: 'snippet',
      ),
      icon: BitmapDescriptor.defaultMarker,
    );

    setState(() {
      _markers[id] = marker;
    });
  }
}


/*
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MapScreen(),
    );
  }
}

class MapScreen extends StatefulWidget {
  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController mapController;
  Set<Marker> markers = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Google Maps Example'),
      ),
      body: GoogleMap(
        onMapCreated: (controller) {
          mapController = controller;
          _addMarker(LatLng(37.7749, -122.4194), "Center Marker", "This is the center location");
        },
        initialCameraPosition: CameraPosition(
          target: LatLng(37.7749, -122.4194), // Initial map center (San Francisco, CA)
          zoom: 12.0, // Initial zoom level
        ),
        markers: markers,
      ),
    );
  }

  void _addMarker(LatLng position, String title, String snippet) {
    Marker marker = Marker(
      markerId: MarkerId(position.toString()),
      position: position,
      infoWindow: InfoWindow(
        title: title,
        snippet: snippet,
      ),
    );

    setState(() {
      markers.add(marker);
    });
  }
}
*/


/*
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MyMap extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MapScreen(),
    );
  }
}

class MapScreen extends StatefulWidget {
  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController mapController;
  Map<String, Marker> _markers = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
        onMapCreated: (controller) {
          mapController = controller;
          addAMarker('test', LatLng(0.721217, 32.604473));
        },
        initialCameraPosition: CameraPosition(
          target: LatLng(0.721217, 32.604473),
          zoom: 17.0,
        ),
        markers: _markers.values.toSet(),
      ),
    );
  }

  void addAMarker(String id, LatLng location) {
    var marker = Marker(
      markerId: MarkerId(id),
      position: location,
      infoWindow: InfoWindow(
        title: 'Me',
        snippet: 'snippet',
      ),
      icon: BitmapDescriptor.defaultMarker,
    );

    setState(() {
      _markers[id] = marker;
    });
  }
}

*/


/*
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

/*void main() {
  runApp(MyMap(
    
  ));
}*/

class MyMap extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MapScreen(),
    );
  }
}

class MapScreen extends StatefulWidget {
  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController mapController;
  Map<String, Marker> _markers = {};

  Set<Marker> markers = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /*appBar: AppBar(
        title: Text('Google Maps Example'),
      ),*/
      body: GoogleMap(
        onMapCreated: (controller) {
          mapController = controller;
          addAMarker('test', LatLng(0.721217, 32.604473));
          /*_addMarker(LatLng(
              0.321217, 32.604473));*/ // Center location (San Francisco, CA)
        },
        initialCameraPosition: CameraPosition(
          target: LatLng(
              0.321217, 32.604473), // Initial map center (San Francisco, CA)
          zoom: 17.0, // Initial zoom level
        ),
        markers: _markers.values.toSet(),
      ),
    );
  }

  void _addMarker(
    LatLng position,
  ) {
    Marker marker = Marker(
      markerId: MarkerId(position.toString()),
      position: position,
      infoWindow: InfoWindow(
        title: 'Me',
        snippet: 'snippet',
      ),
      icon: BitmapDescriptor.defaultMarker, // Use the default marker icon
    );

    setState(() {
      markers.add(marker);
    });
  }

  addAMarker(String Id, LatLng location) {
    var marker = Marker(markerId: MarkerId(Id), position: location);
    _markers[Id] = marker;

    setState(() {
      //_markers[Id] =
      _markers[Id] = marker;
    });
  }
}
*/