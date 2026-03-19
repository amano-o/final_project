class OfferModel {
  final String discount;
  final String imageUrl;

  OfferModel({required this.discount, required this.imageUrl});
}

class BookModel {
  final String title;
  final String price;
  final String imageUrl;

  BookModel({required this.title, required this.price, required this.imageUrl});
}

class VendorModel {
  final String logoUrl;

  VendorModel({required this.logoUrl});
}

class AuthorModel {
  final String name;
  final String role;
  final String imageUrl;

  AuthorModel({required this.name, required this.role, required this.imageUrl});
}
