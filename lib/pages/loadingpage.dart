import 'package:barikafoods/constants/colors.dart';
import 'package:barikafoods/services/database.dart';
import 'package:barikafoods/services/mainservice.dart';
import 'package:barikafoods/services/userservice.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:firebase_core/firebase_core.dart';
//import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Loadingpage extends StatefulWidget {
  const Loadingpage({Key? key}) : super(key: key);

  @override
  _LoadingpageState createState() => _LoadingpageState();
}

class _LoadingpageState extends State<Loadingpage> {
  String currentAppVersion = '1.0.0';
  /*void upload() async {
    await Firebase.initializeApp();
    try {
      await FirebaseFirestore.instance
          .collection('locations')
          .doc('Cairo')
          .set({'name': 'Cairo'});
      Navigator.pushNamed(context, '/home');
    } catch (err) {}
    ;
    dynamic data = FirebaseFirestore.instance.collection('locations');
    print(data);
  }*/
  late double latitude;
  late double longitude;

  void getUserArea() async {
    await Firebase.initializeApp();
    try {
      await Mainservice().getUserPosition();
      Navigator.pushNamed(context, '/login');
      //Navigator.pushNamed(context, '/intro');
    } catch (e) {}
  }

  void goToUpdatePage() async {
    try {
      Navigator.pushReplacementNamed(context, '/update');
    } catch (e) {}
  }

  void goHome() async {
    await Firebase.initializeApp();
    try {
      //await Mainservice().getUserPosition();
      //Navigator.pushReplacementNamed(context, '/home');
      //Navigator.pushReplacementNamed(context, '/intro');
      //Navigator.pushReplacementNamed(context, '/settings');
      Navigator.pushReplacementNamed(context, '/opening');
      //Navigator.pushReplacementNamed(context, '/daily');
      //Navigator.pushReplacementNamed(context, '/favorites');
      //Navigator.pushNamed(context, '/restaurants');
    } catch (e) {}
  }

  /*void getDataAndGoToHome() async {
    //Navigator.pushNamed(context, '/home');
    await Firebase.initializeApp();
    try {
      Navigator.pushNamed(context, '/home');
      //Navigator.pushNamed(context, '/restaurants');
    } catch (err) {}
  }*/

  @override
  void initState() {
    super.initState();
    //upload();
    //getDataAndGoToHome();
    //getUserArea();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    //await Firebase.initializeApp();
    //final _firebaseMessaging = FirebaseMessaging.instance;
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
    setState(() {
      latitude = position.latitude;
      longitude = position.longitude;
    });
    if (longitude != null) {
      await Firebase.initializeApp();
      //SharedPreferences.setMockInitialValues({});
      //SharedPreferences.
      SharedPreferences prefs = await SharedPreferences.getInstance();
      //Also get the firebase messageing instance
      final _firebaseMessaging = FirebaseMessaging.instance;
      await _firebaseMessaging.requestPermission();
      final fToken = await _firebaseMessaging!.getToken() ?? '';
      print('Token ${fToken}');
      //await prefs.clear();
      DocumentSnapshot versionSnapshot = await FirebaseFirestore.instance
          .collection('gulla')
          .doc('gulla')
          .get();
      final updateValue = versionSnapshot.data() ?? ['barikafoodsversion'];
      //final updateValue = '1.0.0';
      print(updateValue);
      if (updateValue == currentAppVersion) {
        goToUpdatePage();
      }
      try {
        if (await checkForUpDate() == currentAppVersion) {
          print('no update available');
        } else {
          print(await checkForUpDate());
          goToUpdatePage();
        }
      } catch (e) {
        print(e);
      }
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('locations')
          /*.where('latitude', isLessThan: latitude)
      .where('longitude', isGreaterThan: longitude)*/
          .get();
      snapshot.docs.forEach((doc) async {
        // Do something with the document
        double latstart = doc['minlat'];
        double latend = doc['maxlat'];
        double lonstart = doc['minlon'];
        double lonend = doc['maxlon'];
        if (latitude >= latstart &&
            latitude <= latend &&
            longitude >= lonstart &&
            longitude <= lonend) {
          //print(doc['name']);

          setState(() async {
            //rougeLocation = doc['name'];
            rougeLocation = 'Kampala';
            orderlat = latitude;
            orderlon = longitude;
            //currency = doc['currency'];
            currency = 'UGX';
            //prefs.setString('area', doc['name']);
            prefs.setString('area', 'Kampala');
          });
        }
      });
      String? token = 'notokenyet';
      token = await prefs.getString('token');
      String? id = await prefs.getString('id');
      String? username = await prefs.getString('name');
      String? phone = await prefs.getString('phone');
      if (id == null) {
        String tgIYD = await generateId();
        print(tgIYD);
        await getLocationCategories(rougeLocation);
        await getCartItemNumberAndTotalCost();
        await _firebaseMessaging.requestPermission();
        final fCMToken = await _firebaseMessaging.getToken();
        await prefs.setString('token', fCMToken!);
        rtoken = fCMToken!;
        print('Token ${fCMToken}');
        print('rToken ${rtoken}');
        getUserArea();
      } else {
        userId = id;
        rname = username!;
        rphone = phone!;
        rtoken = token ?? 'notokenyet';
        print('token ${rtoken}');
        await getLocationCategories(rougeLocation);
        await getCartItemNumberAndTotalCost();
        await getFavorites();
        goHome();
      }
      //goHome();
    }
    //_checkDataCollection();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: Stack(
        children: [
          Image.asset(
            //'assets/1.PNG',
            'assets/mvasplash.png',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Center(
            child: SpinKitThreeBounce(
              //color: Colors.white,
              color: kPrimaryColor,
              size: 50.0,
            ),
          )
        ],
      ),
      /*body: Center(
        child: SpinKitThreeBounce(
          color: Colors.white,
          size: 50.0,
        ),
      ),*/
    );
  }
}
