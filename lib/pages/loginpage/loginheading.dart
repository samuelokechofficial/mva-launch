import 'package:barikafoods/constants/colors.dart';
import 'package:flutter/material.dart';

class Loginheading extends StatelessWidget {
  const Loginheading({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      child: Column(
        children: [
          Expanded(
            flex: 1,
            child: Container(
              padding: EdgeInsets.fromLTRB(40, 40, 0, 0),
              child: Row(children: [
                //Text('Eat In Africa')
              ]),
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              //padding: EdgeInsets.fromLTRB(180, 20, 180, 20),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(50),
                      topRight: Radius.circular(50)),
                  color: kmBackground),
              child: Padding(
                padding: EdgeInsets.fromLTRB(40, 0, 0, 0),
                child: Row(
                  children: [
                    /*Text(
                      'Mad',
                      style:
                          TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      width: 15,
                    ),
                    Text(
                      'Login',
                      style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: kPrimaryColor),
                    )*/
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
