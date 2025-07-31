import 'package:flutter/material.dart';

class AskExpertPage extends StatelessWidget {
  const AskExpertPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('اسأل خبير'),
          backgroundColor: Colors.blue.shade800,
        ),
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'نحن هنا دائماً لمساعدتك في النمو  , لا تتردد في الاتصال بنا.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 30),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  // سيتم لاحقاً ربط الزر بوظيفة الاتصال
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('سيتم الاتصال قريباً...')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightBlue.shade300,
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                child: const Text(
                  'اتصل',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
