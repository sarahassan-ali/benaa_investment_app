import 'package:flutter/material.dart';
import 'portfolio_data.dart';
import 'asset_detail_page.dart';

class PortfolioPage extends StatelessWidget {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('محفظتي الاستثمارية'),
          backgroundColor: Colors.blue.shade800,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: portfolio.isEmpty
              ? const Center(child: Text('لا توجد عناصر في المحفظة حالياً.'))
              : ListView.builder(
                  itemCount: portfolio.length,
                  itemBuilder: (context, index) {
                    final item = portfolio[index];

                    // تحديد الأيقونة حسب النوع
                    IconData icon;
                    if (item['type'] == 'سهم') {
                      icon = Icons.trending_up;
                    } else {
                      icon = Icons.account_balance;
                    }

                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      elevation: 4,
                      child: ListTile(
                        leading: Icon(icon, color: Colors.blue),
                        title: Text(item['name'] ?? ''),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('النوع: ${item['type']}'),
                            if (item['price'] != null)
                              Text('السعر: ${item['price']} \$'),
                            if (item['change'] != null)
                              Text('التغيير: ${item['change']}'),
                          ],
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AssetDetailPage(asset: item),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
