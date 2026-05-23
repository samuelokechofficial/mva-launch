import 'package:flutter/material.dart';

import '../constants/colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/areaservice.dart';
import '../services/mainservice.dart';

class Restaurantinfo extends StatefulWidget {
  const Restaurantinfo({Key? key}) : super(key: key);

  @override
  State<Restaurantinfo> createState() => _RestaurantinfoState();
}

class _RestaurantinfoState extends State<Restaurantinfo> {
  late String thisArea = '';
  AreaService areaservice = AreaService();
  late String areaName = '';

  @override
  void initState() {
    super.initState();
    String thisarea = 'Kla';
    //upload();
    //getDataAndGoToHome();
    getUserArea();
    //getAreaName();
  }

  getUserArea() async {
    //SharedPreferences.setMockInitialValues({});
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? area = prefs.getString('area');
    //thisArea = area!;
    setState(() {
      thisArea = area ?? 'No foods here';
      //thisArea = 'Jja';
    });
  }

  Future<void> getAreaName() async {
    String? textResult = await areaservice.getLocation();
    await testGetLocation();
    await getRougeUserPosition();
    setState(() {
      //thisArea = textResult ?? 'Not Found';
      //thisArea = testArea;
      thisArea = rougeLocation;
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
                "Mad Categories",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          ),
          SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                  child: Text(
                    '2km',
                    style: TextStyle(
                        //color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500),
                  ),
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    //color: Color.fromARGB(255, 199, 199, 199),
                    color: kPrimaryColor,
                  )),
              SizedBox(width: 15),
              Text(
                //'$thisArea'.toUpperCase(),
                'Kampala'.toUpperCase(),
                //'$areaName'.toUpperCase(),
                style: TextStyle(
                  //color: Color.fromARGB(255, 199, 199, 199),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacer(),
              Icon(
                Icons.star_border_outlined,
                color: kPrimaryColor,
              ),
              Text(
                '4.7',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
