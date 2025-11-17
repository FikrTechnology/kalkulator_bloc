part of 'calculator_bloc.dart';

class CalculatorState extends Equatable {
  final String display; // untuk menampilkan angka di layar
  final String? operator; // untuk menyimpan operator yang dipilih
  final String previous; // untuk menyimpan angka sebelumnya
  final String current; // untuk menyimpan angka saat ini
  final bool overwrite; // untuk menentukan apakah angka saat ini akan ditimpa

  const CalculatorState({
    required this.display,
    required this.previous,
    required this.current,
    this.operator,
    this.overwrite = false,
  });

  factory CalculatorState.initial() => CalculatorState(
    display: '0',
    previous: '',
    current: '',
    operator: null,
    overwrite: false,
  );

  CalculatorState copyWith({
    String? display,
    String? operator,
    String? previous,
    String? current,
    bool? overwrite,
  }) {
    return CalculatorState(
      display: display ?? this.display,
      operator: operator ?? this.operator,
      previous: previous ?? this.previous,
      current: current ?? this.current,
      overwrite: overwrite ?? this.overwrite,
    );
  }

  @override
  List<Object?> get props => [display, previous, current, operator, overwrite];
}
