import 'dart:math';

import 'package:barikafoods/constants/colors.dart';
import 'package:barikafoods/pages/home/homepage.dart';
import 'package:barikafoods/pages/openingpage/categorieslist.dart';
import 'package:barikafoods/pages/openingpage/hiandsearch.dart';
import 'package:barikafoods/pages/openingpage/quickcategories.dart';
import 'package:barikafoods/pages/termspage/termspage.dart';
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

class Categorieslist extends StatelessWidget {
  const Categorieslist({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Define a list of items with names and image paths
    /*List<Item> items = [
      Item(
          name: 'foods',
          imagePath: 'assets/pizzacategory.png',
          fall: 'subcategories',
          value: 'pizza'),
      Item(
          name: 'fashion',
          imagePath: 'assets/fashioncategory.png',
          fall: 'categories',
          value: 'fashion'),
      Item(
          name: 'tech',
          imagePath: 'assets/techcategory.jpeg',
          fall: 'categories',
          value: 'electronics'),
      Item(
          name: 'foods',
          imagePath: 'assets/pizzacategory.png',
          fall: 'categories',
          value: 'food'),
    ];
    return Wrap(
      spacing: 4.0,
      runSpacing: 8.0,
      children: items
          .asMap()
          .entries
          .map(
            (entry) => ContainerItem(
              index: entry.key,
              name: entry.value.name,
              imagePath: entry.value.imagePath,
            ),
          )
          .toList(),
    );*/
    return FutureBuilder<QuerySnapshot>(
      future: FirebaseFirestore.instance.collection('mvacategories').get(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        }

        if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        }

        List<Item> items = snapshot.data!.docs.map((doc) {
          return Item(
              name: doc['name'],
              imagePath: doc['picture'],
              fall: doc['fall'],
              value: doc['value'],
              fallsub: doc['fallsub'],
              title: doc['title'],
              collection: doc['collection']);
        }).toList();

        items.shuffle(Random());

        return Wrap(
          spacing: 4.0,
          runSpacing: 8.0,
          children: items
              .asMap()
              .entries
              .map(
                (entry) => ContainerItem(
                    index: entry.key,
                    name: entry.value.name,
                    imagePath: entry.value.imagePath[0],
                    fall: entry.value.fall,
                    value: entry.value.value,
                    fallsub: entry.value.fallsub,
                    title: entry.value.title,
                    collection: entry.value.collection
                    //imagePath: entry.value.imagePath,
                    ),
              )
              .toList(),
        );
      },
    );
  }
}

/*void gotopage(context, Widget page) {
  Navigator.push(
    context,
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) {
        return page; // Replace with your actual home page widget
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0); // Adjust as needed
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        var tween =
            Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

        var offsetAnimation = animation.drive(tween);

        return SlideTransition(
          position: offsetAnimation,
          child: child,
        );
      },
    ),
  );
}*/

class Item {
  final String name;
  //final String imagePath;
  final List imagePath;
  final String fall;
  final String value;
  final String fallsub;
  final String title;
  final String collection;

  Item(
      {required this.name,
      required this.imagePath,
      required this.fall,
      required this.value,
      required this.fallsub,
      required this.title,
      required this.collection});
}

class ContainerItem extends StatefulWidget {
  final int index;
  final String name;
  final String imagePath;
  final String fall;
  final String value;
  final String fallsub;
  final String title;
  final String collection;

  const ContainerItem(
      {Key? key,
      required this.index,
      required this.name,
      required this.imagePath,
      required this.fall,
      required this.value,
      required this.fallsub,
      required this.collection,
      required this.title})
      : super(key: key);

  @override
  State<ContainerItem> createState() => _ContainerItemState();
}

class _ContainerItemState extends State<ContainerItem> {
  String capitalize(String text) {
    return text.isEmpty ? text : "${text[0].toUpperCase()}${text.substring(1)}";
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        if (widget.collection == 'uhomeinventory') {
          //categoryType = 'category';
          //categoryVal = 'foods';
          categoryValsub = widget.fallsub;
          categoryType = widget.fall;
          categoryVal = widget.name;
          maincollection = widget.collection;
          await getCategorySubCategories(widget.name);
          setState(() {
            categoryValsub = widget.fallsub;
            categoryType = widget.fall;
            categoryVal = widget.name;
            uhomecat = widget.title;
            maincollection = widget.collection;
            //categoryType = 'category';
            //categoryVal = 'foods';
          });
          //Navigator.pushNamed(context, '/home');
          gotopage(context, Homepage());
          maincollection = widget.collection;
          setState(() {
            maincollection = widget.collection;
          });
        } else {
          //categoryType = 'category';
          //categoryVal = 'foods';
          categoryValsub = widget.fallsub;
          categoryType = widget.fall;
          categoryVal = widget.name;
          maincollection = widget.collection;
          await getCategorySubCategories(widget.name);
          setState(() {
            categoryValsub = widget.fallsub;
            categoryType = widget.fall;
            categoryVal = widget.name;
            uhomecat = widget.title;
            maincollection = widget.collection;
            //categoryType = 'category';
            //categoryVal = 'foods';
          });
          //Navigator.pushNamed(context, '/home');
          gotopage(context, Homepage());
          maincollection = widget.collection;
          setState(() {
            maincollection = widget.collection;
          });
        }
        /*if (widget.name == 'pizza' || widget.name == 'food') {
          //categoryType = 'category';
          //categoryVal = 'foods';
          categoryValsub = widget.fallsub;
          categoryType = widget.fall;
          categoryVal = widget.name;
          await getCategorySubCategories(widget.name);
          setState(() {
            categoryValsub = widget.fallsub;
            categoryType = widget.fall;
            categoryVal = widget.name;
          });
          //Navigator.pushNamed(context, '/home');
          gotopage(context, Homepage());
        } else {
          //categoryType = 'category';
          //categoryVal = 'foods';
          categoryValsub = widget.fallsub;
          categoryType = widget.fall;
          categoryVal = widget.name;
          await getCategorySubCategories(widget.name);
          setState(() {
            categoryValsub = widget.fallsub;
            categoryType = widget.fall;
            categoryVal = widget.name;
            //categoryType = 'category';
            //categoryVal = 'foods';
          });
          //Navigator.pushNamed(context, '/home');
          gotopage(context, Homepage());
        }*/
      },
      child: Container(
        child: Column(
          children: [
            Container(
              width: 150,
              height: 240,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Column(
                children: [
                  Container(
                    width: 150,
                    height: 240,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.0),
                      child: Image(
                        image: NetworkImage(widget.imagePath),
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      /*child: Image.asset(
                  widget.imagePath,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                ),*/
                    ),
                  ),

                  //Spacer(),
                ],
              ),
            ),
            SizedBox(height: 8.0),
            Text(
              //widget.name,
              capitalize(widget.title),
              style: TextStyle(
                fontSize: 17.0,
                fontWeight: FontWeight.w700,
                color: Colors.black,
                //color: kwhite,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/*class ContainerItem extends StatefulWidget {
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
  State<ContainerItem> createState() => _ContainerItemState();
}

class _ContainerItemState extends State<ContainerItem> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() async {
          if (widget.name == 'Pizza' || widget.name == 'food') {
            categoryType = 'category';
            categoryVal = 'foods';
            await getCategorySubCategories(widget.name);
            Navigator.pushNamed(context, '/home');
          } else {
            categoryType = 'category';
            categoryVal = widget.name;
            await getCategorySubCategories(widget.name);
            Navigator.pushNamed(context, '/home');
          }
          //Navigator.pushNamed(context, '/home');
        });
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
                child: Image(
                        image: NetworkImage(imageP),
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                /*child: Image.asset(
                  widget.imagePath,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                ),*/
              ),
            ),
            SizedBox(height: 8.0),
            Text(
              widget.name.toUpperCase(),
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
}*/




































































































/*void main() {
  runApp(CategoriesList());
}

class CategoriesList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Horizontal List of Cards'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Expanded(
                child: HorizontalCardList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HorizontalCardList extends StatelessWidget {
  final List<String> items = [
    'Card 1',
    'Card 2',
    'Card 3',
    'Card 4',
    'Card 5',
    'Card 6',
    'Card 7',
    'Card 8',
    'Card 9',
    'Card 10',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.0),
      child: Wrap(
        spacing: 8.0,
        runSpacing: 8.0,
        children: List.generate(
          items.length,
          (index) => CardItem(items[index]),
        ),
      ),
    );
  }
}

class CardItem extends StatelessWidget {
  final String title;

  CardItem(this.title);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3.0,
      child: Container(
        padding: EdgeInsets.all(16.0),
        width: 120,
        height: 120,
        child: Center(
          child: Text(
            title,
            style: TextStyle(fontSize: 16.0),
          ),
        ),
      ),
    );
  }
}*/
