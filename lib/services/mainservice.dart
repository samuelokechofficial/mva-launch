import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Mainservice {
  //Position currentposition
  String uid = '';
  String area = '';
  String fall = 'category';
  String category = 'fastfoods';
  double latitude = 0.0;
  double longitude = 0.0;

  final Query<Map<String, dynamic>> areasCollection = FirebaseFirestore.instance
      .collection('posts'); /*.where(fall, isEqualTo: category);*/

  Future getUserPosition() async {
    LocationPermission permission;
    //check for permission first
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        //we'll find a way of telling the user to give us access to the ltion
        //permission = await Geolocator.requestPermission(); //to ask again
      }
    }
    //This is if permission is denied forever
    if (permission == LocationPermission.deniedForever) {
      //we'll find a way of telling the user to give us access to the ltion
      //permission = await Geolocator.requestPermission(); //to ask again
    }
    /*if (permission == LocationPermission.always ||
        permission == LocationPermission.always) {
    }*/
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    var lat = position.latitude;
    var lon = position.longitude;
    print(lat.toInt());
    print(lon.toInt());
    return position.latitude;
  }

  getUserArea(lat, lon) async {
    /*Firebase.initializeApp();
    Query<Map<String, dynamic>> areasCollection = FirebaseFirestore.instance
        .collection('locations')
        .where(lat, isGreaterThan: 'latstart')
        .where(lat, isLessThan: 'latend')
        .where(lon, isGreaterThan: 'lonstart')
        .where(lon, isLessThan: 'lonend');*/
    print(lat + ' ' + lon);
  }
}

String userId = '';
String thisAppVersion = '1.0.0';
String rougeLocation = 'No foods here';
String categoryType = 'category';
String categoryVal = 'foods';
String uhomecat = 'foods';
String categoryTypeSingle = 'usedperiod';
String categoryValSingle = 'none';
String categoryValsub = '';
String categoryDiscount = 'discount';
int categoryDiscountNumber = 0;
List myFavorites = [];
List categorySubCategories = ['all'];
List madjokes = [''];
List usCart = [];
int usCartTotalCost = 0;
int usCartItemNumber = 0;
int moneyPromo = 0;
List<dynamic> itemPromos = [];
List rougeLocationCategories = ['all'];
String currency = 'USh';
String madcurrency = 'USh';
double orderlat = 0;
double orderlon = 0;
String recieverId = '';
String rname = '';
String rphone = '';
String rtoken = '';
double vieworderlat = 0;
double vieworderlon = 0;
String maincollection = 'posts';

getFavorites() async {
  await Firebase.initializeApp();
  QuerySnapshot snapshot = await FirebaseFirestore.instance
      .collection('users')
      .doc(userId)
      .collection('favorites')
      .get();
  //usCartItemNumber = snapshot.size;
  snapshot.docs.forEach((doc) {
    myFavorites.add(doc['postid']);
    //totalCost = (totalCost! + doc['totalprice']) as int?;
  });
  print(myFavorites);
}

Future getRougeUserPosition() async {
  await Firebase.initializeApp();
  LocationPermission permission;
  //check for permission first
  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      //
    }
  }
  //This is if permission is denied forever
  if (permission == LocationPermission.deniedForever) {
    //
  }

  Position position = await Geolocator.getCurrentPosition(
      forceAndroidLocationManager: true,
      desiredAccuracy: LocationAccuracy.bestForNavigation);
  var lat = position.latitude;
  var lon = position.longitude;
  //rougeLocation = position.latitude.toString();
  QuerySnapshot snapshot =
      await FirebaseFirestore.instance.collection('locations').get();
  snapshot.docs.forEach((doc) async {
    double latstart = doc['minlat'];
    double latend = doc['maxlat'];
    double lonstart = doc['minlon'];
    double lonend = doc['maxlon'];
    if (position.latitude >= latstart &&
        position.latitude <= latend &&
        position.longitude >= lonstart &&
        position.longitude <= lonend) {
      print(doc['name']);
      rougeLocation = 'Kampala'; //doc['name'];
      await getLocationCategories(doc['name']);
      //return doc['name'];
    }
  });
}

getLocationCategories(location) async {
  print('testing');
  await Firebase.initializeApp();
  QuerySnapshot snapshot = await FirebaseFirestore.instance
      .collection('locations')
      .where('name', isEqualTo: location)
      .get();
  snapshot.docs.forEach((doc) async {
    List cats = doc['categories'];
    currency = doc['currency'];
    rougeLocationCategories = cats;
    print(doc['categories']);
  });
}

getCategorySubCategories(madcategory) async {
  print('testing');
  await Firebase.initializeApp();
  QuerySnapshot snapshot = await FirebaseFirestore.instance
      .collection('uhomecategories')
      .where('name', isEqualTo: madcategory)
      .get();
  snapshot.docs.forEach((doc) async {
    List cats = doc['categories'];
    //currency = doc['currency'];
    categorySubCategories = cats;
    print(doc['categories']);
  });
}

getJokes() async {
  print('testing');
  await Firebase.initializeApp();
  QuerySnapshot snapshot =
      await FirebaseFirestore.instance.collection('madjokes').get();
  snapshot.docs.forEach((doc) async {
    List cats = doc['categories'];
    //currency = doc['currency'];
    categorySubCategories = cats;
    print(doc['categories']);
  });
}

getCurrentposition() async {
  LocationPermission permission;
  //check for permission first
  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      //
    }
  }
  //This is if permission is denied forever
  if (permission == LocationPermission.deniedForever) {
    //
  }

  Position position = await Geolocator.getCurrentPosition(
      forceAndroidLocationManager: true,
      desiredAccuracy: LocationAccuracy.bestForNavigation);
  orderlat = position.latitude;
  orderlon = position.longitude;
  recieverId = userId;
}

void gotopage(context, Widget page) {
  Navigator.push(
    context,
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) {
        return page; // Replace with your actual home page widget
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0); // Adjust as needed
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        var tween =
            Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

        var offsetAnimation = animation.drive(tween);

        return SlideTransition(
          position: offsetAnimation,
          child: child,
        );
      },
    ),
  );
}

generateId() async {
  print('test generate id');
  CollectionReference collection =
      FirebaseFirestore.instance.collection('gulla');
  DocumentReference docref = collection.doc();
  String theGotId = docref.id;
  print(theGotId);
  return theGotId;
  /*CollectionReference collection =
          await FirebaseFirestore.instance.collection('gulla');
      DocumentReference document = await collection.doc();
      String uniqueId = document.id;*/
}

getCartItemNumberAndTotalCost() async {
  if (userId == null || userId == '') {
    //
  } else {
    print('Getting cart total cost and item number');
    int? totalCost = 0;
    int? totalquantity = 0;
    await Firebase.initializeApp();
    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('cart')
        .get();
    //usCartItemNumber = snapshot.size;
    print(usCartItemNumber);
    snapshot.docs.forEach((doc) {
      usCart.add(doc);
      totalCost = (totalCost! + doc['totalprice']) as int?;
      totalquantity = (totalquantity! + doc['quantity']) as int?;
    });
    usCartItemNumber = totalquantity!;
    usCartTotalCost = totalCost!;
    print(usCartTotalCost);
    print(usCartItemNumber);
    //print(usCart);
  }
}

checkForUpDate() async {
  await Firebase.initializeApp();
  DocumentSnapshot snapshot =
      await FirebaseFirestore.instance.collection('gulla').doc('gulla').get();
  //dynamic updateVersion = await snapshot.data() ?? ['barikafoodsversion'];
  dynamic updateVersion = snapshot.get('barikafoodsversion');
  return updateVersion;
  /*if (updateVersion != thisAppVersion) {
    return false;
  } else {
    return true;
  }*/
}

getUsCartItemNumber() {
  return usCartItemNumber;
}

getUsCartTotalCost() {
  return usCartTotalCost;
}

var terms = """ Terms and Conditions
Welcome to Barikafoods!
These terms and conditions outline the rules and regulations for the use of Barika Foods's Website, located at barikaonline.com.
By accessing this website, we assume you accept these terms and conditions. Do not continue to use Barikaonlinefoods if you do not agree to take all of the terms and conditions stated on this page.
Cookies:
The website uses cookies to help personalize your online experience. By accessing Barikaonlinefoods, you agreed to use the required cookies.
A cookie is a text file that is placed on your hard disk by a web page server. Cookies cannot be used to run programs or deliver viruses to your computer. Cookies are uniquely assigned to you and can only be read by a web server in the domain that issued the cookie to you.
We may use cookies to collect, store, and track information for statistical or marketing purposes to operate our website. You have the ability to accept or decline optional Cookies. There are some required Cookies that are necessary for the operation of our website. These cookies do not require your consent as they always work. Please keep in mind that by accepting required Cookies, you also accept third-party Cookies, which might be used via third-party provided services if you use such services on our website, for example, a video display window provided by third parties and integrated into our website.
License:
Unless otherwise stated, Barika Foods and/or its licensors own the intellectual property rights for all material on Barikaonlinefoods. All intellectual property rights are reserved. You may access this from Barikaonlinefoods for your own personal use subjected to restrictions set in these terms and conditions.
You must not:
* Copy or republish material from Barikaonlinefoods
* Sell, rent, or sub-license material from Barikaonlinefoods
* Reproduce, duplicate or copy material from Barikaonlinefoods
* Redistribute content from Barikaonlinefoods
This Agreement shall begin on the date hereof.
Parts of this website offer users an opportunity to post and exchange opinions and information in certain areas of the website. Barika Foods does not filter, edit, publish or review Comments before their presence on the website. Comments do not reflect the views and opinions of Barika Foods, its agents, and/or affiliates. Comments reflect the views and opinions of the person who posts their views and opinions. To the extent permitted by applicable laws, Barika Foods shall not be liable for the Comments or any liability, damages, or expenses caused and/or suffered as a result of any use of and/or posting of and/or appearance of the Comments on this website.
Barika Foods reserves the right to monitor all Comments and remove any Comments that can be considered inappropriate, offensive, or causes breach of these Terms and Conditions.
You warrant and represent that:
* You are entitled to post the Comments on our website and have all necessary licenses and consents to do so;
* The Comments do not invade any intellectual property right, including without limitation copyright, patent, or trademark of any third party;
* The Comments do not contain any defamatory, libelous, offensive, indecent, or otherwise unlawful material, which is an invasion of privacy.
* The Comments will not be used to solicit or promote business or custom or present commercial activities or unlawful activity.
You hereby grant Barika Foods a non-exclusive license to use, reproduce, edit and authorize others to use, reproduce and edit any of your Comments in any and all forms, formats, or media.
Hyperlinking to our Content:
The following organizations may link to our Website without prior written approval:
* Government agencies;
* Search engines;
* News organizations;
* Online directory distributors may link to our Website in the same manner as they hyperlink to the Websites of other listed businesses; and
* System-wide Accredited Businesses except soliciting non-profit organizations, charity shopping malls, and charity fundraising groups which may not hyperlink to our Web site.
These organizations may link to our home page, to publications, or to other Website information so long as the link: (a) is not in any way deceptive; (b) does not falsely imply sponsorship, endorsement, or approval of the linking party and its products and/or services; and (c) fits within the context of the linking party's site.
We may consider and approve other link requests from the following types of organizations:
* commonly-known consumer and/or business information sources;
* dot.com community sites;
* associations or other groups representing charities;
* online directory distributors;
* internet portals;
* accounting, law, and consulting firms; and
* educational institutions and trade associations.
We will approve link requests from these organizations if we decide that: (a) the link would not make us look unfavorably to ourselves or to our accredited businesses; (b) the organization does not have any negative records with us; (c) the benefit to us from the visibility of the hyperlink compensates the absence of Barika Foods; and (d) the link is in the context of general resource information.
These organizations may link to our home page so long as the link: (a) is not in any way deceptive; (b) does not falsely imply sponsorship, endorsement, or approval of the linking party and its products or services; and (c) fits within the context of the linking party's site.
If you are one of the organizations listed in paragraph 2 above and are interested in linking to our website, you must inform us by sending an e-mail to Barika Foods. Please include your name, your organization name, contact information as well as the URL of your site, a list of any URLs from which you intend to link to our Website, and a list of the URLs on our site to which you would like to link. Wait 2-3 weeks for a response.
Approved organizations may hyperlink to our Website as follows:
* By use of our corporate name; or
* By use of the uniform resource locator being linked to; or
* Using any other description of our Website being linked to that makes sense within the context and format of content on the linking party's site.
No use of Barika Foods's logo or other artwork will be allowed for linking absent a trademark license agreement.
Content Liability:
We shall not be held responsible for any content that appears on your Website. You agree to protect and defend us against all claims that are raised on your Website. No link(s) should appear on any Website that may be interpreted as libelous, obscene, or criminal, or which infringes, otherwise violates, or advocates the infringement or other violation of, any third party rights.
Reservation of Rights:
We reserve the right to request that you remove all links or any particular link to our Website. You approve to immediately remove all links to our Website upon request. We also reserve the right to amend these terms and conditions and its linking policy at any time. By continuously linking to our Website, you agree to be bound to and follow these linking terms and conditions.
Removal of links from our website:
If you find any link on our Website that is offensive for any reason, you are free to contact and inform us at any moment. We will consider requests to remove links, but we are not obligated to or so or to respond to you directly.
We do not ensure that the information on this website is correct. We do not warrant its completeness or accuracy, nor do we promise to ensure that the website remains available or that the material on the website is kept up to date.
Disclaimer:
To the maximum extent permitted by applicable law, we exclude all representations, warranties, and conditions relating to our website and the use of this website. Nothing in this disclaimer will:
* limit or exclude our or your liability for death or personal injury;
* limit or exclude our or your liability for fraud or fraudulent misrepresentation;
* limit any of our or your liabilities in any way that is not permitted under applicable law; or
* exclude any of our or your liabilities that may not be excluded under applicable law.
The limitations and prohibitions of liability set in this Section and elsewhere in this disclaimer: (a) are subject to the preceding paragraph; and (b) govern all liabilities arising under the disclaimer, including liabilities arising in contract, in tort, and for breach of statutory duty.
As long as the website and the information and services on the website are provided free of charge, we will not be liable for any loss or damage of any nature.
""";
