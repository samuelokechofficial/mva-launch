import 'package:barikafoods/constants/colors.dart';
import 'package:barikafoods/models/food.dart';
import 'package:barikafoods/pages/buypage/foodquantity.dart';
import 'package:flutter/material.dart';

class Fooddetail extends StatelessWidget {
  final Food food;
  Fooddetail(this.food);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(25, 25, 25, 25),
      color: kmBackground,
      child: Column(
        children: [
          Text(
            food.name,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
          SizedBox(
            height: 15,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              buildIconText(Icons.location_pin, Colors.blue, 'Kampala'),
              buildIconText(Icons.star_outline_outlined, kPrimaryColor, '4.7'),
              buildIconText(Icons.bolt_outlined, Colors.red, 'Lite'),
            ],
          ),
          SizedBox(
            height: 30,
          ),
          Foodquantity(food),
          SizedBox(
            height: 30,
          ),
          Row(
            children: [
              Text(
                'Description',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              )
            ],
          ),
          SizedBox(
            height: 0,
          ),
          Container(
            padding: EdgeInsets.all(25),
            child: Text(
              food.description + food.additional,
              softWrap: true,
            ),
            height: 100,
          ),
          SizedBox(
            height: 60,
          ),
        ],
      ),
    );
  }

  Widget buildIconText(IconData icon, Color color, String text) {
    return Row(
      children: [
        Icon(
          icon,
          color: color,
          size: 20,
        ),
        Text(
          text,
          style: TextStyle(fontSize: 16),
        )
      ],
    );
  }
}
