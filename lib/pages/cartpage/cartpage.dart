import 'package:barikafoods/main.dart';
import 'package:barikafoods/pages/payment/flutterwavestandard.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutterwave_standard/flutterwave.dart';
import 'package:provider/provider.dart';

import '../../constants/colors.dart';
import '../../models/food.dart';
import '../../services/database.dart';
import '../../services/mainservice.dart';
import '../../services/orderservice.dart';
import '../../widgets/customappbar.dart';
import 'cartinfo.dart';
import 'cartlist.dart';

class Cartpage extends StatefulWidget {
  const Cartpage({Key? key}) : super(key: key);

  @override
  _CartpageState createState() => _CartpageState();
}

class _CartpageState extends State<Cartpage> {
  String locationCurrency = currency;
  int cartTotalCost = usCartTotalCost;
  int cartItemNumber = usCartItemNumber;
  String selectedPaymentMethod = "";
  String selectedTitle = "";

  void goback() async {
    //print('Button is working');
    try {
      //Navigator.pushNamed(context, '/home');
      //Navigator.pop(context);
      Navigator.pushReplacementNamed(context, '/home');
    } catch (e) {}
    ;
  }

  void setting() async {
    //print('Button is working');
    try {
      //Navigator.pushNamed(context, '/home');
      //Navigator.pop(context);
      Navigator.pushNamed(context, '/settings');
    } catch (e) {}
    ;
  }

  Future makePyment() async {
    Food food = Food(
        id: 'id',
        name: 'name',
        additional: 'additional',
        price: 0,
        pictures: ['pictures'],
        description: 'description',
        category: 'category',
        discount: 0,
        authorid: 'authorid',
        authorname: 'authorname',
        authorpicture: 'authorpicture');
    await Firebase.initializeApp();
    List orderItems = [];
    int? itemtotalnumber = 0;
    int? cartTotalPrice = 0;
    String displayid = '';
    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('cart')
        .get();
    snapshot.docs.forEach((doc) {
      cartTotalPrice = (cartTotalPrice! + doc['totalprice']) as int?;
      itemtotalnumber = (itemtotalnumber! + doc['quantity']) as int?;
      dynamic cartItem = {
        'id': doc['id'],
        'itemname': doc['itemname'],
        'price': doc['price'],
        'picture': doc['picture'],
        'quantity': doc['quantity'],
        'totalprice': doc['totalprice'],
        'seller': doc['seller'],
        'category': doc['category'],
        'discount': doc['discount']
      };
      orderItems.add(cartItem);
    });
    displayid = orderItems[0]['id'];
    //get the user location. but this also sets the orderlat, orderlon and recieverid
    await getCurrentposition();
    //generate order id
    var randomId = await generateId();
    //generate deliveryid
    var delId = await generateId();
    //generate an order
    Theorder myOrder = Theorder(
        id: randomId,
        displayid: displayid,
        buyerid: userId,
        items: orderItems,
        itemCount: itemtotalnumber!,
        totalcost: cartTotalPrice!,
        deliveryid: delId);
    //await makePyment();
    /*ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text("Order sent successfully"),
    ));*/
    //Navigator.pushNamed(context, '/home');
    //Navigator.pushNamed(context, '/payment');
    Navigator.of(context).push(MaterialPageRoute(
        builder: (context) => Flutterwavepay(
            '${selectedTitle}',
            '${selectedPaymentMethod}',
            myOrder.totalcost,
            '${rphone}',
            food,
            true)));
    //upload the generated order to the database
    /*try {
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
      snapshot.docs.forEach((doc) {
        doc.reference.delete();
      });
    } catch (err) {
      print('Error adding order: $err');
    }*/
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

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getCartItemNumberAndTotalCost();
    setState(() {
      cartTotalCost = usCartTotalCost;
      cartItemNumber = usCartItemNumber;
    });
  }

  @override
  Widget build(BuildContext context) {
    final cartfoods = Provider.of<Iterable<Cartfood>?>(context);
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
                      '${usCartTotalCost}',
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
                        '$usCartItemNumber Item(s)',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18),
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
                      await makePyment();
                      /*ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text("Order sent successfully"),
                      ));*/
                      //Navigator.pushNamed(context, '/home');
                      //Navigator.pushNamed(context, '/payment');
                      /*Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => Flutterwavepay(
                              '${selectedTitle}', '${selectedPaymentMethod}', '10000' )));*/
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

    return Scaffold(
      body: StreamProvider<Iterable<Cartfood>?>.value(
        value: DatabaseService().cart,
        initialData: null,
        child: Scaffold(
          backgroundColor: kmBackground,
          body: Column(
            children: [
              Text(''),
              Customappbar(
                Icons.arrow_back_ios_outlined,
                Icons.settings_outlined,
                leftCallback: () async {
                  goback();
                },
                rightCallback: () async {
                  setting();
                },
              ),
              Cartinfo(),
              //Expanded(child: Foodslist())
              check()
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 0, horizontal: 25),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () async {
                    showBuyPanel();
                  },
                  child: Container(
                    width: 320,
                    height: 50,
                    padding: EdgeInsets.fromLTRB(0, 12, 0, 0),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: kPrimaryColor),
                    child: Text(
                      'Buy Items',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget check() {
    return Expanded(child: Cartlist());
    /*if (rougeLocation != 'No foods here') {
      return Expanded(child: Foodslist());
    } else {
      return Expanded(child: Foodslist());
      return Expanded(
          child: Container(
        padding: EdgeInsets.fromLTRB(25, 50, 25, 0),
        child: Text('No Foods In Your Location'),
      ));
    }*/
  }
}
