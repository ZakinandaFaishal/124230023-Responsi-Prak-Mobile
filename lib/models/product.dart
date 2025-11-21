class Dimensions {
  final double width;
  final double height;
  final double depth;
  Dimensions({required this.width, required this.height, required this.depth});
  factory Dimensions.fromJson(Map<String, dynamic>? json) => Dimensions(
    width: (json?['width'] ?? 0).toDouble(),
    height: (json?['height'] ?? 0).toDouble(),
    depth: (json?['depth'] ?? 0).toDouble(),
  );
}

class Review {
  final int rating;
  final String comment;
  final DateTime? date;
  final String reviewerName;
  final String reviewerEmail;
  Review({
    required this.rating,
    required this.comment,
    required this.date,
    required this.reviewerName,
    required this.reviewerEmail,
  });
  factory Review.fromJson(Map<String, dynamic> json) => Review(
    rating: json['rating'] ?? 0,
    comment: json['comment'] ?? '',
    date: json['date'] != null ? DateTime.tryParse(json['date']) : null,
    reviewerName: json['reviewerName'] ?? '',
    reviewerEmail: json['reviewerEmail'] ?? '',
  );
}

class Meta {
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String barcode;
  final String qrCode;
  Meta({
    required this.createdAt,
    required this.updatedAt,
    required this.barcode,
    required this.qrCode,
  });
  factory Meta.fromJson(Map<String, dynamic>? json) => Meta(
    createdAt: json?['createdAt'] != null
        ? DateTime.tryParse(json!['createdAt'])
        : null,
    updatedAt: json?['updatedAt'] != null
        ? DateTime.tryParse(json!['updatedAt'])
        : null,
    barcode: json?['barcode'] ?? '',
    qrCode: json?['qrCode'] ?? '',
  );
}

class Product {
  final int id;
  final String title;
  final String description;
  final num price;
  final num discountPercentage;
  final num rating;
  final int stock;
  final String brand;
  final String category;
  final String thumbnail;
  final List<String> images;
  final List<String> tags;
  final String sku;
  final int weight;
  final Dimensions dimensions;
  final String warrantyInformation;
  final String shippingInformation;
  final String availabilityStatus;
  final List<Review> reviews;
  final String returnPolicy;
  final int minimumOrderQuantity;
  final Meta meta;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.brand,
    required this.category,
    required this.thumbnail,
    required this.images,
    required this.tags,
    required this.sku,
    required this.weight,
    required this.dimensions,
    required this.warrantyInformation,
    required this.shippingInformation,
    required this.availabilityStatus,
    required this.reviews,
    required this.returnPolicy,
    required this.minimumOrderQuantity,
    required this.meta,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      price: json['price'] ?? 0,
      discountPercentage: json['discountPercentage'] ?? 0,
      rating: json['rating'] ?? 0,
      stock: json['stock'] ?? 0,
      brand: json['brand'] ?? (json['brand'] ?? ''),
      category: json['category'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
      images: (json['images'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      tags: (json['tags'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      sku: json['sku'] ?? '',
      weight: json['weight'] ?? 0,
      dimensions: Dimensions.fromJson(json['dimensions']),
      warrantyInformation: json['warrantyInformation'] ?? '',
      shippingInformation: json['shippingInformation'] ?? '',
      availabilityStatus: json['availabilityStatus'] ?? '',
      reviews: (json['reviews'] as List<dynamic>? ?? [])
          .map((e) => Review.fromJson(e))
          .toList(),
      returnPolicy: json['returnPolicy'] ?? '',
      minimumOrderQuantity: json['minimumOrderQuantity'] ?? 0,
      meta: Meta.fromJson(json['meta']),
    );
  }
}
