import 'package:flutter/material.dart';
import 'package:smart_bus_app/Admin/home_screen.dart';
import 'package:smart_bus_app/Myhome.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int myindex = 0;

  List<Widget> widgetlist = const [
    MyHome(),
    Text(
      'Show Data',
      style: TextStyle(fontSize: 40),
    ),
    Text(
      'Show User',
      style: TextStyle(fontSize: 40),
    ),
    Home_Screen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage("assets/images/busback.jpg"),
              fit: BoxFit.cover),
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
                icon: Icon(Icons.dashboard_customize_rounded),
                label: "Dashboard",
                backgroundColor: Colors.blue),
            BottomNavigationBarItem(
                icon: Icon(Icons.add_a_photo),
                label: "Generate qrcode",
                backgroundColor: Colors.blue),
            BottomNavigationBarItem(
                icon: Icon(Icons.person_2_rounded),
                label: "Show User",
                backgroundColor: Colors.blue),
            BottomNavigationBarItem(
                icon: Icon(Icons.lock),
                label: "Logout",
                backgroundColor: Colors.blue),
          ]),
    );
  }
}
