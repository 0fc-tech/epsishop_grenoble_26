import 'dart:convert';

import 'package:epsi_shop/product.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class DetailProductPage extends StatelessWidget {
  int productId;
  DetailProductPage({required this.productId, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('appbarTitle'),
      ),
      body: FutureBuilder(
        future: getProduct(productId),
        builder: (context, asyncSnapshot) {
          //S'il y a une donnée dans la future et si elle n'est pas nulle
          //Alors ajouter les infos du produit
          return Column(children: []);

          //Sinon afficher un CircularProgressIndicator
        },
      ),
    );
  }

  Future<Product> getProduct(int id) async {
    //Create a request to download the JSON list from API
    final response = await get(
      Uri.parse("https://fakestoreapi.com/products/$id"),
    );
    if (response.statusCode == 200) {
      return Product.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    }
    return Future.error("Loading failed, network issue");
  }
}
