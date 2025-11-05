import 'package:flutter/material.dart';
import 'user_data_model.dart';

class UserInputScreen extends StatefulWidget {
  const UserInputScreen({super.key});

  @override
  State<UserInputScreen> createState() => _UserInputScreenState();
}

class _UserInputScreenState extends State<UserInputScreen> {
  final _formkey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _goalController = TextEditingController();
  final _breakfastController = TextEditingController();
  final _lunchController = TextEditingController();
  final _dinnerController = TextEditingController();
  final _snacksController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calorie Tracker - Input"),
        backgroundColor: Colors.orange,
      ),
      body: Container(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formkey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                      labelText: "Enter Your Name:",
                      border: OutlineInputBorder()),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Your Name!";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                TextFormField(
                  controller: _ageController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      labelText: "Enter Your Age:",
                      border: OutlineInputBorder()),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Your Age!";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                TextFormField(
                  controller: _goalController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      labelText: "Enter Daily Calorie Goal:",
                      border: OutlineInputBorder()),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Daily Goal!";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                TextFormField(
                  controller: _breakfastController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      labelText: "Enter Breakfast Calories:",
                      border: OutlineInputBorder()),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Breakfast Calories!";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                TextFormField(
                  controller: _lunchController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      labelText: "Enter Lunch Calories:",
                      border: OutlineInputBorder()),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Lunch Calories!";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                TextFormField(
                  controller: _dinnerController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      labelText: "Enter Dinner Calories:",
                      border: OutlineInputBorder()),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Dinner Calories!";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                TextFormField(
                  controller: _snacksController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      labelText: "Enter Snacks Calories:",
                      border: OutlineInputBorder()),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Snacks Calories!";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white),
                    onPressed: () {
                      if (_formkey.currentState!.validate()) {
                        final user = UserData(
                          name: _nameController.text,
                          age: int.parse(_ageController.text),
                          dailyGoal: int.parse(_goalController.text),
                          breakfast: int.parse(_breakfastController.text),
                          lunch: int.parse(_lunchController.text),
                          dinner: int.parse(_dinnerController.text),
                          snacks: int.parse(_snacksController.text),
                        );

                        Navigator.pushNamed(context, '/result',
                            arguments: user);
                      }
                    },
                    child: Text("Submit Details"))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
