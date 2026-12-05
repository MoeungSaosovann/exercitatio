// ignore_for_file: prefer_const_constructors_in_immutables

import 'package:material_ui/material_ui.dart';
import 'package:exercitatio/page/home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}
