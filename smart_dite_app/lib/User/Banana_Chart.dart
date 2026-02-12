import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';

class Banana_Chart extends StatefulWidget {
  const Banana_Chart({super.key});

  @override
  State<Banana_Chart> createState() => _Banana_ChartState();
}

class _Banana_ChartState extends State<Banana_Chart> {
  int key = 0;
  String sharedData = '';
  Map<String, double> dataMap = {
    'Calories': 89,
    'Potassium': 358,
    'Carbohydrate ': 23,
    'Protein': 1.0,
  };

  List<Color> colorList = [
    Colors.red,
    Colors.yellow,
    Colors.purple,
    Colors.blue
  ];

  Widget pieChartTwo() {
    return PieChart(
      key: ValueKey(key),
      dataMap: dataMap,
      initialAngleInDegree: 0,
      animationDuration: Duration(milliseconds: 2000),
      chartType: ChartType.ring,
      chartRadius: MediaQuery.of(context).size.width / 3.2,
      ringStrokeWidth: 32,
      colorList: colorList,
      chartLegendSpacing: 32,
      chartValuesOptions: ChartValuesOptions(
          showChartValuesOutside: true,
          showChartValuesInPercentage: true,
          showChartValueBackground: true,
          showChartValues: true,
          chartValueStyle:
              TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
      centerText: 'banana Nutrition',
      legendOptions: LegendOptions(
          showLegendsInRow: false,
          showLegends: true,
          legendShape: BoxShape.rectangle,
          legendPosition: LegendPosition.right,
          legendTextStyle: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          )),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('PieChart'),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // SizedBox(
              //   height: 10,
              // ),
              // Text(
              //   'type 1',
              //   style: TextStyle(fontSize: 40),
              // ),
              // pieChartOne(),
              SizedBox(
                height: 100,
              ),
              Text(
                'Banana Nutrition ',
                style: TextStyle(fontSize: 40),
              ),
              SizedBox(
                height: 100,
              ),
              pieChartTwo(),
            ],
          ),
        ));
  }
}
