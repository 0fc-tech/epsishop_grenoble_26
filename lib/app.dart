import 'package:epsi_shop/cart_page.dart';
import 'package:epsi_shop/list_products_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.blue)),
      routerConfig: router,
    );
  }
}

/*

 */
GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: "/",
      builder: (_, _) => ListProductsPage(),
      routes: [GoRoute(path: "cart", builder: (_, _) => CartPage())],
    ),
  ],
);
