import 'package:flutter/material.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Cart'),
      ),
      body: Stack(children: [CartHeader(), EmptyMessage()]),
    );
  }
}

class EmptyMessage extends StatelessWidget {
  const EmptyMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Votre panier est actuellement vide"),
          Icon(Icons.image),
        ],
      ),
    );
  }
}

class CartHeader extends StatelessWidget {
  const CartHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text("Votre panier total est de"),
        Spacer(),
        Text("0.00€", style: TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
