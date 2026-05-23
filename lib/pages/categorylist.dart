import 'package:barikafoods/constants/colors.dart';
import 'package:flutter/material.dart';

class Categorylist extends StatelessWidget {
  final int selected;
  final Function callback;
  final List categories;
  Categorylist(this.selected, this.callback, this.categories);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      padding: EdgeInsets.symmetric(vertical: 30),
      child: ListView.separated(
          padding: EdgeInsets.symmetric(horizontal: 30),
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) => GestureDetector(
                onTap: () => callback(index),
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: selected == index ? kPrimaryColor : Colors.white,
                  ),
                  child: Text(
                    categories[index].toString().toUpperCase(),
                    style: TextStyle(
                        fontWeight: FontWeight.bold, letterSpacing: 2.0),
                  ),
                ),
              ),
          separatorBuilder: (_, index) => SizedBox(
                width: 20,
              ),
          itemCount: categories.length),
    );
  }
}
