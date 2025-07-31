import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class StockDetailPage extends StatelessWidget {
  final String name;
  final double price;
  final String change;

  const StockDetailPage({
    super.key,
    required this.name,
    required this.price,
    required this.change,
  });

  // بيانات افتراضية لأسعار السهم
  List<FlSpot> getSampleData() {
    return [
      const FlSpot(1, 190),
      const FlSpot(2, 192),
      const FlSpot(3, 189),
      const FlSpot(4, 193),
      const FlSpot(5, 192),
      const FlSpot(6, 194),
      const FlSpot(7, 192.15),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(name),
          backgroundColor: Colors.blue.shade800,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('السعر الحالي: \$${price.toStringAsFixed(2)}', style: const TextStyle(fontSize: 20)),
              Text('التغيير: $change', style: const TextStyle(fontSize: 18, color: Colors.grey)),
              const SizedBox(height: 30),

              const Text('أداء السهم خلال الأسبوع:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

              const SizedBox(height: 16),

              SizedBox(
                height: 250,
                child: LineChart(
                  LineChartData(
                    backgroundColor: Colors.white,
                    borderData: FlBorderData(show: false),
                    titlesData: FlTitlesData(
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 30,
                          getTitlesWidget: (value, meta) {
                            return Text('يوم ${value.toInt()}');
                          },
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: true),
                      ),
                      topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    ),
                    lineBarsData: [
                      LineChartBarData(
                        spots: getSampleData(),
                        isCurved: true,
                        color: Colors.blue,
                        dotData: FlDotData(show: true),
                        belowBarData: BarAreaData(show: true, color: Colors.blue.withOpacity(0.2)),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),
              const Text('تفاصيل أخرى قادمة قريباً...', style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}
