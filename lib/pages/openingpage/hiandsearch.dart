import 'package:barikafoods/constants/colors.dart';
import 'package:barikafoods/services/mainservice.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Hiandsearch extends StatelessWidget {
  const Hiandsearch({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top + 25,
            left: 25,
            right: 25,
            bottom: 0),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    //Navigator.pushNamed(context, '/daily');
                    Navigator.pushNamed(context, '/settings');
                  },
                  child: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                        shape: BoxShape.circle, color: kPrimaryColor),
                    child: Icon(
                      Icons.person_2_outlined,
                      color: kwhite,
                    ),
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 8,
                    ),
                    Text(
                      "Hi " + rname,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        //color: kwhite
                      ),
                    ),
                  ],
                ),
                /*SizedBox(
                  width: 20,
                ),*/
                Spacer(),
                GestureDetector(
                  onTap: () {
                    //Navigator.pushNamed(context, '/daily');
                    Navigator.pushNamed(context, '/search');
                  },
                  child: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                        shape: BoxShape.circle, color: kPrimaryColor),
                    child: Icon(
                      Icons.search_rounded,
                      color: kwhite,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ));
  }
}
