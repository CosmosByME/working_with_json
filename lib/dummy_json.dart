import 'dart:convert';

import 'package:http/http.dart';

enum RequestMode { get, post, put, delete }

void main() async {
  final response = await Network.request(
    api: Network.apiPost,
    id: "5",
    mode: RequestMode.get,
  );

  if (response != null) {
    final network = Network();
    final product = network.parseProduct(response);
    print("Product: ${product.toJson()} ");
  } else {
    print("Failed to fetch product.");
  }
}

class Network {
  static const String baseUrl = "dummyjson.com";
  static const String apiPost = "/products";
  static const Map<String, String> headers = {
    "Content-Type": "application/json; charset=UTF-8",
  };

  static Future<String?> request({
    required String api,
    String? id,
    RequestMode mode = RequestMode.get,
    Map<String, Object?>? data,
    Map<String, String>? headers,
    Map<String, String>? queryParams,
  }) async {
    var url = Uri.http(
      baseUrl,
      "$api${(id != null) ? "/$id" : ""}",
      queryParams,
    );

    final String body = jsonEncode(data);

    final Response response = await switch (mode) {
      RequestMode.get => get(url, headers: headers),
      RequestMode.post => post(url, headers: headers, body: body),
      RequestMode.put => put(url, headers: headers, body: body),
      RequestMode.delete => delete(url, headers: headers),
    };

    if (response.statusCode == 200 || response.statusCode == 201) {
      return utf8.decoder.convert(response.bodyBytes);
    }
    return null;
  }

  List<Product> parseProductList(String responseBody) {
    final json = jsonDecode(responseBody) as List;
    return json.map((i) => Product.fromJson(i)).toList();
  }

  Product parseProduct(String responseBody) {
    final json = jsonDecode(responseBody);
    return Product.fromJson(json);
  }
}

class Product {
  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final List<String> tags;
  final String brand;
  final String sku;
  final int weight;
  final Dimension dimension;
  final String warrantyInformation;
  final String shippingInformation;
  final List<Review> reviews;
  final String returnPolicy;
  final int minimumOrderQuantity;
  final Meta meta;
  final List<String> images;
  final String thumbnail;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.tags,
    required this.brand,
    required this.sku,
    required this.weight,
    required this.dimension,
    required this.warrantyInformation,
    required this.shippingInformation,
    required this.reviews,
    required this.returnPolicy,
    required this.minimumOrderQuantity,
    required this.meta,
    required this.images,
    required this.thumbnail,
  });

  factory Product.fromJson(Map<String, Object?> json) {
    return Product(
      id: json["id"] as int,
      title: json["title"] as String,
      description: json["description"] as String,
      category: json["category"] as String,
      price: (json["price"] as num).toDouble(),
      discountPercentage: (json["discountPercentage"] as num).toDouble(),
      rating: (json["rating"] as num).toDouble(),
      stock: json["stock"] as int,
      tags: (json["tags"] as List<Object?>).map((e) => e as String).toList(),
      brand: json["brand"] as String,
      sku: json["sku"] as String,
      weight: json["weight"] as int,
      dimension: Dimension.fromJson(json["dimensions"] as Map<String, Object?>),
      warrantyInformation: json["warrantyInformation"] as String,
      shippingInformation: json["shippingInformation"] as String,
      reviews: (json["reviews"] as List<Object?>)
          .map((e) => Review.fromJson(e as Map<String, Object?>))
          .toList(),
      returnPolicy: json["returnPolicy"] as String,
      minimumOrderQuantity: json["minimumOrderQuantity"] as int,
      meta: Meta.fromJson(json["meta"] as Map<String, Object?>),
      images: (json["images"] as List<Object?>)
          .map((e) => e as String)
          .toList(),
      thumbnail: json["thumbnail"] as String,
    );
  }

  Map<String, Object?> toJson() {
    return {
      "id": id,
      "title": title,
      "description": description,
      "category": category,
      "price": price,
      "discountPercentage": discountPercentage,
      "rating": rating,
      "stock": stock,
      "tags": tags,
      "brand": brand,
      "sku": sku,
      "weight": weight,
      "dimension": dimension.toJson(),
      "warrantyInformation": warrantyInformation,
      "shippingInformation": shippingInformation,
      "reviews": reviews.map((e) => e.toJson()).toList(),
      "returnPolicy": returnPolicy,
      "minimumOrderQuantity": minimumOrderQuantity,
      "meta": meta.toJson(),
      "images": images,
      "thumbnail": thumbnail,
    };
  }
}

class Dimension {
  final double width;
  final double height;
  final double depth;

  Dimension({required this.width, required this.height, required this.depth});

  factory Dimension.fromJson(Map<String, Object?> json) {
    return Dimension(
      width: (json["width"] as num).toDouble(),
      height: (json["height"] as num).toDouble(),
      depth: (json["depth"] as num).toDouble(),
    );
  }

  Map<String, Object?> toJson() {
    return {"width": width, "height": height, "depth": depth};
  }
}

class Review {
  final int rate;
  final String comment;
  final String date;
  final String reviewerName;
  final String reviewerEmail;

  Review({
    required this.rate,
    required this.comment,
    required this.date,
    required this.reviewerName,
    required this.reviewerEmail,
  });

  factory Review.fromJson(Map<String, Object?> json) {
    return Review(
      rate: json["rating"] as int,
      comment: json["comment"] as String,
      date: json["date"] as String,
      reviewerName: json["reviewerName"] as String,
      reviewerEmail: json["reviewerEmail"] as String,
    );
  }

  Map<String, Object?> toJson() {
    return {
      "rate": rate,
      "comment": comment,
      "date": date,
      "reviewerName": reviewerName,
      "reviewerEmail": reviewerEmail,
    };
  }
}

class Meta {
  final String createdAt;
  final String updatedAt;
  final String barcode;
  final String qrCode;

  Meta({
    required this.createdAt,
    required this.updatedAt,
    required this.barcode,
    required this.qrCode,
  });

  factory Meta.fromJson(Map<String, Object?> json) {
    return Meta(
      createdAt: json["createdAt"] as String,
      updatedAt: json["updatedAt"] as String,
      barcode: json["barcode"] as String,
      qrCode: json["qrCode"] as String,
    );
  }

  Map<String, Object?> toJson() {
    return {
      "createdAt": createdAt,
      "updatedAt": updatedAt,
      "barcode": barcode,
      "qrCode": qrCode,
    };
  }
}
