class Food {
  final String id;
  final String name;
  final String additional;
  final int price;
  final List pictures;
  final String description;
  final String category;
  final int discount;
  final String authorname;
  final String authorid;
  final String authorpicture;

  Food(
      {required this.id,
      required this.name,
      required this.additional,
      required this.price,
      required this.pictures,
      required this.description,
      required this.category,
      required this.discount,
      required this.authorid,
      required this.authorname,
      required this.authorpicture});
}

//cart food class
class Cartfood {
  String id;
  String itemname;
  int price;
  List picture;
  int quantity;
  int totalprice;
  String seller;
  String category;
  int discount;

  Cartfood(
      {required this.id,
      required this.itemname,
      required this.price,
      required this.picture,
      required this.quantity,
      required this.totalprice,
      required this.seller,
      required this.category,
      required this.discount});
}
