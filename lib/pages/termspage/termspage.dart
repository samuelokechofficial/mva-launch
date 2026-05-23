import 'package:barikafoods/services/mainservice.dart';
import 'package:flutter/material.dart';

import '../../constants/colors.dart';

class Termspage extends StatefulWidget {
  const Termspage({Key? key}) : super(key: key);

  @override
  _TermspageState createState() => _TermspageState();
}

class _TermspageState extends State<Termspage> {
  void goBack() async {
    try {
      Navigator.pop(context);
    } catch (err) {
      //
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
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
                      goBack();
                    },
                    child: Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                          shape: BoxShape.circle, color: kPrimaryColor),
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
                        'Terms',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                    ],
                  )
                ],
              ),
              SizedBox(
                height: 80,
              ),
              Expanded(
                  flex: 1,
                  child: SingleChildScrollView(
                      scrollDirection: Axis.vertical, child: Text(terms)))
            ],
          )),
    );
  }
}
