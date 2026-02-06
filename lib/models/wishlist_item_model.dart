class WishlistItemModel {
  final int productId;
  final String title;
  final double price;
  final String image;

  WishlistItemModel({
    required this.productId,
    required this.title,
    required this.price,
    required this.image,
  });

  Map<String, dynamic> toMap() => {
    'productId': productId,
    'title': title,
    'price': price,
    'image': image,
  };

  factory WishlistItemModel.fromMap(Map<String, dynamic> map) {
    return WishlistItemModel(
      productId: map['productId'] as int,
      title: (map['title'] ?? '') as String,
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      image: (map['image'] ?? '') as String,
    );
  }
}
