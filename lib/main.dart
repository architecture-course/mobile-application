import 'package:domotica/ui/light_control_page.dart';
import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Control de Foco',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ThreeLightsControlPage(),
    );
  }
}
