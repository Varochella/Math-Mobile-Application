import 'package:flutter/material.dart';
import 'counter.dart';

class HomePage extends StatelessWidget {
  final String email;

  const HomePage({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CounterPage()
    );
  }
}