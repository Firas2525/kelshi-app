import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int id;
  final String name;
  final String description;
  final String shippingReturn;
  final String additionalInformation;
  final bool isActive;
  final bool requiresPrescription;
  final int status;
  final bool featuredProduct;
  final bool bestSelling;
  final bool newArrival;
  final bool onSale;
  final List<String> images;
  final DateTime createdAt;
  final DateTime updatedAt;
  final double? avgRate;
  final List<Review> reviews;
  final List<Variant> variants;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.shippingReturn,
    required this.additionalInformation,
    required this.isActive,
    required this.requiresPrescription,
    required this.status,
    required this.featuredProduct,
    required this.bestSelling,
    required this.newArrival,
    required this.onSale,
    required this.images,
    required this.createdAt,
    required this.updatedAt,
    required this.avgRate,
    required this.reviews,
    required this.variants,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      shippingReturn: json['shipping_return'] ?? '',
      additionalInformation: json['additional_information'] ?? '',
      isActive: json['is_active'] ?? false,
      requiresPrescription: json['requires_prescription'] ?? false,
      status: json['status'] ?? 0,
      featuredProduct: json['featured_product'] ?? false,
      bestSelling: json['best_selling'] ?? false,
      newArrival: json['new_arrival'] ?? false,
      onSale: json['on_sale'] ?? false,
      images: (json['images'] as List?)?.map((e) => e.toString()).toList() ?? [],
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at'] ?? '') ?? DateTime.now(),
      avgRate: json['avg_rate'] != null ? double.tryParse(json['avg_rate'].toString()) : null,
      reviews: (json['reviews'] as List?)?.map((e) => Review.fromJson(e)).toList() ?? [],
      variants: (json['variants'] as List?)?.map((e) => Variant.fromJson(e)).toList() ?? [],
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    shippingReturn,
    additionalInformation,
    isActive,
    requiresPrescription,
    status,
    featuredProduct,
    bestSelling,
    newArrival,
    onSale,
    images,
    createdAt,
    updatedAt,
    avgRate,
    reviews,
    variants,
  ];
}

class Variant extends Equatable {
  final int id;
  final String name;
  final String price;
  final int quantity;
  final String? size;
  final String? color;
  final String? sku;
  final String weight;
  final String weightUnit;
  final String? store;
  final bool inCart;
  final int? inCartCount;

  const Variant({
    required this.id,
    required this.name,
    required this.price,
    required this.quantity,
    this.size,
    this.color,
    this.sku,
    required this.weight,
    required this.weightUnit,
    this.store,
    required this.inCart,
    this.inCartCount,
  });

  factory Variant.fromJson(Map<String, dynamic> json) {
    return Variant(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      price: json['price'] ?? '',
      quantity: json['quantity'] ?? 0,
      size: json['size'],
      color: json['color'],
      sku: json['sku'],
      weight: json['weight'] ?? '',
      weightUnit: json['weight_unit'] ?? '',
      store: json['store'],
      inCart: json['in_cart'] ?? false,
      inCartCount: json['in_cart_count'],
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    price,
    quantity,
    size,
    color,
    sku,
    weight,
    weightUnit,
    store,
    inCart,
    inCartCount,
  ];
}

class Review extends Equatable {
  final int? id;
  final String? comment;
  final double? rate;

  const Review({
    this.id,
    this.comment,
    this.rate,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'],
      comment: json['comment'],
      rate: json['rate'] != null ? double.tryParse(json['rate'].toString()) : null,
    );
  }

  @override
  List<Object?> get props => [id, comment, rate];
}
