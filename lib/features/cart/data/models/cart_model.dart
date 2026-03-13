import 'package:equatable/equatable.dart';

class CartModel extends Equatable {
  final List<CartItem> cartItems;
  final num subTotal;
  final num tax;
  final num total;
  final num taxRate;
  final num deliveryCharge;

  const CartModel({
    required this.cartItems,
    required this.subTotal,
    required this.tax,
    required this.total,
    required this.taxRate,
    required this.deliveryCharge,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      cartItems: (json['cart_items'] as List?)
          ?.map((e) => CartItem.fromJson(e))
          .toList() ??
          [],
      subTotal: json['sub_total'] ?? 0,
      tax: json['tax'] ?? 0,
      total: json['total'] ?? 0,
      taxRate: json['tax_rate'] ?? 0,
      deliveryCharge: json['delivery_charge'] ?? 0,
    );
  }

  @override
  List<Object?> get props =>
      [cartItems, subTotal, tax, total, taxRate, deliveryCharge];
}

class CartItem extends Equatable {
  final String rowId;
  final int id;
  final String name;
  final String qty;
  final num price;
  final num weight;
  final CartOptions options;
  final num discount;
  final num tax;
  final num subtotal;
  final num taxRate;

  const CartItem({
    required this.rowId,
    required this.id,
    required this.name,
    required this.qty,
    required this.price,
    required this.weight,
    required this.options,
    required this.discount,
    required this.tax,
    required this.subtotal,
    required this.taxRate,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      rowId: json['rowId']?.toString() ?? '',
      id: json['id'] ?? 0,
      name: json['name']?.toString() ?? '',
      qty: json['qty']?.toString() ?? '0', // ✅ آمن لو كان int أو string
      price: json['price'] ?? 0,
      weight: json['weight'] ?? 0,
      options: CartOptions.fromJson(json['options'] ?? {}),
      discount: json['discount'] ?? 0,
      tax: json['tax'] ?? 0,
      subtotal: json['subtotal'] ?? 0,
      taxRate: json['tax_rate'] ?? 0,
    );
  }

  @override
  List<Object?> get props =>
      [rowId, id, name, qty, price, weight, options, discount, tax, subtotal, taxRate];
}

class CartOptions extends Equatable {
  final bool requiredPrescriptionImage;
  final String prescriptionImage;
  final int productId;
  final int businessId;
  final String productName;
  final String? brandName;
  final String? size;
  final String? color;
  final List<dynamic> images;
  final String? itemTag;
  final int providerId;
  final int variantQuantity;
  final String? sku;
  final String variantName;
  final num discountPrice;
  final num discountPercent;

  const CartOptions({
    required this.requiredPrescriptionImage,
    required this.prescriptionImage,
    required this.productId,
    required this.businessId,
    required this.productName,
    required this.brandName,
    required this.size,
    required this.color,
    required this.images,
    required this.itemTag,
    required this.providerId,
    required this.variantQuantity,
    required this.sku,
    required this.variantName,
    required this.discountPrice,
    required this.discountPercent,
  });

  factory CartOptions.fromJson(Map<String, dynamic> json) {
    return CartOptions(
      requiredPrescriptionImage: json['required_prescription_image'] ?? false,
      prescriptionImage: json['prescription_image'] ?? '',
      productId: json['product_id'] ?? 0,
      businessId: json['business_id'] ?? 0,
      productName: json['product_name'] ?? '',
      brandName: json['brand_name'],
      size: json['size'],
      color: json['color'],
      images: (json['images'])
          ??
          [],
      itemTag: json['item_tag'],
      providerId: json['provider_id'] ?? 0,
      variantQuantity: json['variant_quantity'] ?? 0,
      sku: json['sku'],
      variantName: json['variant_name'] ?? '',
      discountPrice: json['discount_price'] ?? 0,
      discountPercent: json['discount_parcent'] ?? 0,
    );
  }

  @override
  List<Object?> get props => [
    requiredPrescriptionImage,
    prescriptionImage,
    productId,
    businessId,
    productName,
    brandName,
    size,
    color,
    images,
    itemTag,
    providerId,
    variantQuantity,
    sku,
    variantName,
    discountPrice,
    discountPercent,
  ];
}

class ProductImage extends Equatable {
  final int id;
  final String image;
  final int productId;
  final String createdAt;
  final String updatedAt;

  const ProductImage({
    required this.id,
    required this.image,
    required this.productId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProductImage.fromJson(Map<String, dynamic> json) {
    return ProductImage(
      id: json['id'] ?? 0,
      image: json['image'] ?? '',
      productId: json['product_id'] ?? 0,
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  @override
  List<Object?> get props => [id, image, productId, createdAt, updatedAt];
}
