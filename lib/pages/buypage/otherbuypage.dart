import 'package:barikafoods/pages/payment/flutterwavestandard.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:barikafoods/constants/colors.dart';
import 'package:barikafoods/models/food.dart';
import 'package:barikafoods/services/mainservice.dart';
import 'package:barikafoods/services/orderservice.dart';
import 'package:barikafoods/widgets/customappbar.dart';
import 'package:intl/intl.dart';

class Otherbuypage extends StatefulWidget {
  final Food? food;
  Otherbuypage({required this.food});

  @override
  State<Otherbuypage> createState() => _OtherbuypageState();
}

class _OtherbuypageState extends State<Otherbuypage> {
  bool isExpanded = false;
  String locationCurrency = currency;
  dynamic ogj = {'id': 'id'};
  //String selectedPaymentMethod = '';
  //String selectedTitle = '';

  Future makePyment() async {
    Firebase.initializeApp();
    //get the items of the order
    dynamic foodData = {
      'id': widget.food!.id,
      'itemname': widget.food!.name,
      'additional': widget.food!.additional,
      'price': widget.food!.price,
      'picture': widget.food!.pictures,
      'description': widget.food!.description,
      'quantity': 1,
      'totalprice': widget.food!.price,
      'seller': widget.food!.authorid,
      'category': widget.food!.category,
      'discount': widget.food!.discount
    };
    List orderList = [foodData];
    //get the user location. but this also sets the orderlat, orderlon and recieverid
    await getCurrentposition();
    //generate order id
    var randomId = await generateId();
    //generate deliveryid
    var delId = await generateId();
    //generate an order
    Theorder myOrder = Theorder(
        id: randomId,
        displayid: widget.food!.id,
        buyerid: userId,
        items: orderList,
        itemCount: 1,
        totalcost: widget.food!.price,
        deliveryid: delId);
    //upload the generated order to the database
    try {
      await FirebaseFirestore.instance.collection('orders').doc(randomId).set({
        'id': myOrder.id,
        'displayid': myOrder.displayid,
        'buyerid': myOrder.buyerid,
        'items': myOrder.items,
        'itemCount': myOrder.itemCount,
        'totalcost': myOrder.totalcost,
        'paymentsystem': myOrder.paymentsystem,
        'deliveryaddress': {
          'lat': myOrder.deliveryaddress.lat,
          'lon': myOrder.deliveryaddress.lon,
          'id': myOrder.deliveryaddress.id,
          'recievername': myOrder.deliveryaddress.recievername,
          'recieverphone': myOrder.deliveryaddress.recieverphone,
        },
        'paymentStatus': myOrder.paymentStatus,
        'timestamp': myOrder.timestamp,
        'date': myOrder.date,
        'validation': myOrder.validation,
        'box': myOrder.box,
        'weight': myOrder.weight,
        'deliverycode': myOrder.deliverycode,
        'volume': myOrder.volume,
        'deadline': myOrder.deadline,
        'deliverysubcription': myOrder.deliverysubcription,
        'deliveryfee': myOrder.deliveryfee,
        'deliveryid': myOrder.deliveryid,
        'deliverystatus': myOrder.deliverystatus,
        'deliverydate': myOrder.deliverydate,
      });
      print('Order added successfully');
    } catch (err) {
      print('Error adding order: $err');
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

  Future addToCart() async {
    //initialize firebase
    Firebase.initializeApp();
    dynamic cartFoodData = {
      'id': widget.food!.id,
      'itemname': widget.food!.name,
      'price': widget.food!.price,
      'picture': widget.food!.pictures,
      'quantity': 1,
      'totalprice': widget.food!.price,
      'seller': widget.food!.authorid,
      'category': widget.food!.category,
      'discount': widget.food!.discount
    };
    //add it to the cart collection in this user's document
    await FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('cart')
        .doc(widget.food!.id)
        .set(cartFoodData);

    await getCartItemNumberAndTotalCost();
  }

  // Extracted stack with only image
  @override
  Widget buildImageStack(BuildContext context) {
    return Stack(
      children: [
        // Food Image
        Container(
          height: 300,
          width: double.infinity,
          child: Image.network(
            widget.food?.pictures[0],
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Customappbar(
            Icons.arrow_back_ios_outlined,
            //Icons.favorite_outline,
            Icons.settings_outlined,
            leftCallback: () async {
              //goback();
              //Navigator.pushNamed(context, '/home');
              Navigator.pop(context);
            },
            rightCallback: () async {
              //setting();
              Navigator.pushNamed(context, '/settings');
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final addCommasToPrice = NumberFormat('#,###');
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image Stack
            buildImageStack(context),

            // Food Name and Price
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.food?.name ?? '',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
              child: Container(
                padding: EdgeInsets.fromLTRB(20, 10, 20, 10),
                decoration: BoxDecoration(
                  color: kPrimaryColor,
                ),
                width: 10,
                child: Text(
                  'UGX ${addCommasToPrice.format(widget.food?.price)}',
                  //'UGX  ${widget.food?.price ?? 0}',
                  style: TextStyle(
                      fontSize: 18,
                      color: Colors.black,
                      fontWeight: FontWeight.w700),
                ),
              ),
            ),
            // Food Additiona Info
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
              child: Text(
                widget.food?.additional ?? '',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
              ),
            ),

            // Food Description
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 30, 16, 0),
              child: Text(
                'More Details',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                widget.food?.description ?? '',
                style: TextStyle(fontSize: 16),
              ),
            ),

            // Other Details or Widgets can be added here
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              GestureDetector(
                onTap: () async {
                  await addToCart();
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text("Added to cart successfully"),
                  ));
                  Navigator.pushReplacementNamed(context, '/cart');
                },
                child: Container(
                  width: 160,
                  height: 50,
                  padding: EdgeInsets.fromLTRB(30, 12, 0, 0),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: kPrimaryColor),
                  child: Text(
                    'Add to cart',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  showBuyPanel();
                },
                child: Container(
                  width: 160,
                  height: 50,
                  padding: EdgeInsets.fromLTRB(32, 12, 0, 0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: kPrimaryColor,
                      style: BorderStyle.solid,
                      width: 1.0,
                    ),
                    //color: kPrimaryColor
                  ),
                  child: Text(
                    'Buy it now',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget selecticon(String selectedMethod) {
    if (selectedPaymentMethod == selectedMethod) {
      return Icon(
        Icons.lens,
        color: kPrimaryColor,
      );
    } else {
      return Icon(
        Icons.lens_outlined,
        color: kPrimaryColor,
      );
    }
  }

  /*selecticon(selectedMethod) {
    if (selectedPaymentMethod == selectedMethod) {
      return Icon(
        Icons.lens,
        color: kPrimaryColor,
      );
    } else {
      return Icon(
        Icons.lens_outlined,
        color: kPrimaryColor,
      );
    }
  }*/

  String selectedPaymentMethod = '';
  String selectedTitle = '';

  void showBuyPanel() {
    showModalBottomSheet(
        context: context,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(50),
          ),
        ),
        builder: (context) {
          return Container(
            padding: EdgeInsets.symmetric(vertical: 40.0, horizontal: 60.0),
            child: Column(
              children: [
                Row(children: [
                  Text(
                    '$locationCurrency',
                    style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    '${widget.food!.price}',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                ]),
                SizedBox(
                  height: 30,
                ),
                Row(
                  children: [
                    Text(
                      '1 Item',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                  ],
                ),
                SizedBox(
                  height: 30,
                ),
                GestureDetector(
                  onTap: () {
                    selectedPaymentMethod = '';
                    selectedTitle = '';
                    selectedPaymentMethod = 'ondelivery';
                    selectedTitle = 'Pay on delivery';
                    setState(() {
                      selectedPaymentMethod = '';
                      selectedTitle = '';
                      selectedPaymentMethod = 'ondelivery';
                      selectedTitle = 'Pay on delivery';
                    });
                  },
                  child: Row(
                    children: [
                      selecticon('ondelivery'),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                        'Pay on delivery',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedPaymentMethod = 'mobilemoney';
                      selectedTitle = 'Mobile money';
                    });
                  },
                  child: Row(
                    children: [
                      selecticon('mobilemoney'),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                        'Mobile money',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedPaymentMethod = 'card';
                      selectedTitle = 'Card';
                    });
                  },
                  child: Row(
                    children: [
                      selecticon('card'),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                        'card',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                Text(
                  'Delivery will be made to this location',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                SizedBox(
                  height: 15,
                ),
                GestureDetector(
                  onTap: () async {
                    //await makePyment();
                    //ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Order sent successfully"),));
                    //Navigator.pushNamed(context, '/home');
                    //Navigator.pushNamed(context, '/makepayment');
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => Flutterwavepay(
                            '${selectedTitle}',
                            '${selectedPaymentMethod}',
                            widget.food!.price,
                            '${rphone}',
                            widget.food!,
                            false)));
                  },
                  child: Container(
                    width: 300,
                    height: 60,
                    padding: EdgeInsets.fromLTRB(75, 15, 0, 0),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: kPrimaryColor),
                    child: Text(
                      'Place Order',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                )
              ],
            ),
          );
        });
  }
}
