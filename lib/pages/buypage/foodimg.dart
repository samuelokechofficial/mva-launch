import 'package:barikafoods/constants/colors.dart';
import 'package:barikafoods/models/food.dart';
import 'package:flutter/material.dart';

class Foodimg extends StatefulWidget {
  final Food food;
  Foodimg(this.food);

  @override
  State<Foodimg> createState() => _FoodimgState();
}

class _FoodimgState extends State<Foodimg> {
  bool isExpanded = true;
  double rotationAngle = 0.0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(milliseconds: 20), () {
      setState(() {
        isExpanded = false;
      });
    });
    Future.delayed(Duration(milliseconds: 400), () {
      setState(() {
        //rotationAngle = 260.0;
      });
    });
  }

  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 1000),
      curve: Curves.fastOutSlowIn,
      height: isExpanded ? 400 : 250,
      //transform: Matrix4.rotationZ(rotationAngle * (3.1415927 / 180)),
      child: Stack(
        children: [
          Column(
            children: [
              Expanded(
                flex: 1,
                child: Container(),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(50),
                          topRight: Radius.circular(50)),
                      color: kmBackground),
                ),
              )
            ],
          ),
          Align(
            alignment: Alignment.center,
            child: AnimatedContainer(
              duration: Duration(milliseconds: 1000),
              curve: Curves.fastOutSlowIn,
              transform: Matrix4.rotationZ(rotationAngle * (3.1415927 / 180)),
              margin: EdgeInsets.all(15),
              width: 250,
              height: 250,
              decoration: BoxDecoration(shape: BoxShape.circle, boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.8),
                  offset: Offset(-1, 10),
                  blurRadius: 10,
                )
              ]),
              /*child: Image(
                image: NetworkImage(widget.food.pictures[0]),
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),*/
              child: CircleAvatar(
                //backgroundImage: AssetImage('assets/pizza.jpg'),
                backgroundImage: NetworkImage(widget.food.pictures[0]),
                backgroundColor: kPrimaryColor,
                radius: 100,
              ),
            ),
            /*child: Container(
              child: Image.asset(
                'assets/pizza.jpg',
                fit: BoxFit.cover,
              ),
            ),*/
          )
        ],
      ),
    );
  }
}

class Otherimg extends StatefulWidget {
  final Food food;
  Otherimg(this.food);

  @override
  State<Otherimg> createState() => _OtherimgState();
}

class _OtherimgState extends State<Otherimg> {
  bool isExpanded = true;
  double rotationAngle = 0.0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(milliseconds: 20), () {
      setState(() {
        isExpanded = false;
      });
    });
    Future.delayed(Duration(milliseconds: 400), () {
      setState(() {
        //rotationAngle = 260.0;
      });
    });
  }

  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 1000),
      curve: Curves.fastOutSlowIn,
      height: isExpanded ? 400 : 250,
      //transform: Matrix4.rotationZ(rotationAngle * (3.1415927 / 180)),
      child: Stack(
        children: [
          /*Column(
            children: [
              Expanded(
                flex: 1,
                child: Container(),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(50),
                          topRight: Radius.circular(50)),
                      color: kmBackground),
                ),
              )
            ],
          ),*/
          Align(
            alignment: Alignment.center,
            child: AnimatedContainer(
              duration: Duration(milliseconds: 1000),
              curve: Curves.fastOutSlowIn,
              transform: Matrix4.rotationZ(rotationAngle * (3.1415927 / 180)),
              margin: EdgeInsets.all(15),
              width: 350,
              height: 350,
              decoration: BoxDecoration(shape: BoxShape.circle, boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.8),
                  offset: Offset(-1, 10),
                  blurRadius: 10,
                )
              ]),
              child: Image(
                image: NetworkImage(widget.food.pictures[0]),
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
              /*child: CircleAvatar(
                //backgroundImage: AssetImage('assets/pizza.jpg'),
                backgroundImage: NetworkImage(widget.food.pictures[0]),
                backgroundColor: kPrimaryColor,
                radius: 100,
              ),*/
            ),
            /*child: Container(
              child: Image.asset(
                'assets/pizza.jpg',
                fit: BoxFit.cover,
              ),
            ),*/
          )
        ],
      ),
    );
  }
}
