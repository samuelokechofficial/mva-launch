import 'package:geolocator/geolocator.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Userservice {
  String uid = '';
  String area = '';
  String fall = 'category';
  String category = 'fastfoods';
  double latitude = 0.0;
  double longitude = 0.0;
}
