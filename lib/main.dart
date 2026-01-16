import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:setstate_use_stateproblem_solving_provider/provider.dart';
import 'package:setstate_use_stateproblem_solving_provider/screenone.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CounterProvider(),
      child: MyApp(),
    ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ScreenOne(),
    );
  }
}