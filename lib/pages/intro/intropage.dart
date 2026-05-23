import 'package:barikafoods/constants/colors.dart';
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

import 'package:barikafoods/constants/colors.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({Key? key}) : super(key: key);

  @override
  _IntroPageState createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  final List<String> imagePaths = [
    //'assets/ss1.png',
    //'assets/ss2.png',
    //'assets/ss.png',
    // Add more image paths as needed
  ];

  late PageController _pageController;
  double currentPage = 0.0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _pageController.addListener(() {
      setState(() {
        currentPage = _pageController.page!;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: imagePaths.length,
            itemBuilder: (context, index) {
              return Image.asset(
                imagePaths[index],
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              );
            },
          ),
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Center(
              child: ElevatedButton(
                onPressed: () {
                  // Add the functionality you want when the button is pressed
                  Navigator.pushNamed(context, '/login');
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40.0),
                  ),
                  primary: kPrimaryColor,
                ),
                child: Text(
                  'Get Started',
                  style: TextStyle(fontSize: 20, color: Colors.black),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 120,
            left: 0,
            right: 0,
            child: DotsIndicator(
              dotsCount: imagePaths.length,
              position: currentPage,
              decorator: DotsDecorator(
                color: Colors.grey, // Inactive dot color
                activeColor: kPrimaryColor, // Active dot color
                spacing: EdgeInsets.all(5),
                size: Size(10, 10),
                activeSize: Size(15, 15),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
