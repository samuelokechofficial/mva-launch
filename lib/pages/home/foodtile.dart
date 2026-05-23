import 'package:barikafoods/constants/colors.dart';
import 'package:barikafoods/models/food.dart';
import 'package:barikafoods/pages/buypage/buypage.dart';
import 'package:barikafoods/pages/buypage/otherbuypage.dart';
import 'package:barikafoods/services/mainservice.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'foodslist.dart';

class Foodtile extends StatelessWidget {
  //const Foodtile({Key? key, required food}) : super(key: key);
  final Food food;
  Foodtile({required this.food});

  addToFavorites() async {
    Firebase.initializeApp();
    dynamic itemData = {
      'id': food.id,
      'itemname': food.name,
      'additional': food.additional,
      'price': food.price,
      'picture': food.pictures,
      'description': food.description,
      'quantity': 1,
      'totalprice': food.price,
      'seller': food.authorid,
      'category': food.category,
      'discount': food.discount
    };
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .collection('favorites')
          .doc(food.id)
          .set({
        'itemname': food.name,
        'picture': food.pictures,
        'postid': food.id,
        'additional': food.additional,
        'price': food.price,
        'description': food.description,
        'category': food.category,
        'discount': food.discount,
        'authorid': food.authorid,
        'authorname': food.authorname,
        'authorpicture': food.authorpicture
      });
      getFavorites();
      print('Added to favorites');
    } catch (err) {
      print(food.id);
      print('Error adding to favorites: $err');
    }
  }

  @override
  Widget build(BuildContext context) {
    /*return Padding(
      padding: EdgeInsets.only(top: 8.0),
      child: Card(
        margin: EdgeInsets.fromLTRB(20, 6, 20, 0),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: kPrimaryColor,
            radius: 25,
            backgroundImage: NetworkImage(food.pictures.elementAt(0)),
          ),
          title: Text(food.name),
          subtitle: Text(
            food.additional,
            style: TextStyle(color: kPrimaryColor),
          ),
        ),
      ),
    );*/
    /*return GestureDetector(
      onTap: () {
        //Navigator.pushNamed(context, '/buy');
        Navigator.of(context)
            .push(MaterialPageRoute(builder: (context) => Buypage(food: food)));
      },
      child: Container(
        margin: EdgeInsets.fromLTRB(0, 0, 0, 10),
        padding: EdgeInsets.all(8),
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: Colors.white,
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(food.pictures.elementAt(0)),
              backgroundColor: kPrimaryColor,
              radius: 50,
            ),
            SizedBox(
              width: 20,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  food.name,
                  softWrap: true,
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  food.additional,
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  'USH ${food.price}',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontSize: 18),
                ),
              ],
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Spacer(),
                GestureDetector(
                    onTap: () {
                      addToFavorites();
                    },
                    //child: Icon(Icons.favorite_outline)
                    child: checkIfFavorite(food.id)),
                //Spacer(),
                //Icon(Icons.navigate_next_sharp),
                //Spacer(),
                //Icon(Icons.add_outlined),
              ],
            ),
          ],
        ),
      ),
    );*/

    return GestureDetector(
      onTap: () async {
        //Navigator.pushNamed(context, '/buy');
        /*Navigator.of(context)
            .push(MaterialPageRoute(builder: (context) => Buypage(food: food)));*/
        gotopage(context, Otherbuypage(food: food));
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 20.0),
        height: 240,
        width: 380,
        decoration: BoxDecoration(
          //color: kPrimaryColor.withOpacity(0.0),
          color: Colors.white.withOpacity(1.0),
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20)),
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20), topRight: Radius.circular(20)),
              child: Image.network(
                food.pictures.elementAt(0),
                width: double.infinity,
                height: 160,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 8.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: 10,
                ),
                Text(
                  food.name,
                  style: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Spacer(),
                Container(
                  padding: EdgeInsets.fromLTRB(5, 5, 5, 5),
                  decoration: BoxDecoration(
                    color: kPrimaryColor.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(0),
                  ),
                  child: Text(
                    //'UGX  ${widget.food?.price ?? 0}',
                    'Rent',
                    style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        fontWeight: FontWeight.w700),
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: 10,
                ),
                Icon(
                  Icons.moped_outlined,
                  color: Color.fromARGB(255, 99, 99, 0),
                ),
                SizedBox(
                  width: 10,
                ),
                Text(
                  //widget.name,
                  'USh 2,000 .',
                  style: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.w400,
                    color: Color.fromARGB(255, 99, 99, 0),
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                Text(
                  //widget.name,
                  '20-30 min',
                  style: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Spacer(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Icon checkIfFavorite(String id) {
    if (myFavorites.contains(id)) {
      return Icon(
        Icons.favorite,
        color: kPrimaryColor,
      );
    } else {
      return Icon(Icons.favorite_outline);
    }
  }
}
