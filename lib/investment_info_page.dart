import 'package:flutter/material.dart';

class InvestmentInfoPage extends StatelessWidget {
  const InvestmentInfoPage({super.key});

  final List<Map<String, String>> articles = const [
    {
      'title': 'كيف تبدأ رحلتك الاستثمارية؟',
      'summary': 'خطوات بسيطة تساعدك على فهم عالم الاستثمار والبدء بثقة.'
    },
    {
      'title': 'قصة نجاح: من مبتدئ إلى مستثمر محترف',
      'summary': 'تعرف على تجربة حقيقية لمستثمر بدأ من الصفر وحقق النجاح.'
    },
    {
      'title': 'أخطاء شائعة يجب تجنبها',
      'summary': 'تعلم من أخطاء الآخرين قبل أن تبدأ رحلتك المالية.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('معلومات عن الاستثمار'),
          backgroundColor: Colors.blue.shade800,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: ListView(
            children: [
              const Text(
                'مقالات وقصص استثمارية',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              ...articles.map((article) {
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  child: ListTile(
                    title: Text(article['title']!, style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(article['summary']!),
                    trailing: TextButton(
                      child: const Text('اقرأ المزيد'),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('سيتم عرض المقال لاحقاً')),
                        );
                      },
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }
}
