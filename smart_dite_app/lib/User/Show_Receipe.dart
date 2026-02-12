import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_bus_app/User/signin_screen.dart';

class Show_Receipe extends StatefulWidget {
  const Show_Receipe();

  @override
  State<Show_Receipe> createState() => _Show_ReceipeState();
}

class _Show_ReceipeState extends State<Show_Receipe> {
  Widget listItem({required Map student}) {
    return Container(
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(10),
      height: 150,
      color: Color.fromARGB(255, 186, 185, 192),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Receipe Name :" + student['name'],
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          Text(
            "Benefit: " + student['benefit'],
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          Text(
            "Ingredint :" + student['ingredint'],
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          Text(
            "link: " + student['link'],
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }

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
        child: FirebaseAnimatedList(
          query: FirebaseDatabase.instance
              .ref()
              .child('Receipe')
              .orderByChild('category')
              .equalTo("loss"),
          itemBuilder: (BuildContext context, DataSnapshot snapshot,
              Animation<double> animation, int index) {
            Map student = snapshot.value as Map;
            student['key'] = snapshot.key;

            //print(student.values);
            return listItem(student: student);
            // } else {
            //   return listItem(student: student);
            // }
          },
        ),
      ),
    );
  }
}
