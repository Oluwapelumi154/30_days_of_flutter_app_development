import 'package:flutter/material.dart';

class DismissableWidget extends StatefulWidget {
  const DismissableWidget({super.key});

  @override
  State<DismissableWidget> createState() => _DismissableWidgetState();
}

class _DismissableWidgetState extends State<DismissableWidget> {
  List<String> fruits = ["Apple", "Mango", 'Banana', 'Grapes', "Oranges"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dismissable Widget')),
      body: ListView.builder(
          itemCount: fruits.length,
          itemBuilder: (context, index) => Dismissible(
              key: Key(fruits[index]),
              background: Container(color: Colors.red),
              secondaryBackground: Container(color: Colors.green),
              onDismissed: (direction) {
                if (direction == DismissDirection.startToEnd) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      backgroundColor: Colors.red,
                      content: Text(fruits[index])));
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      backgroundColor: Colors.green,
                      content: Text(fruits[index])));
                }
              },
              child: Card(
                child: ListTile(
                  title: Text(fruits[index]),
                ),
              ))),
    );
  }
}
