import 'package:barikafoods/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';

import '../../services/mainservice.dart';
import '../home/homepage.dart';

import 'package:cloud_firestore/cloud_firestore.dart';

class ContainerListWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<QuerySnapshot>(
      future: FirebaseFirestore.instance.collection('madpartners').get(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        }

        if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        }

        List<ContainerItem> items = snapshot.data!.docs.map((doc) {
          return ContainerItem(
              imagePath: doc['picture'],
              name: doc['name'],
              fall: doc['fall'],
              value: doc['value']);
        }).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: items,
        );
      },
    );
  }
}

class ContainerItem extends StatefulWidget {
  final String imagePath;
  final String name;
  final String fall;
  final String value;

  const ContainerItem(
      {Key? key,
      required this.imagePath,
      required this.name,
      required this.fall,
      required this.value})
      : super(key: key);

  @override
  State<ContainerItem> createState() => _ContainerItemState();
}

class _ContainerItemState extends State<ContainerItem> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        if (widget.value == 'pizza') {
          //categoryType = 'category';
          //categoryVal = 'foods';
          categoryValsub = 'additional';
          categoryType = widget.fall;
          categoryVal = widget.value;
          await getCategorySubCategories(widget.name);
          setState(() {
            categoryValsub = 'additional';
            categoryType = widget.fall;
            categoryVal = widget.value;
            ;
          });
          //Navigator.pushNamed(context, '/home');
          gotopage(context, Homepage());
        } else {
          //categoryValsub = 'additional';
          categoryType = widget.fall;
          categoryVal = widget.value;
          await getCategorySubCategories(widget.name);
          setState(() {
            //categoryValsub = 'additional';
            categoryType = widget.fall;
            categoryVal = widget.value;
            ;
          });
          //Navigator.pushNamed(context, '/home');
          gotopage(context, Homepage());
        }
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
                widget.imagePath,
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
                  widget.name,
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
                    'Tech',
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
}














/*class Madpartners extends StatelessWidget {
  const Madpartners({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<QuerySnapshot>(
      future: FirebaseFirestore.instance.collection('madpartners').get(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        }

        if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        }

        List<Partner> items = snapshot.data!.docs.map((doc) {
          return Partner(
              name: doc['name'],
              fall: doc['fall'],
              value: doc['value'],
              imagepath: doc['picture']);
        }).toList();

        items.shuffle();

        //list here
        return Scaffold(
          body: Padding(
            padding: EdgeInsets.fromLTRB(25, 0, 25, 0),
            child: ListView.builder(
              //itemCount: foods?.length ?? 0,
              itemCount: items?.length ?? 0,
              itemBuilder: (context, index) {
                //print(index);
                //return Foodtile(food: foods!.elementAt(index));
                return Madpartnerscontainer(partner: items!.elementAt(index));
              },
            ),
          ),
        );
      },
    );
  }
}

class Partner {
  final String name;
  final String fall;
  final String value;
  final String imagepath;

  Partner(
      {required this.name,
      required this.fall,
      required this.value,
      required this.imagepath});
}

class Madpartnerscontainer extends StatefulWidget {
  final Partner partner;
  const Madpartnerscontainer({Key? key, required this.partner})
      : super(key: key);

  @override
  _MadpartnerscontainerState createState() => _MadpartnerscontainerState();
}

class _MadpartnerscontainerState extends State<Madpartnerscontainer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(8.0),
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Text(
        widget.partner.name,
        style: TextStyle(
          fontSize: 18.0,
          fontWeight: FontWeight.bold,
          color: kPrimaryColor,
        ),
      ),
    );
  }
}*/
