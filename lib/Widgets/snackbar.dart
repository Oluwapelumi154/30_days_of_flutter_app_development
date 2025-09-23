import 'package:flutter/material.dart';

class SnackBarWidget extends StatelessWidget {
  const SnackBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('SnackBar'),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: Container(
        child: Center(
          child: ElevatedButton(
              onPressed: () {
                final snackbar = SnackBar(
                    action: SnackBarAction(
                      label: 'Undo',
                      onPressed: () {},
                      textColor: Colors.blue,
                    ),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                    duration: const Duration(milliseconds: 2000),
                    backgroundColor: Colors.red,
                    content: Text('This is a snackbar',
                        style: TextStyle(color: Colors.white)));
                ScaffoldMessenger.of(context).showSnackBar(snackbar);
              },
              child: Text('Show SnackBar')),
        ),
      ),
    );
  }
}
