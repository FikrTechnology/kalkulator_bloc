import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kalkulator_bloc/presentation/bloc/calculator_bloc.dart';
import 'package:kalkulator_bloc/presentation/pages/calculator_page.dart';
import 'package:kalkulator_bloc/usecases/perform_operation.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final performOperation = PerformOperation();
    
    return MaterialApp(
      home: BlocProvider(
        create: (_) => CalculatorBloc(performOperation: performOperation),
        child: CalculatorPage(),
      ),
    );
  }
}
