import 'package:flutter/material.dart';

class DrawerWidget extends StatefulWidget {
  const DrawerWidget({super.key});

  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        drawer: Drawer(
          child: Container(
              child: ListView(
            children: [
              DrawerHeader(
                  padding: EdgeInsets.zero,
                  child: Container(
                    padding: EdgeInsets.all(10),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundImage: NetworkImage(
                              'https://media-public.canva.com/MADmyeNnrPk/1/thumbnail_large.jpg'),
                        ),
                        SizedBox(width: 12),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Orebayo Oluwapelumi",
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold)),
                            SizedBox(
                              height: 4,
                            ),
                            Text('orebayopelumi@gmail.com',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 14))
                          ],
                        )
                      ],
                    ),
                  )),
              ListTile(
                title: Text("My Files"),
                leading: Icon(Icons.folder),
              ),
              ListTile(
                title: Text("Share with Me"),
                leading: Icon(Icons.group),
              ),
              ListTile(
                title: Text("Starred"),
                leading: Icon(Icons.star),
              ),
              ListTile(
                title: Text("Trash"),
                leading: Icon(Icons.delete),
              ),
              ListTile(
                title: Text("Upload"),
                leading: Icon(Icons.upload),
              ),
              Divider(),
              ListTile(
                title: Text("Share"),
                leading: Icon(Icons.share),
              ),
              ListTile(
                title: Text("Logout"),
                leading: Icon(Icons.logout),
              )
            ],
          )),
        ),
        appBar: AppBar(
          backgroundColor: Colors.deepOrange,
          title: Text('Drawer'),
        ),
        body: Container(
          child: Center(
            child: Text('Hey There'),
          ),
        ));
  }
}
