import 'package:barikafoods/constants/colors.dart';
import 'package:barikafoods/services/mainservice.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'loginheading.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({Key? key}) : super(key: key);

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  late String name = '';
  late String phone = '';
  dynamic userdatagot = {};

  void loginOrSignup() async {
    if (name == null || name == '' || phone == null || phone == '') {
      print('somethong is null');
    } else {
      Firebase.initializeApp();
      QuerySnapshot spshot = await FirebaseFirestore.instance
          .collection('users')
          .where('username', isEqualTo: name)
          .where('phone', isEqualTo: phone)
          .get();
      if (spshot.size == 0) {
        Firebase.initializeApp();
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String theUserGotId = await generateId();
        userdatagot = {
          'id': theUserGotId,
          'email': "none",
          'username': name,
          'picture':
              "https://firebasestorage.googleapis.com/v0/b/turnapp-cf852.appspot.com/o/bp.png?alt=media&token=ca3841e0-04c7-41c6-821d-8062780a8776",
          'ads': 0,
          'cart': [],
          'location': 'none',
          'messages': 0,
          'notifications': 0,
          'phone': phone,
          'rating': 1,
          'ratenumber': 1,
          //'token': 'tokennotyetgot',
          'token': rtoken,
          'trustedby': 1,
          'soldcategories': 'none',
          'interests': 'npne',
          'addresses': 'none',
          'subscriptions': 'none',
          'type': "vendor",
          'biography': "I am new to Barika",
          'timestamp': DateTime.now().hashCode
        };
        //add the user to the database
        try {
          //start with the upload
          await FirebaseFirestore.instance
              .collection('users')
              .doc(theUserGotId)
              .set(userdatagot);
          //add the userid to native storage
          prefs.setString('id', theUserGotId);
          userId = theUserGotId;
          //add the username to the native storage
          prefs.setString('name', name);
          rname = name;
          //add the phone to the native storage
          prefs.setString('phone', phone);
          rphone = phone;
          print('User successfully registered');
          await getCartItemNumberAndTotalCost();
          //Navigator.pushNamed(context, '/home');
          Navigator.pushNamed(context, '/opening');
          //Navigator.pushNamed(context, '/daily');
        } catch (err) {
          print('Failed to signup because $err');
        }
      } else {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        spshot.docs.forEach((doc) async {
          if (doc['username'] == name && doc['phone'] == phone) {
            String? id = doc['id'];
            String? usname = doc['username'];
            String? uphone = doc['phone'];
            prefs.setString('id', id!);
            userId = id;
            prefs.setString('name', usname!);
            rname = usname;
            prefs.setString('phone', uphone!);
            rphone = uphone;
          }
          print('User successfully logged in');
          await getCartItemNumberAndTotalCost();
          Navigator.pushNamed(context, '/opening');
          //Navigator.pushNamed(context, '/daily');
        });
      }
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    //Firebase.initializeApp();
  }

  @override
  Widget build(BuildContext context) {
    final TextEditingController nameController =
        TextEditingController(text: name);
    final TextEditingController phoneController =
        TextEditingController(text: phone);

    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'assets/uhomeback.png',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                Loginheading(),
                Container(
                  color: kmBackground,
                  padding: EdgeInsets.fromLTRB(40, 0, 40, 0),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 30,
                      ),
                      Row(
                        children: [
                          Text('Name',
                              style: TextStyle(fontWeight: FontWeight.bold))
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      TextField(
                        //controller: nameController,
                        onChanged: (text) {
                          setState(() {
                            name = text;
                          });
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          hintText: 'Enter here',
                        ),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      Row(
                        children: [
                          Text(
                            'Phone Number',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          )
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      TextField(
                        //controller: phoneController,
                        onChanged: (text) {
                          setState(() {
                            phone = text;
                          });
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          hintText: '+   -   -   -   -   -   -   -   -',
                        ),
                      ),
                      SizedBox(
                        height: 70,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              //Navigator.pushNamed(context, '/home');
                              loginOrSignup();
                            },
                            child: Container(
                              width: 300,
                              height: 60,
                              padding: EdgeInsets.fromLTRB(100, 15, 0, 0),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: kPrimaryColor),
                              child: Text(
                                'Continue',
                                style: TextStyle(
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                              ),
                            ),
                          )
                        ],
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Terms & ',
                            style: TextStyle(
                                fontSize: 15, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'Conditions',
                            style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: kPrimaryColor),
                          ),
                          Text(
                            ' of Use',
                            style: TextStyle(
                                fontSize: 15, fontWeight: FontWeight.bold),
                          )
                        ],
                      ),
                      SizedBox(
                        height: 170,
                      ),
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
