import 'package:barikafoods/pages/categorylist.dart';
import 'package:barikafoods/pages/restaurantinfo.dart';
import 'package:barikafoods/services/database.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:barikafoods/widgets/customappbar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import 'package:geolocator/geolocator.dart';
import 'package:barikafoods/services/mainservice.dart';

import '../../constants/colors.dart';
import '../../models/food.dart';
import 'foodslist.dart';
import 'foodtile.dart';
import 'otherslist.dart';

class Homepage extends StatefulWidget {
  var selected;

  @override
  _HomepageState createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  void checkForZeData() async {
    print(userId);
    print(rname);
    print(rphone);
  }

  void goback() async {
    //print('Button is working');
    try {
      /*if (rougeLocation != 'No foods here') {
        Navigator.pushNamed(context, '/restaurants');
      }*/
      Navigator.pushNamed(context, '/restaurants');
    } catch (e) {}
    ;
  }

  void setting() async {
    //print('Button is working');
    try {
      /*if (rougeLocation != 'No foods here') {
        Navigator.pushNamed(context, '/restaurants');
      }*/
      Navigator.pushNamed(context, '/settings');
    } catch (e) {}
    ;
  }

  void search() async {
    //print('Button is working');
    try {
      /*if (rougeLocation != 'No foods here') {
        Navigator.pushNamed(context, '/restaurants');
      }*/
      //Navigator.pushNamed(context, '/search');
    } catch (e) {}
    ;
  }

  var selected = 0;
  //List categories = ['all', 'pizza', 'meals', 'drinks', 'icecream', 'fruits'];
  List categories = [
    'all',
    'beef',
    'cheese',
    'drinks',
    'veggie',
    'pepperoni',
    'chicken'
  ];

  String capitalize(String text) {
    return text.isEmpty ? text : "${text[0].toUpperCase()}${text.substring(1)}";
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    checkForZeData();
    setState(() {
      //to change categories
      //categories = rougeLocationCategories;
      //categories = categories;
      categories = categorySubCategories;
    });
  }

  @override
  Widget build(BuildContext context) {
    final foods = Provider.of<Iterable<Food>?>(context);
    return StreamProvider<Iterable<Food>?>.value(
      value: DatabaseService().posts,
      initialData: null,
      child: Scaffold(
        backgroundColor: kmBackground,
        appBar: AppBar(
          iconTheme: IconThemeData(color: Colors.white),
          backgroundColor: kPrimaryColor,
        ),
        body: Column(
          children: [
            const Text(''),
            /*Customappbar(
              //Icons.search_outlined
              Icons.moped_outlined,
              Icons.settings_outlined,
              leftCallback: () async {
                //search();
                //Navigator.pushNamed(context, '/cart');
                Navigator.pushNamed(context, '/orders');
              },
              rightCallback: () async {
                setting();
              },
            ),*/
            /*Customlabeledappbar(
              Icons.moped_outlined,
              //Icons.settings_outlined,
              Icons.favorite_outline,
              //categoryVal,
              //capitalize(categoryVal),
              capitalize(uhomecat),
              leftCallback: () async {
                //search();
                //Navigator.pushNamed(context, '/cart');
                Navigator.pushNamed(context, '/orders');
              },
              rightCallback: () async {
                //setting();
                Navigator.pushNamed(context, '/favorites');
              },
            ),*/
            //const Restaurantinfo(),
            Categorylist(selected, (int index) {
              setState(() {
                selected = index;
                if (categories[selected] == 'all') {
                  categoryTypeSingle = 'usedperiod';
                  categoryValSingle = 'none';
                  setState(() {
                    //categoryType = 'category';
                    //categoryVal = 'foods';
                    categoryTypeSingle = 'usedperiod';
                    //categoryType = categoryType;
                    //categoryTypeSingle = categoryType;
                    //categoryVal = 'foods';
                    //categoryVal = categoryVal;
                    //categoryValSingle = categoryVal;
                    categoryValSingle = 'none';
                  });
                } else {
                  if (categories[selected] != 'all' ||
                      categories[selected] != 'discounts') {
                    //selected = index;
                    //categoryType = 'subcategory';
                    //categoryTypeSingle = 'additional';
                    categoryTypeSingle = categoryValsub;
                    //categoryVal = categories[selected];
                    categoryValSingle = categories[selected];
                    print(categoryVal);
                  } else {
                    if (categories[selected] != 'discounts') {
                      setState(() {
                        categoryTypeSingle = 'usedperiod';
                        //categoryType = categoryType;
                        //categoryTypeSingle = categoryType;
                        //categoryVal = 'foods';
                        //categoryVal = categoryVal;
                        //categoryValSingle = categoryVal;
                        categoryValSingle = 'none';
                      });
                    } else {
                      setState(() {
                        //categoryType = 'category';
                        //categoryType = 'subcategory';
                        categoryTypeSingle = 'usedperiod';
                        //categoryType = categoryType;
                        //categoryTypeSingle = categoryType;
                        //categoryVal = 'foods';
                        //categoryVal = categoryVal;
                        //categoryValSingle = categoryVal;
                        categoryValSingle = 'none';
                      });
                      print(categoryVal);
                    }
                  }
                }
                /*if (categories[selected] != 'all' ||
                    categories[selected] != 'discounts') {
                  //selected = index;
                  //categoryType = 'subcategory';
                  //categoryTypeSingle = 'additional';
                  categoryTypeSingle = categoryValsub;
                  //categoryVal = categories[selected];
                  categoryValSingle = categories[selected];
                  print(categoryVal);
                } else {
                  if (categories[selected] != 'discounts') {
                    setState(() {
                      categoryTypeSingle = 'usedperiod';
                      //categoryType = categoryType;
                      //categoryTypeSingle = categoryType;
                      //categoryVal = 'foods';
                      //categoryVal = categoryVal;
                      //categoryValSingle = categoryVal;
                      categoryValSingle = 'none';
                    });
                  } else {
                    setState(() {
                      //categoryType = 'category';
                      //categoryType = 'subcategory';
                      categoryTypeSingle = 'usedperiod';
                      //categoryType = categoryType;
                      //categoryTypeSingle = categoryType;
                      //categoryVal = 'foods';
                      //categoryVal = categoryVal;
                      //categoryValSingle = categoryVal;
                      categoryValSingle = 'none';
                    });
                    print(categoryVal);
                  }
                }*/
              });
            }, categories),
            //Expanded(child: Foodslist())
            //This GestureDetector is the up arrow button that takes you to more items
            /*GestureDetector(
              onTap: () {
                goback();
              },
              child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle, color: kPrimaryColor),
                  child: const Icon(Icons.arrow_upward_outlined)),
            ),
            const SizedBox(
              height: 20,
            ),*/
            //check() //this is the list of foods
            //Otherslist() //this is the list of other items
            checkIfFoodsOrNot() //This is a function to check if we're dealing with foods or not
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.pushNamed(context, '/cart');
          },
          backgroundColor: kPrimaryColor,
          child: const Icon(
            Icons.shopping_bag_outlined,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget check() {
    if (rougeLocation != 'No foods here') {
      return const Expanded(child: Foodslist());
    } else {
      return const Expanded(child: Foodslist());
      return Expanded(
          child: Container(
        padding: const EdgeInsets.fromLTRB(25, 50, 25, 0),
        child: const Text('No Foods In Your Location'),
      ));
    }
  }

  Widget checkIfFoodsOrNot() {
    if (maincollection == 'mvestates') {
      return check();
    } else {
      return Expanded(child: SingleChildScrollView(child: Otherslist()));
    }
  }
}
