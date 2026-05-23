import 'package:barikafoods/constants/colors.dart';
import 'package:barikafoods/models/food.dart';
import 'package:barikafoods/services/mainservice.dart';
import 'package:barikafoods/services/orderservice.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutterwave_standard/flutterwave.dart';
import 'package:uuid/uuid.dart';

class Flutterwavepay extends StatefulWidget {
  Flutterwavepay(this.title, this.selectedMethod, this.amount, this.phoneNumber,
      this.food, this.fromCart);

  final String title;
  final String selectedMethod;
  //final String amount;
  final int amount;
  final String phoneNumber;
  final Food food;
  final bool fromCart;

  @override
  _FlutterwavepayState createState() => _FlutterwavepayState();
}

class _FlutterwavepayState extends State<Flutterwavepay> {
  final formKey = GlobalKey<FormState>();
  final amountController = TextEditingController();
  final currencyController = TextEditingController();
  final narrationController = TextEditingController();
  final publicKeyController = TextEditingController();
  final encryptionKeyController = TextEditingController();
  final emailController = TextEditingController();
  final phoneNumberController = TextEditingController();
  late double exchangeRate;

  String selectedCurrency = "";

  bool isTestMode = true;

  Future makeCartPyment() async {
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
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text("Order sent successfully"),
    ));
    //Navigator.pushNamed(context, '/home');
    //Navigator.pushNamed(context, '/payment');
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
      print('Order added successfully. Thank you.');
      snapshot.docs.forEach((doc) {
        doc.reference.delete();
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Order sent successfully. Thank you"),
      ));
      Navigator.pushNamed(context, '/opening');
    } catch (err) {
      print('Error adding order: $err');
    }
  }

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
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Order sent successfully. Thank you"),
      ));
      Navigator.pushNamed(context, '/opening');
    } catch (err) {
      print('Error adding order: $err');
    }
  }

  @override
  Widget build(BuildContext context) {
    this.currencyController.text = this.selectedCurrency;

    return checkPaymentMethod(widget.selectedMethod);
  }

  Widget checkPaymentMethod(selectedMethod) {
    if (selectedMethod == 'mobilemoney') {
      //card mobile money widget tree here
      return Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
        ),
        body: Container(
          width: double.infinity,
          margin: EdgeInsets.fromLTRB(20, 10, 20, 10),
          child: Form(
            key: this.formKey,
            child: ListView(
              children: <Widget>[
                /*Container(
                  margin: EdgeInsets.fromLTRB(0, 20, 0, 10),
                  child: TextFormField(
                    controller: this.amountController,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.number,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(hintText: "Amount"),
                    validator: (value) => value != null && value.isNotEmpty
                        ? null
                        : "Amount is required",
                  ),
                ),
                Container(
                  margin: EdgeInsets.fromLTRB(0, 20, 0, 10),
                  child: TextFormField(
                    controller: this.currencyController,
                    textInputAction: TextInputAction.next,
                    style: TextStyle(color: Colors.black),
                    readOnly: true,
                    onTap: this._openBottomSheet,
                    decoration: InputDecoration(
                      hintText: "Currency",
                    ),
                    validator: (value) => value != null && value.isNotEmpty
                        ? null
                        : "Currency is required",
                  ),
                ),
                Container(
                  margin: EdgeInsets.fromLTRB(0, 20, 0, 10),
                  child: TextFormField(
                    controller: this.publicKeyController,
                    textInputAction: TextInputAction.next,
                    style: TextStyle(color: Colors.black),
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Public Key",
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.fromLTRB(0, 20, 0, 10),
                  child: TextFormField(
                    controller: this.encryptionKeyController,
                    textInputAction: TextInputAction.next,
                    style: TextStyle(color: Colors.black),
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Encryption Key",
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.fromLTRB(0, 20, 0, 10),
                  child: TextFormField(
                    controller: this.emailController,
                    textInputAction: TextInputAction.next,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      hintText: "Email",
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.fromLTRB(0, 20, 0, 10),
                  child: TextFormField(
                    controller: this.phoneNumberController,
                    textInputAction: TextInputAction.next,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      hintText: "Phone Number",
                    ),
                  ),
                ),
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.fromLTRB(0, 20, 0, 10),
                  child: Row(
                    children: [
                      Text("Use Debug"),
                      Switch(
                        onChanged: (value) => {
                          setState(() {
                            isTestMode = value;
                          })
                        },
                        value: this.isTestMode,
                      ),
                    ],
                  ),
                ),*/
                GestureDetector(
                  onTap: () {
                    this._onPressed();
                  },
                  child: Container(
                    width: 300,
                    height: 60,
                    padding: EdgeInsets.fromLTRB(75, 15, 0, 0),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: kPrimaryColor),
                    child: Text(
                      'Make Payment',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                /*Container(
                  width: double.infinity,
                  height: 50,
                  margin: EdgeInsets.fromLTRB(0, 20, 0, 10),
                  child: ElevatedButton(
                    style: ButtonStyle(),
                    onPressed: this._onPressed,
                    child: Text(
                      "Make Payment",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                )*/
              ],
            ),
          ),
        ), // This trailing comma makes auto-formatting nicer for build methods.
      );
    } else if (selectedMethod == 'card') {
      //card payment widget tree here
      return Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
        ),
        body: Container(
          width: double.infinity,
          margin: EdgeInsets.fromLTRB(20, 10, 20, 10),
          child: Form(
            key: this.formKey,
            child: ListView(
              children: <Widget>[
                GestureDetector(
                  onTap: () {
                    //this._onPressed();
                    _handleCardPaymentInitialization();
                  },
                  child: Container(
                    width: 300,
                    height: 60,
                    padding: EdgeInsets.fromLTRB(75, 15, 0, 0),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: kPrimaryColor),
                    child: Text(
                      'Make Payment',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ), // This trailing comma makes auto-formatting nicer for build methods.
      );
    } else {
      //on delivery payment widget tree here (pay with cash)
      return Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
        ),
        body: Container(
          width: double.infinity,
          margin: EdgeInsets.fromLTRB(20, 10, 20, 10),
          child: Form(
            key: this.formKey,
            child: ListView(
              children: <Widget>[
                GestureDetector(
                  onTap: () {
                    //this._onPressed('card');
                    if (!widget.fromCart) {
                      makePyment();
                    } else {
                      makeCartPyment();
                    }
                  },
                  child: Container(
                    width: 300,
                    height: 60,
                    padding: EdgeInsets.fromLTRB(75, 15, 0, 0),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: kPrimaryColor),
                    child: Text(
                      'Make Order',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ), // This trailing comma makes auto-formatting nicer for build methods.
      );
    }
  }

  _onPressed() {
    this._handlePaymentInitialization();
    /*final currentState = this.formKey.currentState;
    if (currentState != null && currentState.validate()) {
      this._handlePaymentInitializationa();
    }*/
  }

  _handlePaymentInitialization() async {
    final Customer customer = Customer(
        email: "samuelokechofficial@gmail.com",
        phoneNumber: widget.phoneNumber);

    final Flutterwave flutterwave = Flutterwave(
        context: context,
        /*publicKey: this.publicKeyController.text.trim().isEmpty
            ? this.getPublicKey()
            : this.publicKeyController.text.trim(),*/
        //publicKey: "FLWPUBK_TEST-50c637e246b71b6792ff30fba8546504-X",
        publicKey: "FLWPUBK-03d824c3981e5c8b34b1a6e22fdc3cd2-X",
        //currency: this.selectedCurrency,
        currency: "UGX",
        redirectUrl: 'https://facebook.com',
        txRef: Uuid().v1(),
        //amount: this.amountController.text.toString().trim(),
        amount: '${widget.amount}',
        customer: customer,
        //paymentOptions: "card, payattitude, barter, bank transfer, ussd",
        paymentOptions: "mobilemoneyuganda",
        customization: Customization(title: "${widget.title}"),
        isTestMode: false
        //isTestMode: this.isTestMode
        );
    final ChargeResponse response = await flutterwave.charge();
    //this.showLoading(response.toString());
    //print("${response.toJson()}");
    print("payment made successfully");
    if (response.status == 'successful') {
      if (!widget.fromCart) {
        makePyment();
      } else {
        makeCartPyment();
      }
    }
  }

  _handleCardPaymentInitialization() async {
    final Customer customer = Customer(
      email:
          "samuelokechofficial@gmail.com", /*phoneNumber: widget.phoneNumber*/
    );
    var cardamounttocharge = (widget.amount) / (3773);

    final Flutterwave flutterwave = Flutterwave(
        context: context,
        publicKey: "FLWPUBK-03d824c3981e5c8b34b1a6e22fdc3cd2-X",
        currency: "USD",
        redirectUrl: 'https://facebook.com',
        txRef: Uuid().v1(),
        amount: '${cardamounttocharge}',
        customer: customer,
        //paymentOptions: "card, payattitude, barter, bank transfer, ussd",
        //paymentOptions: "mobilemoneyuganda",
        paymentOptions: "card", // Include only card as a payment option
        customization: Customization(title: "${widget.title}"),
        isTestMode: false
        //isTestMode: this.isTestMode
        );
    final ChargeResponse response = await flutterwave.charge();
    //this.showLoading(response.toString());
    //print("${response.toJson()}");
    print("payment made successfully");
    if (response.status == 'successful') {
      if (!widget.fromCart) {
        makePyment();
      } else {
        makeCartPyment();
      }
    }
  }

  _handlePaymentInitializationa() async {
    final Customer customer = Customer(
      email:
          "samuelokechofficial@gmail.com", /*phoneNumber: widget.phoneNumber*/
    );

    final Flutterwave flutterwave = Flutterwave(
        context: context,
        /*publicKey: this.publicKeyController.text.trim().isEmpty
            ? this.getPublicKey()
            : this.publicKeyController.text.trim(),*/
        publicKey: "FLWPUBK_TEST-50c637e246b71b6792ff30fba8546504-X",
        //currency: this.selectedCurrency,
        currency: "UGX",
        redirectUrl: 'https://facebook.com',
        txRef: Uuid().v1(),
        amount: this.amountController.text.toString().trim(),
        //amount: '${widget.amount}',
        customer: customer,
        //paymentOptions: "card, payattitude, barter, bank transfer, ussd",
        paymentOptions: "mobilemoneyuganda",
        customization: Customization(title: "Make Payment"),
        isTestMode: true
        //isTestMode: this.isTestMode
        );
    final ChargeResponse response = await flutterwave.charge();
    this.showLoading(response.toString());
    print("${response.toJson()}");
    print("payment made successfully");
    /*if (response.status == 'success') {
      makePyment();
    }*/
  }

  String getPublicKey() {
    return "FLWPUBK_TEST-50c637e246b71b6792ff30fba8546504-X";
  }

  void _openBottomSheet() {
    showModalBottomSheet(
        context: this.context,
        builder: (context) {
          return this._getCurrency();
        });
  }

  Widget _getCurrency() {
    final currencies = ["NGN", "RWF", "UGX", "KES", "ZAR", "USD", "GHS", "TZS"];
    return Container(
      height: 250,
      margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
      color: Colors.white,
      child: ListView(
        children: currencies
            .map((currency) => ListTile(
                  onTap: () => {this._handleCurrencyTap(currency)},
                  title: Column(
                    children: [
                      Text(
                        currency,
                        textAlign: TextAlign.start,
                        style: TextStyle(color: Colors.black),
                      ),
                      SizedBox(height: 4),
                      Divider(height: 1)
                    ],
                  ),
                ))
            .toList(),
      ),
    );
  }

  _handleCurrencyTap(String currency) {
    this.setState(() {
      this.selectedCurrency = currency;
      this.currencyController.text = currency;
    });
    Navigator.pop(this.context);
  }

  Future<void> showLoading(String message) {
    return showDialog(
      context: this.context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Container(
            margin: EdgeInsets.fromLTRB(30, 20, 30, 20),
            width: double.infinity,
            height: 50,
            child: Text(message),
          ),
        );
      },
    );
  }
}
