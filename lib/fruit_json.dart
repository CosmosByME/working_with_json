import 'dart:convert';

import 'package:http/http.dart';

void main() async {
  final responce = await Network.getRequest(name: "mango");

  if (responce != null) {
    final jsonData = jsonDecode(responce);
    final fruit = Fruit.fromJson(jsonData);
    print("Fruit: ${fruit.toJson()} ");
  }
}

enum RequestMode { get, post, put, patch, delete }

class Network {
  static const String baseUrl = "jsonplaceholder.typicode.com";
  static const String apiPost = "/posts";
  static const Map<String, String> headers = {
    "Content-Type": "application/json; charset=UTF-8",
  };

  static Future<String?> getRequest({String? id, String? name}) async {
    final uri = Uri.http(
      "fruityvice.com",
      id != null
          ? "/api/fruit/$id"
          : (name != null ? "/api/fruit/$name" : "/api/fruit/all"),
    );

    final Response response = await get(uri, headers: headers);

    if (response.statusCode == 200) {
      return utf8.decoder.convert(response.bodyBytes);
    } else {
      return null;
    }
  }
}

class Fruit {
  final String name;
  final int id;
  final String family;
  final String order;
  final String genus;
  final Nutritions nutritions;

  Fruit({
    required this.name,
    required this.id,
    required this.family,
    required this.order,
    required this.genus,
    required this.nutritions,
  });

  factory Fruit.fromJson(Map<String, Object?> json) {
    return Fruit(
      name: json["name"] as String,
      id: json["id"] as int,
      family: json["family"] as String,
      order: json["order"] as String,
      genus: json["genus"] as String,
      nutritions: Nutritions.fromJson(
        json["nutritions"] as Map<String, dynamic>,
      ),
    );
  }

  Map<String, Object?> toJson() {
    return {
      "name": name,
      "id": id,
      "family": family,
      "order": order,
      "genus": genus,
      "nutritions": nutritions.toJson(),
    };
  }
}

class Nutritions {
  final int calories;
  final double fat;
  final double sugar;
  final double carbohydrates;
  final double protein;

  Nutritions({
    required this.calories,
    required this.fat,
    required this.sugar,
    required this.carbohydrates,
    required this.protein,
  });

  factory Nutritions.fromJson(Map<String, dynamic> json) {
    return Nutritions(
      calories: json['calories'],
      fat: (json['fat'] as num).toDouble(),
      sugar: (json['sugar'] as num).toDouble(),
      carbohydrates: (json['carbohydrates'] as num).toDouble(),
      protein: (json['protein'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'calories': calories,
      'fat': fat,
      'sugar': sugar,
      'carbohydrates': carbohydrates,
      'protein': protein,
    };
  }
}
