import 'dart:math';

import 'package:barikafoods/constants/colors.dart';
import 'package:barikafoods/models/food.dart';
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
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

import '../../widgets/customappbar.dart';
import '../buypage/buypage.dart';
import '../buypage/otherbuypage.dart';
import '../restaurantinfo.dart';

/*class Otherslist extends StatelessWidget {
  const Otherslist({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Define a list of items with names and image paths
    List<Item> items = [
      Item(name: 'Pizza', imagePath: 'assets/pizzacategory.png'),
      Item(name: 'Fashion', imagePath: 'assets/fashioncategory.png'),
      Item(name: 'Tech', imagePath: 'assets/techcategory.jpeg'),
      Item(name: 'Promos', imagePath: 'assets/pizzacategory.png'),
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
    );
  }
}*/

class Otherslist extends StatelessWidget {
  const Otherslist({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final foods = Provider.of<Iterable<Food>?>(context);
    List<Food>? foodList = foods?.toList();
    foodList?.shuffle();
    return FutureBuilder<QuerySnapshot>(
      future: FirebaseFirestore.instance
          .collection('posts')
          .where(categoryType, isEqualTo: categoryVal)
          .get(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        }

        if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        }

        List<Item> items = snapshot.data!.docs.map((doc) {
          return Item(
            name: doc['itemname'],
            imagePath: doc['picture'],
            id: doc['postid'],
            additional: doc['additional'],
            price: doc['price'],
            description: doc['description'],
            pictures: doc['picture'],
            category: doc['category'],
            discount: doc['discount'],
            authorid: doc['authorid'],
            authorname: doc['authorname'],
            authorpicture: doc['authorpicture'],
          );
        }).toList();

        items.shuffle(Random());

        /* return Wrap(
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
                  //imagePath: entry.value.imagePath,
                  id: entry.value.id,
                  additional: entry.value.additional,
                  price: entry.value.price,
                  description: entry.value.description,
                  pictures: entry.value.pictures,
                  category: entry.value.category,
                  discount: entry.value.discount,
                  authorid: entry.value.authorid,
                  authorname: entry.value.authorname,
                  authorpicture: entry.value.authorpicture,
                ),
              )
              .toList(),
        );*/
        return Wrap(
          spacing: 4.0,
          runSpacing: 8.0,
          children: foodList?.asMap().entries.map((entry) {
                /*foods?.toList().asMap().entries.map((entry) {*/
                int foodIndex = entry.key;
                Food food = entry.value;

                return ContainerItem(
                  index: foodIndex,
                  name: food.name,
                  food: food,
                  imagePath: food.pictures.isNotEmpty ? food.pictures[0] : '',
                  id: food.id,
                  additional: food.additional,
                  price: food.price,
                  description: food.description,
                  pictures: food.pictures,
                  category: food.category,
                  discount: food.discount,
                  authorid: food.authorid,
                  authorname: food.authorname,
                  authorpicture: food.authorpicture,
                );
              })?.toList() ??
              [], // If foods is null, use an empty list as children
        );
      },
    );
  }
}

class Item {
  final String name;
  //final String imagePath;
  final List imagePath;
  final String id;
  final String additional;
  final int price;
  final List pictures;
  final String description;
  final String category;
  final int discount;
  final String authorname;
  final String authorid;
  final String authorpicture;

  Item({
    required this.name,
    required this.imagePath,
    required this.id,
    required this.additional,
    required this.price,
    required this.pictures,
    required this.description,
    required this.category,
    required this.discount,
    required this.authorname,
    required this.authorid,
    required this.authorpicture,
  });
}

class ContainerItem extends StatelessWidget {
  final int index;
  final String name;
  final String imagePath;
  final String id;
  final String additional;
  final int price;
  final List pictures;
  final String description;
  final String category;
  final int discount;
  final String authorname;
  final String authorid;
  final String authorpicture;
  final Food food;

  const ContainerItem({
    Key? key,
    required this.index,
    required this.name,
    required this.imagePath,
    required this.id,
    required this.additional,
    required this.price,
    required this.pictures,
    required this.description,
    required this.category,
    required this.discount,
    required this.authorname,
    required this.authorid,
    required this.authorpicture,
    required this.food,
  }) : super(key: key);

  addToFavorites() async {
    Firebase.initializeApp();
    dynamic itemData = {
      'id': this.id,
      'itemname': this.name,
      'additional': this.additional,
      'price': this.price,
      'picture': this.pictures,
      'description': this.description,
      'quantity': 1,
      'totalprice': this.price,
      'seller': this.authorid,
      'category': this.category,
      'discount': this.discount
    };
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .collection('favorites')
          .doc(this.id)
          .set({
        'itemname': this.name,
        'picture': this.pictures,
        'postid': this.id,
        'additional': this.additional,
        'price': this.price,
        'description': this.description,
        'category': this.category,
        'discount': this.discount,
        'authorid': this.authorid,
        'authorname': this.authorname,
        'authorpicture': this.authorpicture
      });
      getFavorites();
      print('Added to favorites');
    } catch (err) {
      print(food.id);
      print('Error adding to favorites: $err');
    }
  }

  //

  @override
  Widget build(BuildContext context) {
    final String id;
    final String name;
    final String additional;
    final int price;
    final List pictures;
    final String description;
    final String category;
    final int discount;
    final String authorname;
    final String authorid;
    final String authorpicture;
    dynamic otheritem = {
      'id': this.id,
      'itemname': this.name,
      'additional': this.additional,
      'price': this.price,
      'picture': this.pictures,
      'description': this.description,
      'category': this.category,
      'discount': this.discount,
      'authorname': this.authorname,
      'authorid': this.authorid,
      'authorpicture': this.authorpicture
    };
    return GestureDetector(
      onTap: () {
        /*Navigator.of(context)
            .push(MaterialPageRoute(builder: (context) => Buypage(food: food)));*/
        /*Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => Otherbuypage(food: food)));*/
        gotopage(context, Otherbuypage(food: food));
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
                    height: 120,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.0),
                      /*child: CircleAvatar(
                        backgroundImage: NetworkImage(imagePath),
                        backgroundColor: kPrimaryColor,
                        radius: 50,
                      ),*/
                      child: Image(
                        image: NetworkImage(imagePath),
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      /*child: Image.asset(
                        imagePath,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),*/
                    ),
                  ),
                  SizedBox(height: 8.0),
                  Text(
                    this.name,
                    softWrap: true,
                    style: TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.start,
                  ),
                  Container(
                    padding: EdgeInsets.fromLTRB(20, 0, 0, 0),
                    child: Row(
                      children: [
                        Text(
                          this.additional,
                          style: TextStyle(
                            fontSize: 12.0,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.start,
                        ),
                      ],
                    ),
                  ),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.all(5),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          'UGX ' + this.price.toString(),
                          style: TextStyle(
                            fontSize: 18.0,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.start,
                        ),
                        Spacer(),
                        /*GestureDetector(
                            onTap: () {
                              addToFavorites();
                            },
                            child: checkIfFavorite(this.id))*/
                      ],
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: 8.0),
          ],
        ),
      ),
    );
  }

  Icon checkIfFavorite(String id) {
    if (myFavorites.contains(id)) {
      return Icon(
        Icons.favorite,
        color: kPrimaryColor,
      );
    } else {
      return Icon(Icons.favorite_outline);
    }
  }
}

class Otheritem {
  final String id;
  final String name;
  final String additional;
  final int price;
  final List pictures;
  final String description;
  final String category;
  final int discount;
  final String authorname;
  final String authorid;
  final String authorpicture;

  Otheritem(
      {required this.id,
      required this.name,
      required this.additional,
      required this.price,
      required this.pictures,
      required this.description,
      required this.category,
      required this.discount,
      required this.authorid,
      required this.authorname,
      required this.authorpicture});
}
