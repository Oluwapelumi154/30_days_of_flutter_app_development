import 'package:flutter/material.dart';

class BottomSheetWidget extends StatelessWidget {
  const BottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text('Bottom Sheet Widget')),
        body: Center(
          child: ElevatedButton(
              onPressed: () {
                showModalBottomSheet(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30),
                          bottomLeft: Radius.zero,
                          bottomRight: Radius.zero),
                    ),
                    context: context,
                    builder: (context) => Padding(
                          padding:
                              EdgeInsets.only(bottom: 10, right: 5, left: 5),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ListTile(
                                title: Text('Orange'),
                                subtitle: Text('Karen'),
                              ),
                              ListTile(
                                title: Text('Apple'),
                                subtitle: Text('Karen'),
                              ),
                              ListTile(
                                title: Text('Banana'),
                                subtitle: Text('Karen'),
                              ),
                              ListTile(
                                title: Text('Pineapple'),
                                subtitle: Text('Karen'),
                              ),
                              ListTile(
                                title: Text('Mango'),
                                subtitle: Text('Karen'),
                              )
                            ],
                          ),
                        ));
              },
              child: Text('Show Bottom Sheet')),
        ));
  }
}
