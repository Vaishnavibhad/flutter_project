import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:fluttertoast/fluttertoast.dart';

class Upload_receipe extends StatefulWidget {
  const Upload_receipe({super.key});

  @override
  State<Upload_receipe> createState() => _Upload_receipeState();
}

class _Upload_receipeState extends State<Upload_receipe> {
  var namecontroller = new TextEditingController();
  var benefitcontroller = new TextEditingController();
  var ingcontroller = new TextEditingController();
  var linkcontroller = new TextEditingController();
  var categorycontroller = new TextEditingController();
  final databaseRef = FirebaseDatabase.instance.ref();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
            image: AssetImage("assets/images/garden.jpg"), fit: BoxFit.cover),
      ),
      child: SafeArea(
          child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Text("Adult" + widget.adult),
            // Text("Child" + widget.child),
            const SizedBox(
              height: 20,
            ),
            // datakey = widget.data,
            const Text(
              "Upload Nutrition Receipe",
              style: TextStyle(fontSize: 20, color: Colors.black),
            ),
            const SizedBox(
              height: 10,
            ),
            TextFormField(
                controller: namecontroller,
                decoration: const InputDecoration(
                  hintText: 'Receipe Name',
                  hintStyle: TextStyle(color: Colors.black),
                  labelStyle: TextStyle(color: Colors.black),
                )),
            const SizedBox(
              height: 15,
            ),
            TextFormField(
                controller: categorycontroller,
                decoration: const InputDecoration(
                  hintText: 'Categeroy',
                  hintStyle: TextStyle(color: Colors.black),
                  labelStyle: TextStyle(color: Colors.black),
                )),
            const SizedBox(
              height: 15,
            ),
            TextFormField(
                controller: benefitcontroller,
                decoration: const InputDecoration(
                  hintText: 'Benefit',
                  hintStyle: TextStyle(color: Colors.black),
                  labelStyle: TextStyle(color: Colors.black),
                )),
            const SizedBox(
              height: 15,
            ),
            TextFormField(
                controller: ingcontroller,
                decoration: const InputDecoration(
                  hintText: 'Ingredient',
                  hintStyle: TextStyle(color: Colors.black),
                  labelStyle: TextStyle(color: Colors.black),
                )),
            const SizedBox(
              height: 15,
            ),
            TextFormField(
                controller: linkcontroller,
                decoration: const InputDecoration(
                  hintText: 'Youtube Link',
                  hintStyle: TextStyle(color: Colors.black),
                  labelStyle: TextStyle(color: Colors.black),
                )),
            const SizedBox(
              height: 15,
            ),

            OutlinedButton(
                onPressed: () {
                  insertData(
                    namecontroller.text,
                    benefitcontroller.text,
                    ingcontroller.text,
                    linkcontroller.text,
                    categorycontroller.text,
                  );
                },
                child: Text(
                  "Upload Recepie",
                  style: TextStyle(fontSize: 20, color: Colors.black),
                )),
            const SizedBox(
              height: 15,
            ),
          ],
        ),
      )),
    ));
  }

  void insertData(
      String name, String benefit, String ing, String link, String category) {
    databaseRef.child("Receipe").push().set({
      'name': name,
      'benefit': benefit,
      'ingredint': ing,
      'link': link,
      'category': category
    });
    // namecontroller.clear();
    // childcontroller.clear();
    // addresscontroller.clear();
    // adultcontroller.clear();

    Fluttertoast.showToast(msg: "Save Data", toastLength: Toast.LENGTH_SHORT);
  }
}
