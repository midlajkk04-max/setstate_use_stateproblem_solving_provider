import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:setstate_use_stateproblem_solving_provider/provider.dart';


class ScreenTwo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final counter = context.watch<CounterProvider>();

    return Scaffold(
      appBar: AppBar(title: Text("Screen 2 - Provider")),
      body: Center(
        child: Text(
          "Count: ${counter.count}",
          style: TextStyle(fontSize: 30),
        ),
      ),
    );
  }
}
