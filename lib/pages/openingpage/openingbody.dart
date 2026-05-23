import 'package:barikafoods/constants/colors.dart';
import 'package:barikafoods/pages/openingpage/categorieslist.dart';
import 'package:barikafoods/pages/openingpage/hiandsearch.dart';
import 'package:barikafoods/pages/openingpage/quickcategories.dart';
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

import '../../widgets/customappbar.dart';
import '../restaurantinfo.dart';
import 'jokes.dart';
import 'madpartners.dart';

class Openingbody extends StatelessWidget {
  const Openingbody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Define a list of items with names and image paths
    List<Item> items = [
      Item(name: 'Pizza', imagePath: 'assets/pizzacategory.png'),
      Item(name: 'Fashion', imagePath: 'assets/fashioncategory.png'),
      Item(name: 'Tech', imagePath: 'assets/techcategory.jpeg'),
      Item(name: 'Promos', imagePath: 'assets/pizzacategory.png'),
    ];

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 10,
            ),
            Hiandsearch(),
            //Jokes(2),
            //const Restaurantinfo(),
            /*SizedBox(
              height: 20,
            ),*/
            //Quickcategories(),
            SizedBox(
              height: 40,
            ),
            Categorieslist(),
            //Jokes(1),
            /*SizedBox(
              height: 25,
            ),*/
            /*Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: 25,
                ),
                Text(
                  'Mad Partners',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
              ],
            ),*/
            /*SizedBox(
              height: 15,
            ),*/
            //ContainerListWidget(),
            //Categorieslist(),
            //ContainerList(),
            //Expanded(child: Madpartners())
          ],
        ),
      ),
    );
  }
}

class Item {
  final String name;
  final String imagePath;

  Item({required this.name, required this.imagePath});
}

class ContainerItem extends StatelessWidget {
  final int index;
  final String name;
  final String imagePath;

  const ContainerItem({
    Key? key,
    required this.index,
    required this.name,
    required this.imagePath,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/home');
      },
      child: Container(
        child: Column(
          children: [
            Container(
              width: 180,
              height: 240,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12.0),
                child: Image.asset(
                  imagePath,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 8.0),
            Text(
              name,
              style: TextStyle(
                fontSize: 14.0,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Scrll extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyAnimatedColumnPage(),
    );
  }
}

class MyAnimatedColumnPage extends StatefulWidget {
  @override
  _MyAnimatedColumnPageState createState() => _MyAnimatedColumnPageState();
}

class _MyAnimatedColumnPageState extends State<MyAnimatedColumnPage> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Animated Column Example'),
      ),
      body: Center(
        child: GestureDetector(
          onTap: () {
            setState(() {
              isExpanded = !isExpanded;
            });
          },
          child: AnimatedContainer(
            duration: Duration(seconds: 1),
            curve: Curves.fastOutSlowIn,
            height: isExpanded ? 200.0 : 50.0,
            width: 150.0,
            color: Colors.blue,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Animated Column',
                  style: TextStyle(color: Colors.white),
                ),
                if (isExpanded)
                  SizedBox(
                    height: 20.0,
                  ),
                if (isExpanded)
                  Text(
                    'Additional Content',
                    style: TextStyle(color: Colors.white),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
































/*
Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: 25,
                ),
                Text(
                  'Mad Deals',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            //
            Container(
              height: 200,
              width: 380,
              decoration: BoxDecoration(
                color: kPrimaryColor,
                borderRadius:
                    BorderRadius.circular(20.0), // Adjust the radius as needed
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20.0),
                child: Image.asset(
                  'assets/p1.jpeg',
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: 25,
                ),
                Text(
                  'Mad Fashion',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            //
            Container(
              height: 200,
              width: 380,
              decoration: BoxDecoration(
                  color: kPrimaryColor,
                  borderRadius: BorderRadius.all(Radius.circular(20))),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  'assets/p2.jpeg',
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Jokes(3),
            SizedBox(
              height: 10,
            ),
*/