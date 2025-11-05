import 'package:flutter/material.dart';
import 'user_input_screen.dart';
import 'user_result_screen.dart';

void main() {
  runApp(MaterialApp(
    title: "Calorie Tracker",
    initialRoute: '/',
    routes: {
      '/': (context) => UserInputScreen(),
      '/result': (context) => UserResultScreen(),
    },
  ));
}
