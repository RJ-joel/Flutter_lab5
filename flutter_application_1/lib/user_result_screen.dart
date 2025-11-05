import 'package:flutter/material.dart';
import 'user_data_model.dart';

class UserResultScreen extends StatelessWidget {
  const UserResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = ModalRoute.of(context)!.settings.arguments as UserData;

    int totalConsumed =
        user.breakfast + user.lunch + user.dinner + user.snacks;
    int remaining = user.dailyGoal - totalConsumed;

    return Scaffold(
      appBar: AppBar(
        title: Text("Calorie Tracker - Result"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Name: ${user.name}", style: TextStyle(fontSize: 18)),
            Text("Age: ${user.age}", style: TextStyle(fontSize: 18)),
            Text("Daily Goal: ${user.dailyGoal} kcal",
                style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            Text("Breakfast: ${user.breakfast} kcal"),
            Text("Lunch: ${user.lunch} kcal"),
            Text("Dinner: ${user.dinner} kcal"),
            Text("Snacks: ${user.snacks} kcal"),
            SizedBox(height: 20),
            Text("Total Consumed: $totalConsumed kcal",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text("Remaining: $remaining kcal",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            remaining < 0
                ? Text("You exceeded your daily calorie goal!",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.red))
                : Text("You are within your daily goal!",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green)),
          ],
        ),
      ),
    );
  }
}