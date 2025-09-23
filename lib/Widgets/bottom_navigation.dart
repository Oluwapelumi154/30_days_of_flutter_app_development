import 'package:_30_days_of_flutter_app_development/Widgets/alert_dialog.dart';
import 'package:_30_days_of_flutter_app_development/Widgets/animated_text.dart';
import 'package:_30_days_of_flutter_app_development/Widgets/dismissable.dart';
import 'package:_30_days_of_flutter_app_development/Widgets/snackbar.dart';
import 'package:flutter/material.dart';

class BottomNavigationWidget extends StatefulWidget {
  const BottomNavigationWidget({super.key});

  @override
  State<BottomNavigationWidget> createState() => _BottomNavigationWidgetState();
}

class _BottomNavigationWidgetState extends State<BottomNavigationWidget> {
  int selectedIndex = 0;
  PageController pageController = PageController();

  List<Widget> widgets = [
    Text('Home'),
    Text('Search'),
    Text('Add'),
    Text('Profile')
  ];

  void onItemTab(int index) {
    setState(() {
      selectedIndex = index;
    });
    pageController.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: Text('Bottom Navigation')),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Account"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Person"),
        ],
        currentIndex: selectedIndex,
        onTap: onItemTab,
        unselectedItemColor: Colors.grey,
        unselectedFontSize: 14,
        selectedFontSize: 14,
        selectedItemColor: Colors.deepOrange,
        selectedLabelStyle: TextStyle(
            color: Colors.deepOrange,
            fontSize: 14,
            fontWeight: FontWeight.w500),
        unselectedLabelStyle: TextStyle(color: Colors.grey),
      ),
      body: PageView(
        controller: pageController,
        children: [
          AlertDialogWidget(),
          DismissableWidget(),
          SnackBarWidget(),
          AnimatedTextWidget()
        ],
      ),
    );
  }
}
