import 'package:flutter/material.dart';

class TabBarWidget extends StatelessWidget {
  const TabBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 2,
      length: 3,
      child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.green.shade800,
            title: Text(
              'Whatsapp',
              style: TextStyle(color: Colors.white),
            ),
            bottom: TabBar(
                labelColor: Colors.white,
                isScrollable: false,
                indicatorColor: Colors.white,
                tabs: [
                  Tab(
                    icon: Icon(Icons.chat),
                    text: 'Chats'.toUpperCase(),
                  ),
                  Tab(
                    icon: Icon(Icons.chat_bubble),
                    text: 'Status'.toUpperCase(),
                  ),
                  Tab(
                    icon: Icon(Icons.call),
                    text: 'Calls'.toUpperCase(),
                  ),
                ]),
          ),
          body: TabBarView(children: [
            Container(
              child: Center(
                child: Text('Chats', style: TextStyle(fontSize: 30)),
              ),
            ),
            Container(
              child: Center(
                child: Text('Status', style: TextStyle(fontSize: 30)),
              ),
            ),
            Container(
              child: Center(
                child: Text('Calls', style: TextStyle(fontSize: 30)),
              ),
            )
          ])),
    );
  }
}
