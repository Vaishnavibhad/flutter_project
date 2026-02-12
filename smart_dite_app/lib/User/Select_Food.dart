import 'package:flutter/material.dart';
import 'package:smart_bus_app/User/BMI_Calculator.dart';
import 'package:smart_bus_app/User/Banana_Chart.dart';
import 'package:smart_bus_app/User/Dal_Chart.dart';
import 'package:smart_bus_app/User/Generate_Pie_chart.dart';
import 'package:smart_bus_app/User/Rajma_Chart.dart';
import 'package:smart_bus_app/User/Show_Gain.dart';
import 'package:smart_bus_app/User/Show_Receipe.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_bus_app/User/Weat_Chart.dart';

class Select_Food extends StatefulWidget {
  const Select_Food({super.key});

  @override
  State<Select_Food> createState() => _Select_FoodState();
}

class _Select_FoodState extends State<Select_Food> {
  String? selectedOption;

  // List of options
  final options = ['Apple', 'Banana', 'Rajma', 'Dal', 'Weat'];
  List<Color> colorList = [
    Colors.red,
    Colors.yellow,
    Colors.purple,
    Colors.blue
  ];

  void navigateToScreen(String? option) {
    if (option != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) {
            switch (option) {
              case 'Apple':
                return Pie_Chart();
              case 'Banana':
                return Banana_Chart();
              case 'Rajma':
                return Rajma_Chart();
              case 'Dal':
                return Dal_Chart();
              case 'Weat':
                return Weat_Chart();
              default:
                return Select_Food();
            }
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Radio Button Navigation'),
      ),
      body: Column(
        children: [
          ...options.map((option) {
            return ListTile(
              title: Text(option),
              leading: Radio<String>(
                value: option,
                groupValue: selectedOption,
                onChanged: (String? value) {
                  setState(() {
                    selectedOption = value;
                  });
                },
              ),
            );
          }).toList(),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              navigateToScreen(selectedOption);
            },
            child: Text('Go to Selected Screen'),
          ),
        ],
      ),
    );
  }

  // Future<void> saveData(String value) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setString('sharedData', value);
  // }
}
