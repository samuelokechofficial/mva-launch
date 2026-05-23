import 'package:flutter/material.dart';

import '../constants/colors.dart';

class Customappbar extends StatelessWidget {
  final IconData leftIcon;
  final IconData rightIcon;
  final Function? leftCallback;
  final Function? rightCallback;

  Customappbar(this.leftIcon, this.rightIcon,
      {this.leftCallback, this.rightCallback});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + 10, left: 25, right: 25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            //onTap: () {Navigator.pop(context);},
            //onTap: leftCallback != null ? () => leftCallback!() : null,
            onTap: () => leftCallback?.call() ?? () => {},
            child: buildIcon(icon: leftIcon),
          ),
          GestureDetector(
              onTap: () => rightCallback?.call() ?? () => {},
              child: buildIcon(icon: rightIcon)),
        ],
      ),
    );
  }
}

class buildIcon extends StatelessWidget {
  const buildIcon({
    super.key,
    required this.icon,
  });

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(shape: BoxShape.circle, color: kPrimaryColor),
      child: Icon(
        icon,
        color: Colors.white,
        //size: 30,
      ),
    );
  }
}

class Customlabeledappbar extends StatelessWidget {
  final IconData leftIcon;
  final IconData rightIcon;
  final Function? leftCallback;
  final Function? rightCallback;
  final String thelabel;

  Customlabeledappbar(
    this.leftIcon,
    this.rightIcon,
    this.thelabel, {
    this.leftCallback,
    this.rightCallback,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + 10, left: 25, right: 25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          GestureDetector(
            //onTap: () {Navigator.pop(context);},
            //onTap: leftCallback != null ? () => leftCallback!() : null,
            onTap: () => leftCallback?.call() ?? () => {},
            child: buildIcon(icon: leftIcon),
          ),
          SizedBox(
            width: 25,
          ),
          Text(
            thelabel!,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          Spacer(),
          GestureDetector(
              onTap: () => rightCallback?.call() ?? () => {},
              child: buildIcon(icon: rightIcon)),
        ],
      ),
    );
  }
}
