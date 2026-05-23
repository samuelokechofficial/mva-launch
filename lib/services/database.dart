import 'package:barikafoods/models/food.dart';
import 'package:barikafoods/services/mainservice.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class DatabaseService {
  final Query<Map<String, dynamic>> postsCollection =
      //FirebaseFirestore.instance.collection('posts')
      FirebaseFirestore.instance.collection(maincollection)
      //.where('location', isEqualTo: rougeLocation)
      //.where('filtere', isEqualTo: 'e')
      //.where(categoryType, isEqualTo: categoryVal)
      /*.where(categoryTypeSingle,
          isEqualTo:
              categoryValSingle)*/ /*.where(categoryDiscount, isGreaterThan: 0)*/;

  final Query<Map<String, dynamic>> cartCollection = FirebaseFirestore.instance
      .collection('users')
      .doc(userId)
      .collection('cart');

  final Query<Map<String, dynamic>> postquerysCollection = FirebaseFirestore
      .instance
      .collection('posts')
      .where('subcategory', isEqualTo: 'pizza');

  final CollectionReference locationsCollection =
      FirebaseFirestore.instance.collection('locations');

  final CollectionReference categoriesCollection =
      FirebaseFirestore.instance.collection('majorcategories');

  //check method for if the firebase is working
  Future checkTheDataBase() async {
    await Firebase.initializeApp();
    return postsCollection.count();
  }

  //map the itens from the snapshotstrem into our food model
  Iterable<Food> _foodListFromSnapShot(QuerySnapshot snapshot) {
    return snapshot.docs.map((doc) {
      return Food(
        id: doc['postid'] ?? '',
        name: doc['itemname'] ?? '',
        additional: doc['additional'] ?? '',
        price: doc['price'] ?? '',
        pictures: doc['picture'] ?? '',
        description: doc['description'] ?? '',
        discount: doc['discount'] ?? '',
        category: doc['category'] ?? '',
        authorid: doc['authorid'] ?? '',
        authorname: doc['authorname'] ?? '',
        authorpicture: doc['authorpicture'] ?? '',
      );
    }).toList();
  }

  //stream for items
  Stream<Iterable<Food>> get posts {
    return postsCollection.snapshots().map(_foodListFromSnapShot);
  }

  //check method for if the firebase is working
  Future checkThecartDataBase() async {
    await Firebase.initializeApp();
    return cartCollection.count();
  }

  //map the itens from the snapshotstrem into our food model
  Iterable<Cartfood> _cartfoodListFromSnapShot(QuerySnapshot snapshot) {
    return snapshot.docs.map((doc) {
      return Cartfood(
        id: doc['id'] ?? '',
        itemname: doc['itemname'] ?? '',
        price: doc['price'] ?? '',
        picture: doc['picture'] ?? '',
        quantity: doc['quantity'] ?? '',
        totalprice: doc['totalprice'] ?? '',
        seller: doc['seller'] ?? '',
        category: doc['category'] ?? '',
        discount: doc['discount'] ?? '',
      );
    }).toList();
  }

  //stream for items
  Stream<Iterable<Cartfood>> get cart {
    return cartCollection.snapshots().map(_cartfoodListFromSnapShot);
  }
  /*Stream<QuerySnapshot> get posts {
    return postsCollection.snapshots();
  }*/

  //stream for categories
  Stream<QuerySnapshot> get categories {
    return categoriesCollection.snapshots();
  }

  //stream for locations
  Stream<QuerySnapshot> get locations {
    return locationsCollection.snapshots();
  }
}
