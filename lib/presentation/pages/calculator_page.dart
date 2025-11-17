import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kalkulator_bloc/presentation/bloc/calculator_bloc.dart';

class CalculatorPage extends StatelessWidget {
  const CalculatorPage({super.key});

  Widget _buildButton(
    String text, {
    Color? bg,
    double fontSize = 24,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 18),
            backgroundColor: bg,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(text, style: TextStyle(fontSize: fontSize)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<CalculatorBloc>();

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              alignment: Alignment.bottomRight,
              child: BlocBuilder<CalculatorBloc, CalculatorState>(
                builder: (context, state) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (state.previous.isNotEmpty && state.operator != null)
                        Text(
                          '${state.previous} ${state.operator}',
                          style: TextStyle(fontSize: 18, color: Colors.white54),
                        ),
                      Text(
                        state.display,
                        style: TextStyle(
                          fontSize: 48,
                          color: Colors.white,
                        ),
                      )
                    ],
                  );
                },
              ),
            ),
          ),
          // Button
          Column(
            children: [
              Row(
                children: [
                  _buildButton('C', bg: Colors.grey.shade300, onTap: () => bloc.add(ClearPressed())),
                  _buildButton('DEL', bg: Colors.grey.shade300, onTap: () => bloc.add(DeletePressed())),
                  _buildButton('/', bg: Colors.orange.shade400, onTap: () => bloc.add(OperatorPressed('/'))),
                ],
              ),
              Row(
                children: [
                  _buildButton('7', onTap: () => bloc.add(NumberPressed('7'))),
                  _buildButton('8', onTap: () => bloc.add(NumberPressed('8'))),
                  _buildButton('9', onTap: () => bloc.add(NumberPressed('9'))),
                  _buildButton('x', bg: Colors.orange.shade400, onTap: () => bloc.add(OperatorPressed('*'))),
                ],
              ),
              Row(
                children: [
                  _buildButton('4', onTap: () => bloc.add(NumberPressed('4'))),
                  _buildButton('5', onTap: () => bloc.add(NumberPressed('5'))),
                  _buildButton('6', onTap: () => bloc.add(NumberPressed('6'))),
                  _buildButton('-', bg: Colors.orange.shade400, onTap: () => bloc.add(OperatorPressed('-'))),
                ],
              ),
              Row(
                children: [
                  _buildButton('1', onTap: () => bloc.add(NumberPressed('1'))),
                  _buildButton('2', onTap: () => bloc.add(NumberPressed('2'))),
                  _buildButton('3', onTap: () => bloc.add(NumberPressed('3'))),
                  _buildButton('+', bg: Colors.orange.shade400, onTap: () => bloc.add(OperatorPressed('+'))),
                ],
              ),
              Row(
                children: [
                  _buildButton('0', onTap: () => bloc.add(NumberPressed('0'))),
                  _buildButton('.', onTap: () => bloc.add(DecimalPressed())),
                  _buildButton('=', bg: Colors.orange.shade400, onTap: () => bloc.add(EqualPressed())),
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
