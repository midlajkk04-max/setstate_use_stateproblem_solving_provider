import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:setstate_use_stateproblem_solving_provider/provider.dart';
import 'package:setstate_use_stateproblem_solving_provider/screentwo.dart';

class ScreenOne extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final counter = context.watch<CounterProvider>();

    return Scaffold(
      appBar: AppBar(title: Text("Screen 1 - Provider")),
      body: Center(
        child: Text(
          "Count: ${counter.count}",
          style: TextStyle(fontSize: 30),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<CounterProvider>().increment();
        },
        child: Icon(Icons.add),
      ),
      bottomNavigationBar: TextButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ScreenTwo()),
          );
        },
        child: Text("Go to Screen 2"),
      ),
    );
  }
}
