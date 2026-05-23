import 'package:barikafoods/constants/colors.dart';
import 'package:barikafoods/pages/openingpage/openingbody.dart';
import 'package:barikafoods/services/database.dart';
import 'package:barikafoods/services/mainservice.dart';
import 'package:barikafoods/services/userservice.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:dots_indicator/dots_indicator.dart';
//import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

class Openingpage extends StatefulWidget {
  const Openingpage({Key? key}) : super(key: key);

  @override
  _OpeningpageState createState() => _OpeningpageState();
}

class _OpeningpageState extends State<Openingpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      //backgroundColor: kPrimaryColor,
      body: Openingbody(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/cart');
        },
        backgroundColor: kPrimaryColor,
        child: const Icon(
          Icons.shopping_bag_outlined,
          //color: Colors.black,
          color: kwhite,
        ),
      ),
      //body: Scrll(),
    );
  }
}
