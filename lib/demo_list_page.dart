import 'package:flutter/material.dart';

class DemoListPage extends StatelessWidget {
  const DemoListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('appbarTitle'),
      ),
      body: ListView.builder(
        itemBuilder: (context, index) => ListTile(
          title: Text("Index numéro $index"),
          subtitle: Text("Ceci est un sous-titre"),
          leading: Image.network("https://picsum.photos/200"),
          trailing: TextButton(onPressed: () {}, child: Text("HELLO")),
        ),
      ),
    );
  }
}
