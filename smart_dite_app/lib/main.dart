import 'package:flutter/material.dart';

import 'package:smart_bus_app/Admin/Admin_Signin_Screen.dart';
import 'package:smart_bus_app/Admin/Upload_receipe.dart';
import 'package:smart_bus_app/User/BMI_Calculator.dart';
import 'package:smart_bus_app/User/ChatBot.dart';
import 'package:smart_bus_app/User/Generate_Pie_chart.dart';
import 'package:smart_bus_app/User/Select_Food.dart';
import 'package:smart_bus_app/User/Show_Gain.dart';
import 'package:smart_bus_app/User/Show_Receipe.dart';

import 'package:smart_bus_app/User/Userdash.dart';
import 'package:smart_bus_app/User/signin_screen.dart';
import 'package:smart_bus_app/User/signup_screen.dart';
import 'package:smart_bus_app/contsts.dart';
import 'package:smart_bus_app/resuable_widget/reusable_widget.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_gemini/flutter_gemini.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  Gemini.init(apiKey: GEMINI_API_KEY);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: SignInScreen());
  }
}
