import 'package:barikafoods/services/mainservice.dart';
import 'package:barikafoods/services/orderservice.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

//const LatLng currentLocation = LatLng(0.321217, 32.604473);
LatLng currentLocation = LatLng(orderlat, orderlon);

class Userloc extends StatefulWidget {
  //const Userloc({Key? key}) : super(key: key);
  final Theorder? order;
  Userloc({required this.order});

  @override
  _UserlocState createState() => _UserlocState();
}

class _UserlocState extends State<Userloc> {
  late GoogleMapController _mapController;
  Map<String, Marker> _markers = {};
  //late double? latitude = currentLocation.latitude;
  //late double? longitude = currentLocation.longitude;
  late double? latitude = widget.order?.deliveryaddress.lat;
  late double? longitude = widget.order?.deliveryaddress.lon;

  @override
  void initState() {
    _getUserLocation();
    super.initState();
    setState(() {
      _getUserLocation();
    });
  }

  void _getUserLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      //LatLng userLocation = LatLng(position.latitude, position.longitude);
      LatLng userLocation = LatLng(
          widget.order!.deliveryaddress.lat, widget.order!.deliveryaddress.lon);

      setState(() {
        /*latitude = userLocation.latitude;
        longitude = userLocation.longitude;*/
        latitude = widget.order!.deliveryaddress.lat;
        longitude = widget.order!.deliveryaddress.lon;
      });

      _mapController.animateCamera(CameraUpdate.newLatLng(userLocation));
      addMarker('user', userLocation); // Add a marker for the user's location
    } catch (e) {
      print("Error getting user location: $e");
    }
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          //target: currentLocation,
          /*target: LatLng(latitude ?? currentLocation.latitude,
              longitude ?? currentLocation.longitude),
          zoom: 17.0,*/
          target: LatLng(
              widget.order?.deliveryaddress.lat ?? currentLocation.latitude,
              widget.order?.deliveryaddress.lon ?? currentLocation.longitude),
          zoom: 17.0,
        ),
        onMapCreated: (controller) {
          _mapController = controller;
          //addMarker('test', currentLocation);
          addMarker(
              'test',
              /*LatLng(latitude ?? currentLocation.latitude,
                  longitude ?? currentLocation.longitude));*/
              LatLng(
                  widget.order?.deliveryaddress.lat ?? currentLocation.latitude,
                  widget.order?.deliveryaddress.lon ??
                      currentLocation.longitude));
        },
        markers: _markers.values.toSet(),
      ),
    );
  }

  addMarker(String id, LatLng location) {
    var marker = Marker(
      markerId: MarkerId(id),
      position: location,
      icon: BitmapDescriptor.defaultMarker,
    );

    _markers[id] = marker;
    setState(() {});
  }
}
