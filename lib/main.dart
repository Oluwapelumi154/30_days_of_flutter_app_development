import 'package:_30_days_of_flutter_app_development/Widgets/alert_dialog.dart';
import 'package:_30_days_of_flutter_app_development/Widgets/animated_text.dart';
import 'package:_30_days_of_flutter_app_development/Widgets/bottom_navigation.dart';
import 'package:_30_days_of_flutter_app_development/Widgets/bottom_sheet.dart';
import 'package:_30_days_of_flutter_app_development/Widgets/debit_card.dart';
import 'package:_30_days_of_flutter_app_development/Widgets/dismissable.dart';
import 'package:_30_days_of_flutter_app_development/Widgets/drawer.dart';
import 'package:_30_days_of_flutter_app_development/Widgets/dropdown.dart';
import 'package:_30_days_of_flutter_app_development/Widgets/form.dart';
import 'package:_30_days_of_flutter_app_development/Widgets/image_picker.dart';
import 'package:_30_days_of_flutter_app_development/Widgets/snackbar.dart';
import 'package:_30_days_of_flutter_app_development/Widgets/tab_bar.dart';
import 'package:_30_days_of_flutter_app_development/utils/colors.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: AppColors.bgColors,
      ),
      home: const ImagePickerWidget(),
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.deepOrange,
        ),
        body: SafeArea(
            child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 40,
                width: 200,
                child: ElevatedButton(
                    style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all(Colors.red)),
                    onPressed: () {},
                    child: Text("Elevated Button")),
              ),
              SizedBox(height: 40),
              TextButton(
                onPressed: () {},
                style: ButtonStyle(
                    padding: WidgetStateProperty.all(EdgeInsets.all(20)),
                    shape: WidgetStateProperty.all(RoundedRectangleBorder()),
                    overlayColor: WidgetStateProperty.all(Colors.blue),
                    backgroundColor: WidgetStateProperty.all(
                        Theme.of(context).primaryColor)),
                child: const Text("Clicked"),
              )
            ],
          ),
        )));
  }
}
