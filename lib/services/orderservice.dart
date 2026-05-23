import 'package:barikafoods/services/mainservice.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Theorder {
  String id;
  String displayid;
  String buyerid;
  List items;
  int itemCount;
  String paymentsystem = 'ondelivery';
  Deladress deliveryaddress = new Deladress();
  int totalcost;
  String paymentStatus = "Pay on delivery";
  String timestamp = FieldValue.serverTimestamp().toString();
  int date = DateTime.now().hashCode;
  String validation = "incomplete";
  String box = "food";
  String weight = "none";
  String deliverycode = "code";
  String volume = "none";
  int deadline = 15;
  String deliverysubcription = "none";
  int deliveryfee = 0;
  String deliveryid;
  String deliverystatus = "pending";
  int deliverydate = DateTime.now().hashCode;

  Theorder(
      /*this.id,
    this.displayid,
    this.buyerid,
    this.items,
    this.itemCount,
    this.totalcost,
    this.deliveryid,*/
      {required this.id,
      required this.displayid,
      required this.buyerid,
      required this.items,
      required this.itemCount,
      required this.totalcost,
      required this.deliveryid});

  get deliverydeliverydescription => null;
}

class Deladress {
  final bool gps = true;
  final double lat = orderlat;
  final double lon = orderlon;
  final String id = recieverId;
  final String recievername = rname;
  final String recieverphone = rphone;
}

class Smallorder {
  String displayId;
  int itemCount;
  String paymentsystem = 'ondelivery';

  Smallorder(this.displayId, this.itemCount);
}
