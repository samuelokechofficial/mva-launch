import 'package:barikafoods/constants/colors.dart';
import 'package:barikafoods/services/mainservice.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Settingspage extends StatefulWidget {
  const Settingspage({Key? key}) : super(key: key);

  @override
  _SettingspageState createState() => _SettingspageState();
}

class _SettingspageState extends State<Settingspage> {
  String username = '';
  String phone = '';
  String id = '';
  late String feedbacktext = '';

  void goBack() async {
    try {
      Navigator.pop(context);
    } catch (err) {
      //
    }
  }

  void signoutuser() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.remove('id');
      Navigator.pushReplacementNamed(context, '/login');
    } catch (err) {
      //
    }
  }

  void deleteuseracc() async {
    Firebase.initializeApp();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    try {
      await FirebaseFirestore.instance.collection('users').doc(userId).delete();
      await prefs.remove('id');
      Navigator.pushReplacementNamed(context, '/login');
    } catch (err) {
      //
    }
  }

  void termsandcons() async {
    try {
      Navigator.pushNamed(context, '/termspage');
    } catch (err) {
      //
    }
  }

  void sendTheFeedback() async {
    Firebase.initializeApp();
    var id = await generateId();
    if (feedbacktext != null || feedbacktext != '') {
      try {
        await FirebaseFirestore.instance.collection('feedback').doc(id).set({
          'id': id,
          'sender': userId,
          'text': feedbacktext,
          'timestamp': FieldValue.serverTimestamp()
        });
        setState(() {
          feedbacktext = '';
        });
      } catch (err) {
        //
      }
    } else {}
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  void getIdNameAndPhone() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(
            //top: MediaQuery.of(context).padding.top + 25,
            top: 0,
            left: 0,
            right: 0,
            bottom: 0),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.fromLTRB(
                  25, MediaQuery.of(context).padding.top + 25, 25, 25),
              decoration: BoxDecoration(color: kPrimaryColor),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      goBack();
                    },
                    child: Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                          shape: BoxShape.circle, color: kBackground),
                      child: Icon(Icons.arrow_back_ios_outlined),
                    ),
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 8,
                      ),
                      Text(
                        rname,
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Text(
                        rphone,
                        style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 20,
                            color: kwhite),
                      )
                    ],
                  )
                ],
              ),
            ),
            SizedBox(
              height: 30,
            ),
            GestureDetector(
              onTap: () {
                //signoutuser();
                Navigator.pushNamed(context, '/favorites');
              },
              child: Row(
                children: [
                  SizedBox(
                    width: 25,
                  ),
                  Icon(
                    Icons.favorite_outline,
                    size: 27,
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    'My Favorites',
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                  ),
                  Spacer(),
                  Icon(
                    Icons.navigate_next_sharp,
                    size: 27,
                  ),
                  SizedBox(
                    width: 25,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 25,
            ),
            GestureDetector(
              onTap: () {
                //signoutuser();
                Navigator.pushNamed(context, '/cart');
              },
              child: Row(
                children: [
                  SizedBox(
                    width: 25,
                  ),
                  Icon(
                    Icons.shopping_bag_outlined,
                    size: 27,
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    'Cart',
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                  ),
                  Spacer(),
                  Icon(
                    Icons.navigate_next_sharp,
                    size: 27,
                  ),
                  SizedBox(
                    width: 25,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 25,
            ),
            GestureDetector(
              onTap: () {
                //signoutuser();
              },
              child: Row(
                children: [
                  SizedBox(
                    width: 25,
                  ),
                  Icon(
                    Icons.confirmation_num_outlined,
                    size: 27,
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    'PromoCodes',
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                  ),
                  Spacer(),
                  Icon(
                    Icons.navigate_next_sharp,
                    size: 27,
                  ),
                  SizedBox(
                    width: 25,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 25,
            ),
            GestureDetector(
              onTap: () {
                //signoutuser();
              },
              child: Row(
                children: [
                  SizedBox(
                    width: 25,
                  ),
                  Icon(
                    Icons.call,
                    size: 27,
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    'Get help',
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                  ),
                  Spacer(),
                  Icon(
                    Icons.navigate_next_sharp,
                    size: 27,
                  ),
                  SizedBox(
                    width: 25,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 25,
            ),
            GestureDetector(
              onTap: () {
                signoutuser();
              },
              child: Row(
                children: [
                  SizedBox(
                    width: 25,
                  ),
                  Icon(
                    Icons.logout,
                    size: 27,
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    'Sign out',
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                  ),
                  Spacer(),
                  Icon(
                    Icons.navigate_next_sharp,
                    size: 27,
                  ),
                  SizedBox(
                    width: 25,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 25,
            ),
            GestureDetector(
              onTap: () {
                deleteuseracc();
              },
              child: Row(
                children: [
                  SizedBox(
                    width: 25,
                  ),
                  Icon(
                    Icons.delete_forever_outlined,
                    size: 27,
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    'Delete Account',
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                  ),
                  Spacer(),
                  Icon(
                    Icons.navigate_next_sharp,
                    size: 27,
                  ),
                  SizedBox(
                    width: 25,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 25,
            ),
            GestureDetector(
              onTap: () {
                termsandcons();
              },
              child: Row(
                children: [
                  SizedBox(
                    width: 25,
                  ),
                  Icon(
                    Icons.note_alt_outlined,
                    size: 27,
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    'Terms and Conditions',
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                  ),
                  Spacer(),
                  Icon(
                    Icons.navigate_next_sharp,
                    size: 27,
                  ),
                  SizedBox(
                    width: 25,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 50,
            ),
            Container(
              padding: EdgeInsets.fromLTRB(25, 0, 25, 10),
              child: TextField(
                //controller: phoneController,
                onChanged: (text) {
                  setState(() {
                    feedbacktext = text;
                  });
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Write your feedback here',
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Row(
              children: [
                SizedBox(
                  width: 25,
                ),
                GestureDetector(
                  onTap: () {
                    sendTheFeedback();
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text("Feedback sent. Thank you."),
                    ));
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: kPrimaryColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    width: 330,
                    child: Text(
                      'Send',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                          color: kwhite),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
