import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_frontend/models/api_service.dart';

class ChartScreen extends StatefulWidget {
  const ChartScreen({super.key});

  @override
  State<ChartScreen> createState() =>
      _ChartScreenState();
}

class _ChartScreenState extends State<ChartScreen> {

  List data = [];

  @override
  void initState() {
    super.initState();
    loadChart();
  }

  Future<void> loadChart() async {

    data = await ApiService.getChartData();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Charts"),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: BarChart(

          BarChartData(

            barGroups: data.asMap().entries.map((entry) {

              int index = entry.key;
              var item = entry.value;

              return BarChartGroupData(
                x: index,
                barRods: [
                  BarChartRodData(
                    toY: item["salary"].toDouble(),
                  )
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}