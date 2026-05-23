import 'package:barikafoods/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';

import '../../models/food.dart';
import 'foodtile.dart';
import '../openingpage/jokes.dart';

class Foodslist extends StatefulWidget {
  const Foodslist({Key? key}) : super(key: key);

  @override
  _FoodslistState createState() => _FoodslistState();
}

class _FoodslistState extends State<Foodslist> {
  @override
  Widget build(BuildContext context) {
    final foods = Provider.of<Iterable<Food>?>(context);
    List<Food>? foodList = foods?.toList();
    foodList?.shuffle();
    //foods?.toList().shuffle();
    //print(foods?.docs);
    /*for (var item in foods!.docs) {
      print(item.data());
    }*/
    /*if (foods != null) {
      for (var item in foods) {
        print(item.name);
        print(item.additional);
        print(item.price);
      }
    } else {
      print('No data streamed');
    }*/
    /*if (foods != null) {
      foods.forEach((food) {
        print(food.name + ' ' + food.additional + ' ' + '${food.price}');
      });
    }*/
    /*if (foods != null) {
      return Scaffold(
        body: ListView.builder(
          itemCount: foods!.length,
          itemBuilder: (context, index) {
            //print(index);
            return Foodtile(food: foods.elementAt(index));
          },
        ),
      );
    }*/

    return Scaffold(
      backgroundColor: kmBackground,
      body: Padding(
        padding: EdgeInsets.fromLTRB(25, 0, 25, 0),
        child: ListView.builder(
          //itemCount: foods?.length ?? 0,
          itemCount: foodList?.length ?? 0,
          itemBuilder: (context, index) {
            //print(index);
            //return Foodtile(food: foods!.elementAt(index));
            return Foodtile(food: foodList!.elementAt(index));
          },
        ),
      ),
    );

    /*return Container(
      child: ListView.builder(
          itemCount: foods?.length ?? 0,
          itemBuilder: (context, index) {
            return Foodtile(food: foods!.elementAt(index));
          }),
    );*/
  }
}
