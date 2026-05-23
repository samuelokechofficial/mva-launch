import 'dart:math';

import 'package:barikafoods/constants/colors.dart';
import 'package:barikafoods/pages/buypage/otherbuypage.dart';
import 'package:barikafoods/pages/categorylist.dart';
import 'package:barikafoods/pages/home/otherslist.dart';
import 'package:barikafoods/pages/restaurantinfo.dart';
import 'package:barikafoods/services/database.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:barikafoods/widgets/customappbar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import 'package:geolocator/geolocator.dart';
import 'package:barikafoods/services/mainservice.dart';

class Favorites extends StatefulWidget {
  const Favorites({Key? key}) : super(key: key);

  @override
  _FavoritesState createState() => _FavoritesState();
}

class _FavoritesState extends State<Favorites> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: kPrimaryColor,
      body: Column(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              padding: EdgeInsets.fromLTRB(20, 30, 20, 30),
              height: 130,
              decoration: BoxDecoration(
                color: kPrimaryColor,
              ),
              child: Row(
                //mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: kBackground),
                    child: Icon(Icons.arrow_back_ios_outlined),
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    'Favorites',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ),
          ),
          SizedBox(
            height: 30,
          ),
          Expanded(
            child: SingleChildScrollView(
              //child: Otherslist(),
              child: Favoriteslist(),
            ),
          )
          /*SingleChildScrollView(
            child: Favoriteslist(),
          )*/
        ],
      ),
    );
  }
}

class Favoriteslist extends StatefulWidget {
  const Favoriteslist({Key? key}) : super(key: key);

  @override
  State<Favoriteslist> createState() => _FavoriteslistState();
}

class _FavoriteslistState extends State<Favoriteslist> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<QuerySnapshot>(
      future: FirebaseFirestore.instance
          .collection('users')
          //.collection('posts')
          .doc(userId)
          .collection('favorites')
          //.where(categoryType, isEqualTo: categoryVal)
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
            imagePath: doc['picture'] ?? '',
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

        return Wrap(
          spacing: 4.0,
          runSpacing: 8.0,
          alignment: WrapAlignment.start,
          children: items
              .asMap()
              .entries
              .map(
                (entry) => ContainerItem(
                  index: entry.key,
                  name: entry.value.name,
                  imagePath: entry.value.imagePath.isNotEmpty
                      ? entry.value.imagePath[0]
                      : '',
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
        );
        /*return Wrap(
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
        );*/
      },
    );
  }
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
  }) : super(key: key);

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
        //gotopage(context, Otherbuypage(food: food));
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
                crossAxisAlignment: CrossAxisAlignment.start,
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
                  Text(
                    this.additional,
                    style: TextStyle(
                      fontSize: 12.0,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.start,
                  ),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.all(5),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 0,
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
                        Icon(Icons.favorite_outline)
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
}
