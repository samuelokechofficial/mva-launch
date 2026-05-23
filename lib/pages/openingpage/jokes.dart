import 'package:barikafoods/constants/colors.dart';
import 'package:barikafoods/services/mainservice.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Jokes extends StatefulWidget {
  //const Jokes({Key? key}) : super(key: key);
  final int targetJoke;
  Jokes(this.targetJoke);

  @override
  _JokesState createState() => _JokesState(targetJoke);
}

class _JokesState extends State<Jokes> {
  List jokes = [
    "Why did the doughnut visit the dentist? Because it needed a filling.!",
    "Can you tell the difference between a donut and a pizza?  Yes, a pizza can feed the whole family.",
    "Wearing a turtleneck is like getting strangled by a really weak guy all day.",
    "Let’s get started. Do you want to hear a joke about pizza?  Never mind, it’s way too cheesy.",
    "The fact that you can accidentally make a person but you can’t accidentally make a pizza is a pity. Who decided that?",
    "Friend of mine used to take his iron to his job at the telephone exchange.He was a smooth operator.",
    "What type of person doesn’t love pizza?  A: Weir-dough.",
    "Why do dogs chew on ? Because they have a taste for fashion.",
  ];
  final int targetJoke;
  _JokesState(this.targetJoke);
  @override
  Widget build(BuildContext context) {
    jokes.shuffle();
    return Container(
      child: Padding(
        padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top + 25,
            left: 25,
            right: 25,
            bottom: 0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              //backgroundImage: AssetImage('assets/joke1.jpeg'),
              backgroundImage: AssetImage('assets/llgif.gif'),
              /*backgroundImage: NetworkImage(
                  'https://firebasestorage.googleapis.com/v0/b/turnapp-cf852.appspot.com/o/lgif.gif?alt=media&token=e25a9464-26e6-4313-ab3a-bfa1a506601a'),*/
              backgroundColor: kPrimaryColor,
              radius: 22,
            ),
            SizedBox(
              width: 20,
            ),
            Container(
              width: 250,
              child: Text(
                /*"Hi " +
                    rname +*/
                //"Why did the doughnut visit the dentist? Because it needed a filling.!",
                this.jokes[targetJoke],
                style: TextStyle(fontWeight: FontWeight.w400, fontSize: 17),
                softWrap: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
