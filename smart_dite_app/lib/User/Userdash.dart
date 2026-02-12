import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:smart_bus_app/Admin/home_screen.dart';
import 'package:smart_bus_app/Myhome.dart';
import 'package:smart_bus_app/User/BMI_Calculator.dart';
import 'package:smart_bus_app/User/ChatBot.dart';
import 'package:smart_bus_app/User/Select_Food.dart';
import 'package:smart_bus_app/User/Show_Gain.dart';
import 'package:smart_bus_app/User/Show_Receipe.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UsrrDashScreen extends StatefulWidget {
  const UsrrDashScreen({super.key});

  @override
  State<UsrrDashScreen> createState() => _UsrrDashScreenState();
}

class _UsrrDashScreenState extends State<UsrrDashScreen> {
  int myindex = 0;

  List<Widget> widgetlist = const [
    BMI_Cal(),
    Show_Gain(),
    Show_Receipe(),
    Select_Food(),
    Chat_Bot(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage("assets/images/back.jpg"), fit: BoxFit.cover),
        ),
        child: Center(
          child: widgetlist[myindex],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.orangeAccent,
          onTap: (index) {
            setState(() {
              myindex = index;
            });
          },
          currentIndex: myindex,
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.calculate),
                label: "BMI Calclutor",
                backgroundColor: Colors.blue),
            BottomNavigationBarItem(
                icon: Icon(Icons.food_bank),
                label: "Gain Recepie",
                backgroundColor: Colors.blue),
            BottomNavigationBarItem(
                icon: Icon(Icons.food_bank_rounded),
                label: "Loss Recepie",
                backgroundColor: Colors.blue),
            BottomNavigationBarItem(
                icon: Icon(Icons.food_bank),
                label: "Nutrition",
                backgroundColor: Colors.blue),
            BottomNavigationBarItem(
                icon: Icon(Icons.chat),
                label: "Chat Bot",
                backgroundColor: Colors.blue),
          ]),
    );
  }
}
