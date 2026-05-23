import 'package:barikafoods/services/orderservice.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../widgets/customappbar.dart';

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

class OngoingOrdersWidget extends StatefulWidget {
  final List<Order> ongoingOrders;

  OngoingOrdersWidget({required this.ongoingOrders});

  @override
  State<OngoingOrdersWidget> createState() => _OngoingOrdersWidgetState();
}

class _OngoingOrdersWidgetState extends State<OngoingOrdersWidget> {
  void goBack() async {
    try {
      Navigator.pop(context);
      //Navigator.pushNamed(context, '/home');
    } catch (err) {
      //
    }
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

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<QuerySnapshot>(
      future: FirebaseFirestore.instance
          .collection('orders')
          .where('buyerid', isEqualTo: userId)
          .get(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          //return CircularProgressIndicator();
          return Scaffold(
            backgroundColor: kmBackground,
          );
        }

        if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        }
        List<Theorder> items = snapshot.data!.docs.map((doc) {
          return Theorder(
            id: doc['id'],
            displayid: doc['displayid'],
            buyerid: doc['buyerid'],
            items: doc['items'],
            itemCount: doc['itemCount'],
            totalcost: doc['totalcost'],
            deliveryid: doc['deliveryid'],
          );
        }).toList();

        return Scaffold(
          backgroundColor: kmBackground,
          body: Padding(
              padding: EdgeInsets.only(
                  top: 10, //MediaQuery.of(context).padding.top + 25,
                  left: 0,
                  right: 0,
                  bottom: 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /*Text(
                'Ongoing Orders',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),*/
                  Customappbar(
                    //Icons.search_outlined /*arrow_back_ios_outlined*/,
                    Icons.arrow_back_ios_outlined, //delivery_dining_outlined,
                    /*const Icon(
                Icons.delivery_dining_outlined,
                size: 50,
              ) as IconData,*/
                    Icons.settings_outlined,
                    leftCallback: () async {
                      //search();
                      goBack();
                      //Navigator.pushNamed(context, '/cart');
                      //Navigator.pushNamed(context, '/orders');
                    },
                    rightCallback: () async {
                      setting();
                    },
                  ),
                  SizedBox(height: 10),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(25, 0, 25, 0),
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          return OrderCard(order: items[index]);
                        },
                      ),
                    ),
                  ),
                ],
              )),
        );
      },
    );
  }
}

class OrderCard extends StatefulWidget {
  final Theorder order;

  OrderCard({required this.order});

  @override
  State<OrderCard> createState() => _OrderCardState();
}

class _OrderCardState extends State<OrderCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        //title: Text('Order #${order.displayid}'),
        title: Text('Order #${widget.order.displayid}'),
        //title: Text('Order'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Text('Items: ${order.items.join(', ')}'),
            Text('Items: ${widget.order.items.length}'),
            Text(
                'Total: ${madcurrency} ${widget.order.totalcost.toStringAsFixed(2)}'),
            // Assuming deliveryaddress is a Deladress instance
            Text(
                'Delivery Address: ${widget.order.deliveryaddress.recieverphone}'),
          ],
        ),
        trailing: ElevatedButton(
          onPressed: () {
            /*Navigator.of(context)
            .push(MaterialPageRoute(builder: (context) => Buypage(food: food)));*/
            Navigator.pushNamed(context, '/mymap');
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: kPrimaryColor,
          ),
          child: Text(
            'Track',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}

class Order {
  final int orderNumber;
  final String items;
  final double totalAmount;
  final String deliveryAddress;

  Order({
    required this.orderNumber,
    required this.items,
    required this.totalAmount,
    required this.deliveryAddress,
  });
}










/*

return Scaffold(
      backgroundColor: kmBackground,
      body: Padding(
          padding: EdgeInsets.only(
              top: 10, //MediaQuery.of(context).padding.top + 25,
              left: 0,
              right: 0,
              bottom: 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /*Text(
                'Ongoing Orders',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),*/
              Customappbar(
                //Icons.search_outlined /*arrow_back_ios_outlined*/,
                Icons.arrow_back_ios_outlined, //delivery_dining_outlined,
                /*const Icon(
                Icons.delivery_dining_outlined,
                size: 50,
              ) as IconData,*/
                Icons.settings_outlined,
                leftCallback: () async {
                  //search();
                  goBack();
                  //Navigator.pushNamed(context, '/cart');
                  //Navigator.pushNamed(context, '/orders');
                },
                rightCallback: () async {
                  setting();
                },
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.fromLTRB(25, 0, 25, 0),
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: widget.ongoingOrders.length,
                  itemBuilder: (context, index) {
                    return OrderCard(order: widget.ongoingOrders[index]);
                  },
                ),
              ),
            ],
          )),
    );

*/
