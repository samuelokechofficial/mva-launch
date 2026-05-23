import 'package:barikafoods/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';

import '../../models/food.dart';
import 'cartitemtile.dart';

class Cartlist extends StatefulWidget {
  const Cartlist({Key? key}) : super(key: key);

  @override
  _CartlistState createState() => _CartlistState();
}

class _CartlistState extends State<Cartlist> {
  @override
  Widget build(BuildContext context) {
    final foods = Provider.of<Iterable<Cartfood>?>(context);
    return Scaffold(
      backgroundColor: kmBackground,
      body: Padding(
        padding: EdgeInsets.fromLTRB(25, 0, 25, 0),
        child: ListView.builder(
          itemCount: foods?.length ?? 0,
          itemBuilder: (context, index) {
            //print(index);
            return Cartitemtile(food: foods!.elementAt(index));
          },
        ),
      ),
    );
  }
}
