import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/counter_provider.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = Provider.of<CounterProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text("Summary")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('counter: ${counter.count}', style: TextStyle(fontSize: 24)),
            SizedBox(height: 20),
            Text('Theme: Dark Mode', style: TextStyle(fontSize: 24)),
          ],
        ),
      ),
    );
  }
}
