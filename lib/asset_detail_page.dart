import 'package:flutter/material.dart';

class AssetDetailPage extends StatelessWidget {
  final Map<String, dynamic> asset;

  const AssetDetailPage({super.key, required this.asset});

  @override
  Widget build(BuildContext context) {
    final isStock = asset['type'] == 'سهم';

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(asset['name']),
          backgroundColor: Colors.blue.shade800,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('النوع: ${asset['type']}', style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 10),
              Text('السعر: ${asset['price']} \$', style: const TextStyle(fontSize: 18)),
              if (isStock && asset['change'] != null) ...[
                const SizedBox(height: 10),
                Text('التغيير: ${asset['change']}', style: const TextStyle(fontSize: 18)),
              ],
              if (!isStock && asset['description'] != null) ...[
                const SizedBox(height: 10),
                Text('الوصف:', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 4),
                Text(asset['description'], style: const TextStyle(fontSize: 16)),
              ],
              const Spacer(),
              const Center(
                child: Text(
                  ' سيتم لاحقًا إضافة رسم بياني وتحليل مفصل',
                  style: TextStyle(color: Colors.grey),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
