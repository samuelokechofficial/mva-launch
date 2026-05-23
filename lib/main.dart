import 'package:barikafoods/models/food.dart';
import 'package:barikafoods/pages/buypage/buypage.dart';
import 'package:barikafoods/pages/cartpage/cartpage.dart';
import 'package:barikafoods/pages/dailydeals/dailydeals.dart';
import 'package:barikafoods/pages/favorites/favorites.dart';
import 'package:barikafoods/pages/home/homepage.dart';
import 'package:barikafoods/pages/intro/intropage.dart';
import 'package:barikafoods/pages/loadingpage.dart';
import 'package:barikafoods/pages/loginpage/loginpage.dart';
import 'package:barikafoods/pages/mymap/mymap.dart';
import 'package:barikafoods/pages/mymap/userloc.dart';
import 'package:barikafoods/pages/openingpage/openingpage.dart';
import 'package:barikafoods/pages/orderpage.dart';
import 'package:barikafoods/pages/payment/flutterwavestandard.dart';
import 'package:barikafoods/pages/paymentpage.dart';
import 'package:barikafoods/pages/restaurantspage.dart';
import 'package:barikafoods/pages/searchpage/searchpage.dart';
import 'package:barikafoods/pages/settingspage/settingspage.dart';
import 'package:barikafoods/pages/signuppage.dart';
import 'package:barikafoods/pages/termspage/termspage.dart';
import 'package:barikafoods/pages/updatepage/update.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'pages/orderspage/orderspage.dart';

void main() async => {
      WidgetsFlutterBinding.ensureInitialized(),
      await Firebase.initializeApp(),
      //
      runApp(MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        //initialRoute: '/favorites',
        routes: {
          '/': (context) => Loadingpage(),
          '/loading': (context) => Loadingpage(),
          '/home': (context) => Homepage(),
          '/favorites': (context) => Favorites(),
          //'/mymap': (context) => MyMap(),
          '/intro': (context) => IntroPage(),
          '/payment': (context) => Flutterwavepay(
              'Pay on delivery', 'ondelivery', 2000, '0789464362', food, false),
          '/daily': (context) => Dailydeal(),
          '/opening': (context) => Openingpage(),
          '/mymap': (context) => Userloc(
                order: null,
              ),
          '/login': (context) => Loginpage(),
          '/cart': (context) => Cartpage(),
          '/settings': (context) => Settingspage(),
          '/search': (context) => SearchPage(),
          '/orders': (context) => OngoingOrdersWidget(
                ongoingOrders: [
                  Order(
                    orderNumber: 1,
                    items: 'Pizza, Salad, Soda',
                    totalAmount: 25.99,
                    deliveryAddress: '123 Main St, Cityville',
                  ),
                  Order(
                    orderNumber: 2,
                    items: 'Burger, Fries, Milkshake',
                    totalAmount: 15.49,
                    deliveryAddress: '456 Elm St, Townsville',
                  ),
                  // Add more sample orders as needed
                ],
              ),
          '/termspage': (context) => Termspage(),
          '/restaurants': (context) => Restaurantspage(),
          '/buy': (context) => Buypage(
                food: null,
              ),
          '/login': (context) => Loginpage(),
          '/update': (context) => Update()
        },
      ))
    };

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

/*Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  final fcmToken = await FirebaseMessaging.instance.getToken();
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute: '/',
    routes: {
      '/': (context) => Loadingpage(),
      '/loading': (context) => Loadingpage(),
      '/home': (context) => Homepage(),
      //'/mymap': (context) => MyMap(),
      '/intro': (context) => IntroPage(),
      '/daily': (context) => Dailydeal(),
      '/opening': (context) => Openingpage(),
      '/mymap': (context) => Userloc(
            order: null,
          ),
      '/login': (context) => Loginpage(),
      '/cart': (context) => Cartpage(),
      '/settings': (context) => Settingspage(),
      '/search': (context) => SearchPage(),
      '/orders': (context) => OngoingOrdersWidget(
            ongoingOrders: [
              Order(
                orderNumber: 1,
                items: 'Pizza, Salad, Soda',
                totalAmount: 25.99,
                deliveryAddress: '123 Main St, Cityville',
              ),
              Order(
                orderNumber: 2,
                items: 'Burger, Fries, Milkshake',
                totalAmount: 15.49,
                deliveryAddress: '456 Elm St, Townsville',
              ),
              // Add more sample orders as needed
            ],
          ),
      '/termspage': (context) => Termspage(),
      '/restaurants': (context) => Restaurantspage(),
      '/buy': (context) => Buypage(
            food: null,
          ),
      '/login': (context) => Loginpage(),
      '/update': (context) => Update()
    },
  ));
}*/

/*class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Homepage(),
    );
  }
}*/
