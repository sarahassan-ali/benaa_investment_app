import 'package:flutter/material.dart';
import 'portfolio_data.dart';
import 'stock_detail_page.dart';
class StocksPage extends StatefulWidget {
  const StocksPage({super.key});

  @override
  State<StocksPage> createState() => _StocksPageState();
}

class _StocksPageState extends State<StocksPage> {
  String? selectedCategory;

  final List<Map<String, dynamic>> globalStocks = const [
    {'name': 'Apple', 'price': 192.15, 'change': '+1.3%'},
    {'name': 'Tesla', 'price': 264.89, 'change': '-0.5%'},
    {'name': 'Amazon', 'price': 134.65, 'change': '+2.1%'},
  ];

  final List<Map<String, dynamic>> arabStocks = const [
    {'name': 'كابو السودانيه', 'price': 34.2, 'change': '+0.8%'},
    {'name': ' البنك الأهلي المصري', 'price': 56.7, 'change': '-1.2%'},
    {'name': 'اتصالات الإمارات', 'price': 26.9, 'change': '+0.4%'},
  ];

  Widget _buildStockList(List<Map<String, dynamic>> stocks) {
    return ListView.builder(
      itemCount: stocks.length,
      itemBuilder: (context, index) {
        final stock = stocks[index];
        return Card(
          elevation: 4,
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: ListTile(
            title: GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StockDetailPage(
          name: stock['name'],
          price: stock['price'],
          change: stock['change'],
        ),
      ),
    );
  },
  child: Text(
    stock['name'],
    style: const TextStyle(
      color: Colors.blue,
      decoration: TextDecoration.underline,
    ),
  ),
),

            subtitle: Text('السعر: ${stock['price']} | التغيير: ${stock['change']}'),
            trailing: ElevatedButton(
              onPressed: () {
                portfolio.add({
                  'type': 'سهم',
                  'name': stock['name'],
                  'price': stock['price'].toString(),
                  'change': stock['change'],
                });

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('تمت إضافة ${stock['name']} إلى محفظتك'),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade400,
              ),
              child: const Text('شراء'),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCircleButton(String label, String value) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = value;
        });
      },
      child: Column(
        children: [
          CircleAvatar(
            radius: 90,
            backgroundColor: Colors.blue.shade300,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Center(
                child: Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('الأسهم'),
          backgroundColor: Colors.blue.shade800,
          leading: selectedCategory != null
              ? IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () {
                    setState(() {
                      selectedCategory = null;
                    });
                  },
                )
              : null,
        ),
        body: selectedCategory == null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
                  child: Wrap(
                    spacing: 40,
                    runSpacing: 40,
                    alignment: WrapAlignment.center,
                    children: [
                      _buildCircleButton('أسهم عالمية', 'global'),
                      _buildCircleButton('أسهم عربية', 'arab'),
                    ],
                  ),
                ),
              )
            : _buildStockList(
                selectedCategory == 'global' ? globalStocks : arabStocks),
      ),
    );
  }
}

