import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../services/areaservice.dart';
import '../../services/mainservice.dart';

class Cartinfo extends StatefulWidget {
  const Cartinfo({Key? key}) : super(key: key);

  @override
  _CartinfoState createState() => _CartinfoState();
}

class _CartinfoState extends State<Cartinfo> {
  int cartTotalCost = 0;
  int cartItemNumber = 0;

  @override
  void initState() {
    super.initState();
    String thisarea = 'Kla';
    //upload();
    //getDataAndGoToHome();
    //getCartItemNumberAndTotalCost();
    //getAreaName();
    setState(() {
      getCartItemNumberAndTotalCost();
      cartTotalCost = usCartTotalCost;
      cartItemNumber = usCartItemNumber;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(25, 50, 25, 0),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                "  Your Order",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          ),
          SizedBox(height: 5),
          /*Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                  child: Text(
                    'Total Bill  :',
                    style: TextStyle(
                        //color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.bold),
                  ),
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    //color: Color.fromARGB(255, 199, 199, 199),
                  )),
              SizedBox(width: 15),
              Text(
                '$currency $usCartTotalCost',
                //'$areaName'.toUpperCase(),
                style: TextStyle(
                  //color: Color.fromARGB(255, 199, 199, 199),
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 10),
              Text(
                '($usCartItemNumber)',
                //'$areaName'.toUpperCase(),
                style: TextStyle(
                  //color: Color.fromARGB(255, 199, 199, 199),
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          )*/
        ],
      ),
    );
  }
}
