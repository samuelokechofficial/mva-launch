import 'package:firebase_core/firebase_core.dart';
import 'package:geolocator/geolocator.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AreaService {
  Future<String?> getLocation() async {
    LocationPermission permission;
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        //we'll find a way of telling the user to give us access to the ltion
        //permission = await Geolocator.requestPermission(); //to ask again
      }
    }
    if (permission == LocationPermission.deniedForever) {
      //we'll find a way of telling the user to give us access to the ltion
      //permission = await Geolocator.requestPermission(); //to ask again
    }
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    if (position != null) {
      await Firebase.initializeApp();
      QuerySnapshot snapshot =
          await FirebaseFirestore.instance.collection('locations').get();
      snapshot.docs.forEach((doc) async {
        double latstart = doc['minlat'];
        double latend = doc['maxlat'];
        double lonstart = doc['minlon'];
        double lonend = doc['maxlon'];
        if (position.latitude >= latstart &&
            position.latitude <= latend &&
            position.longitude >= lonstart &&
            position.longitude <= lonend) {
          print(doc['name']);
          return doc['name'];
        }
      });
    }
  }
}

String testArea = 'Kampala';

testGetLocation() async {
  LocationPermission permission;
  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      //we'll find a way of telling the user to give us access to the ltion
      //permission = await Geolocator.requestPermission(); //to ask again
    }
  }
  if (permission == LocationPermission.deniedForever) {
    //we'll find a way of telling the user to give us access to the ltion
    //permission = await Geolocator.requestPermission(); //to ask again
  }
  Position position = await Geolocator.getCurrentPosition(
    desiredAccuracy: LocationAccuracy.high,
  );

  if (position != null) {
    await Firebase.initializeApp();
    QuerySnapshot snapshot =
        await FirebaseFirestore.instance.collection('locations').get();
    snapshot.docs.forEach((doc) async {
      double latstart = doc['minlat'];
      double latend = doc['maxlat'];
      double lonstart = doc['minlon'];
      double lonend = doc['maxlon'];
      if (position.latitude >= latstart &&
          position.latitude <= latend &&
          position.longitude >= lonstart &&
          position.longitude <= lonend) {
        print(doc['name']);
        testArea = doc['name'];
        //return doc['name'];
      }
    });
  }
}
