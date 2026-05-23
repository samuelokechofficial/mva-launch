import 'package:barikafoods/constants/colors.dart';
import 'package:barikafoods/models/food.dart';
import 'package:barikafoods/pages/buypage/fooddetail.dart';
import 'package:barikafoods/pages/buypage/foodimg.dart';
import 'package:barikafoods/services/mainservice.dart';
import 'package:barikafoods/services/orderservice.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:barikafoods/widgets/customappbar.dart';

class Buypage extends StatefulWidget {
  //final Food? food;
  final dynamic? food;
  Buypage({required this.food});

  @override
  State<Buypage> createState() => _BuypageState();
}

class _BuypageState extends State<Buypage> {
  bool isExpanded = false;
  String locationCurrency = currency;
  dynamic ogj = {'id': 'id'};
  String orderdescription = '';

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
        'orderdescription': orderdescription
      });
      print('Order added successfully');
    } catch (err) {
      print('Error adding order: $err');
    }
  }

  void addOrderDescription(String additionalDescription) async {
    //print('Button is working');
    setState(() {
      orderdescription = orderdescription + ' ' + additionalDescription;
    });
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
      'discount': widget.food!.discount,
      'orderdescription': orderdescription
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

  @override
  Widget build(BuildContext context) {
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
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Row(
                    children: [
                      Icon(Icons.lens_outlined),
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
                  Row(
                    children: [
                      Icon(Icons.lens_outlined),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                        'MTN',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.lens_outlined),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                        'Airtel',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 60,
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
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text("Order sent successfully"),
                      ));
                      Navigator.pushNamed(context, '/home');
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

    return buyFood(context, showBuyPanel);
    //return buyItemOrFood(context, showBuyPanel);
    //return buyItem();
    /*return Column(children: [
      buyItem(),
      restofbuyPage(),
    ]);*/
  }

  Widget restofbuyPage() {
    return Column(
      children: [
        Fooddetail(widget.food!),
      ],
    );
  }

  Scaffold buyFood(BuildContext context, void showBuyPanel()) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'assets/barikaback.png',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                Container(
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
                      setting();
                      //Navigator.pushNamed(context, '/setting');
                    },
                  ),
                ),
                Foodimg(widget.food!),
                //Otherimg(widget.food!),
                Fooddetail(widget.food!),
              ],
            ),
          )
        ],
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

  Widget buyItem() {
    return Scaffold(
      body: Stack(
        children: [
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
                setting();
                //Navigator.pushNamed(context, '/setting');
              },
            ),
          ),
          Positioned(
            bottom: 20,
            left: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Description',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
                Text(
                  'price',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ],
            ),
          ),
          Text(
            'Your Text Here',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget buyItemOrFood(BuildContext context, void Function() showBuyPanel) {
    return Scaffold(
      backgroundColor: kBackground,
      body: SafeArea(
          child: SingleChildScrollView(
        child: Stack(
          children: [
            Column(
              children: [
                Customappbar(
                  Icons.arrow_back_ios_outlined,
                  //Icons.favorite_outline,
                  Icons.settings_outlined,
                  leftCallback: () async {
                    //goback();
                    //Navigator.pushNamed(context, '/home');
                    Navigator.pop(context);
                  },
                  rightCallback: () async {
                    setting();
                    //Navigator.pushNamed(context, '/setting');
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  width: 380,
                  height: 300,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.0),
                    /*child: CircleAvatar(
                            backgroundImage: NetworkImage(imagePath),
                            backgroundColor: kPrimaryColor,
                            radius: 50,
                          ),*/
                    child: Image(
                      image: NetworkImage(widget.food?.pictures[0]),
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
                SizedBox(
                  height: 15,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [Text('data')],
                )
              ],
            ),
          ],
        ),
      )),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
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
}

Widget buyItemOrFood() {
  return Scaffold(
    backgroundColor: kBackground,
    body: SafeArea(
        child: SingleChildScrollView(
      child: Column(),
    )),
  );
}


/*class Buypage extends StatefulWidget {
  final Food? food;
  Buypage({required this.food});

  @override
  _BuypageState createState() => _BuypageState();
}

class _BuypageState extends State<Buypage> {
  Food food = this.food

  void goback() async {
    //print('Button is working');
    try {
      Navigator.pushNamed(context, '/home');
    } catch (e) {}
    ;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'assets/barikaback.png',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Column(
            children: [
              Customappbar(
                  Icons.arrow_back_ios_outlined, Icons.favorite_outline,
                  leftCallback: () async {
                goback();
              }),
              Foodimg(this.food),
            ],
          )
        ],
      ),
    );
  }
}*/
