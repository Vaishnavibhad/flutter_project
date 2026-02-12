import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';

class Dal_Chart extends StatefulWidget {
  const Dal_Chart({super.key});

  @override
  State<Dal_Chart> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<Dal_Chart> {
  int key = 0;
  String sharedData = '';
  Map<String, double> dataMap = {
    'Calories': 222,
    'Potassium': 713,
    'Carbohydrate ': 34,
    'Protein': 14,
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
      centerText: 'Dal Nutrition',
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
                'Dal Nutrition ',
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
