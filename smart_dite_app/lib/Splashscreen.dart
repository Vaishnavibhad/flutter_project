import 'package:flutter/material.dart';
import 'package:smart_bus_app/User/signin_screen.dart';

class Splash_Screen extends StatefulWidget {
  const Splash_Screen({super.key});

  @override
  State<Splash_Screen> createState() => _Splash_ScreenState();
}

class _Splash_ScreenState extends State<Splash_Screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          // title:

          //  const Text(
          //   "User Sign Up",
          //   style: TextStyle(
          //       fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
          // ),
        ),
        body: Container(
          // width: MediaQuery.of(context).size.width,
          // height: MediaQuery.of(context).size.height,
          // decoration: BoxDecoration(
          //     gradient: LinearGradient(colors: [
          //   hexStringToColor("CB2B93"),
          //   hexStringToColor("9546C4"),
          //   hexStringToColor("5E61F4")
          // ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
          width: double.infinity,
          height: double.infinity,

          decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage("assets/images/logo1.jpg"),
                fit: BoxFit.cover),
          ),
          child: SingleChildScrollView(
              child: Padding(
            padding: EdgeInsets.fromLTRB(20, 120, 20, 0),
            child: Column(
              children: <Widget>[
                Text(
                  "Smart Dustbin App!",
                  style: TextStyle(fontSize: 30, color: Colors.white),
                ),
                const SizedBox(
                  height: 40,
                ),
                Image(
                    image: AssetImage(
                  "assets/images/dustbin.png",
                )),
                SizedBox(
                  height: 30,
                ),
                OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => SignInScreen()));
                    },
                    child: Text(
                      "Continue!",
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ))
              ],
            ),
          )),
        ));
  }
}
