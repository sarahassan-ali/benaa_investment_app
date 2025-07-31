import 'package:flutter/material.dart';
import 'ask_expert_page.dart';
import 'investment_info_page.dart';
import 'stocks_page.dart';
import 'investment_funds_page.dart';
import 'portfolio_page.dart'; 
import 'User_Porfile_Page.dart';   

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, dynamic>> options = const [
    {'label': 'معلومات عن الاستثمار', 'icon': Icons.book, 'page': InvestmentInfoPage()},
    {'label': 'اسأل خبير', 'icon': Icons.support_agent, 'page': AskExpertPage()},
    {'label': 'الأسهم', 'icon': Icons.show_chart, 'page': StocksPage()},
    {'label': 'صناديق استثمارية', 'icon': Icons.savings, 'page': InvestmentFundsPage()},
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.grey.shade100,
        appBar: AppBar(
          backgroundColor: Colors.blue.shade800,
          elevation: 6,
          toolbarHeight: 80,
          leading: IconButton(
  icon: const Icon(Icons.account_circle, color: Colors.white),
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => UserProfilePage()),
    );
  },
),
actions: [
  IconButton(
    icon: const Icon(Icons.account_balance_wallet, color: Colors.white),
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const PortfolioPage()),
      );
    },
  ),
],

          title: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.trending_up, color: Colors.white, size: 24),
              SizedBox(height: 4),
              Text(
                'بناء',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
              ),
              Text(
                'الاستثمار ثقة',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ],
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
          child: Column(
            children: [
              Text(
                'قرار اليوم، نجاح الغد',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade800,
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 4, 
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 1,
                  children: options.map((option) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => option['page']),
                        );
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundColor: Colors.blue.shade300,
                            child: Icon(option['icon'], size: 40, color: Colors.white),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            option['label'],
                            style: const TextStyle(fontSize: 16),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
