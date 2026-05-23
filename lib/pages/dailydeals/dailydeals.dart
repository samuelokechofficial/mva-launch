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

class Dailydeal extends StatefulWidget {
  const Dailydeal({Key? key}) : super(key: key);

  @override
  _DailydealState createState() => _DailydealState();
}

class _DailydealState extends State<Dailydeal> {
  final List<String> imagePaths = [
    'assets/13.png',
    'assets/14.png',
    'assets/16.gif',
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
            bottom: 0,
            left: 290,
            right: 0,
            child: Center(
              child: GestureDetector(
                //onTap: () => {Navigator.pushNamed(context, '/home')},
                onTap: () => {Navigator.pushNamed(context, '/opening')},
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.yellow,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40.0), // Top left corner
                      topRight: Radius.circular(40.0), // Top right corner
                      bottomLeft: Radius.circular(40.0), // Bottom left corner
                      bottomRight: Radius.circular(0.0), // Bottom right corner
                    ),
                    //shape: BoxShape.circle
                  ),
                  /*child: Text(
                    'Get Started',
                    style: TextStyle(fontSize: 20, color: Colors.black),
                  ),*/
                  child: Icon(
                    Icons.arrow_forward_rounded,
                    size: 40,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 40,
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
