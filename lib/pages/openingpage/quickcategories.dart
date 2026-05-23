import 'package:barikafoods/constants/colors.dart';
import 'package:barikafoods/pages/home/homepage.dart';
import 'package:barikafoods/services/mainservice.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Quickcategories extends StatelessWidget {
  const Quickcategories({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    /*List<Map<String, dynamic>> categories = [
      'icon': Icons.
    ];*/
    return FutureBuilder<QuerySnapshot>(
      future: FirebaseFirestore.instance.collection('madmenucategories').get(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        }

        if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        }

        List<madmenucat> cats = snapshot.data!.docs.map((doc) {
          return madmenucat(
              name: doc['name'],
              fall: doc['fall'],
              value: doc['value'],
              iconname: doc['iconname']);
        }).toList();

        return Container(
          padding: EdgeInsets.fromLTRB(20, 20, 20, 0),
          height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: cats.length,
            itemBuilder: (context, index) {
              return QuickCategoryItem(getIconData(cats[index].iconname),
                  cats[index].name, cats[index]);
            },
          ),
        );
      },
    );
  }
}

IconData getIconData(String firestoreIconString) {
  // Define a mapping between Firestore icon strings and IconData
  Map<String, IconData> iconDataMap = {
    'checkroom_outlined': Icons.checkroom_outlined,
    'extension_outlined': Icons.extension_outlined,
    'local_pizza_outlined': Icons.local_pizza_outlined,
    'phone_iphone_outlined': Icons.phone_iphone_outlined,
    'confirmation_num_outlined': Icons.confirmation_num_outlined,
    // Add more mappings as needed
  };

  // Return the corresponding IconData or a default value if not found
  return iconDataMap[firestoreIconString] ?? Icons.error;
}

class madmenucat {
  final String name;
  //final String imagePath;
  final String iconname;
  final String fall;
  final String value;

  madmenucat({
    required this.name,
    required this.iconname,
    required this.fall,
    required this.value,
  });
}

class QuickCategoryItem extends StatefulWidget {
  final IconData iconData;
  final String itemName;
  final madmenucat cat;

  QuickCategoryItem(this.iconData, this.itemName, this.cat);

  @override
  State<QuickCategoryItem> createState() => _QuickCategoryItemState();
}

class _QuickCategoryItemState extends State<QuickCategoryItem> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        if (widget.cat.name == 'Puzzle' || widget.cat.name == 'Promos') {
          //
        } else {
          if (widget.cat.value == 'pizza') {
            //categoryType = 'category';
            //categoryVal = 'foods';
            categoryValsub = 'additional';
            categoryType = widget.cat.fall;
            categoryVal = widget.cat.value;
            await getCategorySubCategories(widget.cat.name);
            setState(() {
              categoryValsub = 'additional';
              categoryType = widget.cat.fall;
              categoryVal = widget.cat.value;
              ;
            });
            //Navigator.pushNamed(context, '/home');
            gotopage(context, Homepage());
          } else {
            //categoryValsub = 'additional';
            categoryType = widget.cat.fall;
            categoryVal = widget.cat.value;
            await getCategorySubCategories(widget.cat.name);
            setState(() {
              //categoryValsub = 'additional';
              categoryType = widget.cat.fall;
              categoryVal = widget.cat.value;
              ;
            });
            //Navigator.pushNamed(context, '/home');
            gotopage(context, Homepage());
          }
        }
      },
      child: Container(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.symmetric(horizontal: 8.0),
              padding: EdgeInsets.all(8.0),
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: kPrimaryColor.withOpacity(1.0),
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Icon(
                widget.iconData,
                size: 44.0,
                color: Colors.black,
              ),
              //child: SvgP,
            ),
            SizedBox(
              height: 5,
            ),
            Text(
              widget.itemName,
              style: TextStyle(
                fontSize: 14.0,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
