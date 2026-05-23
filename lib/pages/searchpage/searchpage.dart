import 'package:flutter/material.dart';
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
import '../home/foodslist.dart';
import '../home/foodtile.dart';
import '../home/otherslist.dart';

class SearchApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SearchPage(),
    );
  }
}

class SearchPage extends StatefulWidget {
  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  TextEditingController _searchController = TextEditingController();
  List<String> items = [
    /*'Pizza',
    'Phones',
    'Veggie',
    'Tecno',
    'Infinix',
    'Fashion',*/
    // Add more items as needed
    'Tv',
    'Phones',
    'Fridge',
    'Ovens',
    'kitchen',
    'Lamp',
  ];
  List<String> filteredItems = [];

  @override
  void initState() {
    super.initState();
    filteredItems.addAll(items);
  }

  void filterSearchResults(String query) {
    List<String> searchResults = items
        .where((item) => item.toLowerCase().contains(query.toLowerCase()))
        .toList();
    setState(() {
      filteredItems = searchResults;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      body: Column(
        children: [
          SizedBox(
            height: 25,
          ),
          Padding(
              padding: const EdgeInsets.all(0.0),
              child: Row(
                children: [
                  SizedBox(
                    width: 20,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/opening');
                    },
                    child: Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: kPrimaryColor, // Use your kPrimaryColor here
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_outlined,
                        color: kwhite,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextField(
                        controller: _searchController,
                        onChanged: (query) {
                          filterSearchResults(query);
                        },
                        decoration: InputDecoration(
                          labelText: 'Search',
                          hintText: 'Search for items...',
                          labelStyle: TextStyle(
                            color: Colors.black,
                          ),
                          prefixIcon: Icon(
                            Icons.search,
                            color: Color.fromARGB(255, 142, 142, 142),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              )),
          Expanded(
            child: ListView.builder(
              itemCount: filteredItems.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(filteredItems[index]),
                  // Add more details as needed
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
