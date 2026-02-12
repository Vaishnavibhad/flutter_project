import 'package:flutter/material.dart';

class BMI_Cal extends StatefulWidget {
  const BMI_Cal({super.key});

  @override
  State<BMI_Cal> createState() => _BMI_CalState();
}

class _BMI_CalState extends State<BMI_Cal> {
  var num = TextEditingController();
  var num1 = TextEditingController();
  var num2 = TextEditingController();
  String selectOption = 'Male';
  String? result;
  IconData? iconData;
  String? resultInfo;
  Color? color;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'BMI Calculator',
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          backgroundColor: Color(0xFFEFEFEF),
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              'BMI Calculator',
              style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo),
            ),
          ),
          body: SingleChildScrollView(
            child: Column(children: [
              SizedBox(
                height: 10,
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 15),
                padding: EdgeInsets.all(30),
                color: Colors.white,
                child: Row(
                  children: [
                    Text(
                      'Age',
                      style: TextStyle(fontSize: 20),
                    ),
                    SizedBox(width: 20.0),
                    Container(
                      width: 50.0,
                      child: TextField(
                        controller: num,
                        decoration: InputDecoration(fillColor: Colors.indigo),
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    SizedBox(
                      width: 40,
                    ),
                    Expanded(
                      child: Container(
                        width: 100,
                        child: DropdownButton<String>(
                          value: selectOption,
                          onChanged: (String? newValue) {
                            setState(() {
                              selectOption = newValue!;
                            });
                          },
                          items: [
                            DropdownMenuItem(
                              value: 'Male',
                              child: Text('Male'),
                            ),
                            DropdownMenuItem(
                              value: 'Female',
                              child: Text('Female'),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 15),
                padding: EdgeInsets.all(20),
                color: Colors.white,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Weight',
                          style: TextStyle(
                            fontSize: 20,
                          ),
                        ),
                        SizedBox(
                          width: 20.0,
                        ),
                        Container(
                          width: 120.0,
                          child: TextField(
                            controller: num1,
                            decoration:
                                InputDecoration(fillColor: Colors.indigo),
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        SizedBox(
                          width: 10.0,
                        ),
                        Text(
                          'Kg',
                          style: TextStyle(
                            fontSize: 15,
                          ),
                        )
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Height',
                          style: TextStyle(
                            fontSize: 20,
                          ),
                        ),
                        SizedBox(
                          width: 20.0,
                        ),
                        Container(
                          width: 120.0,
                          child: TextField(
                            controller: num2,
                            decoration:
                                InputDecoration(fillColor: Colors.indigo),
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        SizedBox(
                          width: 10.0,
                        ),
                        Text(
                          'In',
                          style: TextStyle(
                            fontSize: 15,
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        var weight = double.parse(num1.text);
                        var height = double.parse(num2.text);
                        var heightInMeter = height * 0.0254;
                        var bmi = weight / (heightInMeter * heightInMeter);

                        result = bmi.toStringAsFixed(2);

                        if (bmi < 18.5) {
                          iconData = Icons.warning;
                          resultInfo = 'UnderWeight';
                          color = Colors.red;
                        } else if (bmi >= 18.5 && bmi < 25) {
                          iconData = Icons.check;
                          resultInfo = 'Normal Weight';
                          color = Colors.yellow;
                        } else if (bmi >= 25 && bmi < 30) {
                          iconData = Icons.warning;
                          resultInfo = 'OverWeight';
                          color = Colors.redAccent;
                        } else {
                          iconData = Icons.dangerous;
                          resultInfo = 'Obses';
                          color = Colors.red;
                        }
                      });
                    },
                    child: Text('Calculate'),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    child: Text('Reset'),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange),
                  )
                ],
              ),
              SizedBox(
                height: 30,
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 15),
                padding: EdgeInsets.all(20),
                height: 300,
                color: Colors.white,
                child: Center(
                  child: Column(
                    children: [
                      Text(
                        result != null ? "BMI Is-  $result" : '',
                        style: TextStyle(
                            fontSize: 30, fontWeight: FontWeight.normal),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      Text(
                        resultInfo != null ? "$resultInfo" : '',
                        style: TextStyle(
                            fontSize: 30, fontWeight: FontWeight.normal),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      Icon(
                        iconData,
                        size: 80,
                        color: color ?? Colors.black,
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 20.0,
              )
            ]),
          ),
        ));
  }
}
