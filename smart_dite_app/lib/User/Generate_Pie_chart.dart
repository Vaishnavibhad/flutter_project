import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';

class Pie_Chart extends StatefulWidget {
  const Pie_Chart({super.key});

  @override
  State<Pie_Chart> createState() => _Pie_ChartState();
}

class _Pie_ChartState extends State<Pie_Chart> {
  int key = 0;
  String sharedData = '';
  Map<String, double> dataMap = {
    'Calories': 52,
    'Potassium': 107,
    'Carbohydrate ': 14,
    'Protein': 0.3,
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
      centerText: 'Apple Nutrition',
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
                'Apple ',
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
