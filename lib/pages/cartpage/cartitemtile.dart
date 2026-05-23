import 'package:barikafoods/constants/colors.dart';
import 'package:barikafoods/models/food.dart';
import 'package:barikafoods/pages/buypage/buypage.dart';
import 'package:barikafoods/services/mainservice.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'cartlist.dart';

class Cartitemtile extends StatefulWidget {
  //const Cartitemtile({Key? key}) : super(key: key);
  final Cartfood food;
  Cartitemtile({required this.food});

  @override
  State<Cartitemtile> createState() => _CartitemtileState();
}

class _CartitemtileState extends State<Cartitemtile> {
  //function to add the quantity of the iten onn the database
  void addQuantity() async {
    Firebase.initializeApp();
    int newQuantity = widget.food.quantity + 1;
    int newTotalPrice = (widget.food.totalprice * 1) + (widget.food.price * 1);
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .collection('cart')
          .doc(widget.food.id)
          .update({'quantity': newQuantity, 'totalprice': newTotalPrice});
      await getCartItemNumberAndTotalCost();
      setState(() {
        getCartItemNumberAndTotalCost();
      });
    } catch (err) {
      print('failed to increase the quantity');
    }
  }

  //function to reduce the quantity of the item on the database
  void reduceQuantity() async {
    Firebase.initializeApp();
    if (widget.food.quantity <= 1) {
      deleteFromCart();
    } else {
      Firebase.initializeApp();
      int newQuantity = widget.food.quantity - 1;
      int newTotalPrice =
          (widget.food.totalprice * 1) - (widget.food.price * 1);
      try {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .collection('cart')
            .doc(widget.food.id)
            .update({'quantity': newQuantity, 'totalprice': newTotalPrice});
        await getCartItemNumberAndTotalCost();
        setState(() {
          getCartItemNumberAndTotalCost();
        });
      } catch (err) {
        print('failed to decrease the quantity');
      }
    }
  }

  //function to delete the item from the cart
  void deleteFromCart() async {
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .collection('cart')
          .doc(widget.food.id)
          .delete();
      getCartItemNumberAndTotalCost();
      setState(() {
        //getCartItemNumberAndTotalCost();
      });
    } catch (err) {
      print('Failed to delete the item from the cart');
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        //Navigator.pushNamed(context, '/buy');
      },
      child: Container(
        margin: EdgeInsets.fromLTRB(0, 10, 0, 10),
        padding: EdgeInsets.all(8),
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: Colors.white,
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(widget.food.picture.elementAt(0)),
              backgroundColor: kPrimaryColor,
              radius: 50,
            ),
            SizedBox(
              width: 20,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.food.itemname,
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.black),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  'UGX ${widget.food.price}',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontSize: 18),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  '${widget.food.totalprice}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: kPrimaryColor,
                  ),
                ),
              ],
            ),
            Spacer(),
            Container(
              padding: EdgeInsets.all(2),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () {
                      addQuantity();
                    },
                    child: Icon(
                      Icons.add_circle_rounded,
                      color: kPrimaryColor,
                    ),
                  ),
                  Text(
                    '${widget.food.quantity}',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  GestureDetector(
                    onTap: () {
                      reduceQuantity();
                    },
                    child: Icon(
                      Icons.do_disturb_on_rounded,
                      color: kPrimaryColor,
                    ),
                  )
                ],
              ),
            )
            /*Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [Icon(Icons.navigate_next_sharp)],
            ),*/
          ],
        ),
      ),
    );
  }
}
