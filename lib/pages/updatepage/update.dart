import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io' show Platform;

import '../../constants/colors.dart';

class Update extends StatefulWidget {
  const Update({Key? key}) : super(key: key);

  @override
  _UpdateState createState() => _UpdateState();
}

class _UpdateState extends State<Update> {
  String androidLink =
      'https://play.google.com/store/apps/details?id=com.goola.shoppingapp&hl=en&gl=US';
  String iosLink =
      'https://play.google.com/store/apps/details?id=com.atx.ataraxis&hl=en&gl=US';

  void goToUpdateLink() async {
    /*// ignore: deprecated_member_use
    if (await canLaunch(androidLink)) {
      // ignore: deprecated_member_use
      await launch(androidLink);
    } else {
      throw 'Could not launch $androidLink';
    }*/
    if (Platform.isAndroid) {
      // ignore: deprecated_member_use
      if (await canLaunch(androidLink)) {
        // ignore: deprecated_member_use
        await launch(androidLink);
      } else {
        throw 'Could not launch $androidLink';
      }
    } else if (Platform.isIOS) {
      // ignore: deprecated_member_use
      if (await canLaunch(iosLink)) {
        // ignore: deprecated_member_use
        await launch(iosLink);
      } else {
        throw 'Could not launch $iosLink';
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('New App Version Available'),
              SizedBox(
                height: 20,
              ),
              GestureDetector(
                onTap: () => {goToUpdateLink()},
                child: Container(
                  width: 300,
                  height: 60,
                  padding: EdgeInsets.fromLTRB(85, 15, 0, 0),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: kPrimaryColor),
                  child: Text(
                    'Update Now',
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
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
