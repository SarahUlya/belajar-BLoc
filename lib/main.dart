import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:latihan3_11pplg/BLoc/calculator_bloc.dart';
import 'package:latihan3_11pplg/Pages/calculator_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => CalculatorBloc(),
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorPage(),
    ),
    );
  }
}

