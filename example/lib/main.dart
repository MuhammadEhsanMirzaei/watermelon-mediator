import 'package:flutter/material.dart';

import 'application/requests_register/requests_register.dart';
import 'ui/car_list_screen.dart';

Future<void> main() async {
  RequestsRegister();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const CarListScreen(),
    );
  }
}
