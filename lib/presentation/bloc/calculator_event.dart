part of 'calculator_bloc.dart';

sealed class CalculatorEvent extends Equatable {
  const CalculatorEvent();

  @override
  List<Object?> get props => [];
}

class NumberPressed extends CalculatorEvent {
  final String number;

  const NumberPressed(this.number);

  @override
  List<Object?> get props => [number];
}

class DecimalPressed extends CalculatorEvent {}

class OperatorPressed extends CalculatorEvent {
  final String operator;

  const OperatorPressed(this.operator);

  @override
  List<Object?> get props => [operator];
}

class ClearPressed extends CalculatorEvent {}

class DeletePressed extends CalculatorEvent {}

class EqualPressed extends CalculatorEvent {}
