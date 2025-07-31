import 'package:flutter/material.dart';
import 'portfolio_data.dart';

class InvestmentFundsPage extends StatelessWidget {
  const InvestmentFundsPage({super.key});

  final List<Map<String, String>> funds = const [
    {
      'name': 'صندوق النمو الآمن',
      'description': 'صندوق منخفض المخاطر بعائد ثابت ومستقر.',
      'return': '6%',
      'price': '1500'
    },
    {
      'name': 'صندوق الدخل الثابت',
      'description': 'استثمار في سندات حكومية وشركات كبيرة.',
      'return': '4.5%',
      'price': '1000'
    },
    {
      'name': 'صندوق التوازن الذكي',
      'description': 'مزيج من الأسهم والسندات لتحقيق توازن بين العائد والمخاطر.',
      'return': '5.2%',
      'price': '1200'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('الصناديق الاستثمارية'),
          backgroundColor: Colors.blue.shade800,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'هنا نستثمر بهدوء',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'بفوائد مؤكدة ومخاطر أقل',
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: funds.length,
                  itemBuilder: (context, index) {
                    final fund = funds[index];
                    return Card(
                      elevation: 4,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        title: Text(fund['name']!),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(fund['description']!),
                            const SizedBox(height: 4),
                            Text('العائد السنوي: ${fund['return']}'),
                            Text('السعر: ${fund['price']} \$'),
                          ],
                        ),
                        trailing: ElevatedButton(
                          onPressed: () {
                            portfolio.add({
                              'type': 'صندوق',
                              'name': fund['name']!,
                              'price': fund['price']!,
                              'description': fund['description']!,
                            });

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('تمت إضافة ${fund['name']} إلى محفظتك'),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue.shade400,
                          ),
                          child: const Text('استثمر الآن'),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
