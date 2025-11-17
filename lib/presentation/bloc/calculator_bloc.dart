import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kalkulator_bloc/usecases/perform_operation.dart';

part 'calculator_event.dart';
part 'calculator_state.dart';

class CalculatorBloc extends Bloc<CalculatorEvent, CalculatorState> {
  final PerformOperation performOperation;

  CalculatorBloc({required this.performOperation})
    : super(CalculatorState.initial()) {
    on<NumberPressed>(_onNumberPressed);
    on<DecimalPressed>(_onDecimalPressed);
    on<OperatorPressed>(_onOperatorPressed);
    on<ClearPressed>(_onClearPressed);
    on<DeletePressed>(_onDeletePressed);
    on<EqualPressed>(_onEqualsPressed);
  }

  void _onNumberPressed(NumberPressed event, Emitter<CalculatorState> emit) {
    final num = event.number;
    String current = state.current;

    if (state.overwrite) {
      current = num;
    } else {
      if (current == "0") {
        current = num;
      } else {
        current += num;
      }
    }

    final display = current.isEmpty ? '0' : current;
    emit(state.copyWith(current: current, display: display, overwrite: false));
  }

  void _onDecimalPressed(DecimalPressed event, Emitter<CalculatorState> emit) {
    String current = state.current;

    if (state.overwrite) {
      current = '0.';
    } else if (!current.contains('.')) {
      current = current.isEmpty ? '0.' : ('$current.');
    }
    emit(state.copyWith(current: current, display: current, overwrite: false));
  }

  void _onOperatorPressed(
    OperatorPressed event,
    Emitter<CalculatorState> emit,
  ) {
    final op = event.operator;

    // Case 1: User belum input sama sekali
    if (state.current.isEmpty && state.previous.isEmpty) {
      // nothing to do, operator pressed first -> treat as 0 operator
      emit(
        state.copyWith(
          previous: '0',
          operator: op,
          overwrite: true,
          display: '0',
        ),
      );
      return;
    }

    // Case 2: previous kosong -> pindahkan current => previous
    if (state.previous.isEmpty && state.current.isNotEmpty) {
      emit(
        state.copyWith(
          previous: state.current,
          operator: op,
          current: '',
          overwrite: true,
          display: state.current,
        ),
      );
    }

    // Case 3: previous sudah ada, current masing kosong -> user hanya mengganti operator
    if (state.previous.isNotEmpty && state.current.isEmpty) {
      emit(state.copyWith(operator: op));
      return;
    }

    // Case 4: previous dan current ada -> lakukan perhitungan
    try {
      final a = double.parse(state.previous);
      final b = double.parse(state.current);
      final result = performOperation(a, b, state.operator ?? op);
      final resultStr = _formatResult(result);
      emit(
        state.copyWith(
          previous: resultStr,
          operator: op,
          current: '',
          overwrite: true,
          display: resultStr,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          display: 'Error',
        ),
      );
    }
  }

  void _onEqualsPressed(EqualPressed event, Emitter<CalculatorState> emit) {
    if (state.previous.isEmpty ||
        state.current.isEmpty ||
        state.operator == null) {
      // nothing to compute
      final display = state.current.isEmpty
          ? (state.previous.isEmpty ? '0' : state.previous)
          : state.current;
      emit(state.copyWith(display: display, overwrite: true));
      return;
    }

    try {
      final a = double.parse(state.previous);
      final b = double.parse(state.current);
      final result = performOperation(a, b, state.operator!);
      final resultStr = _formatResult(result);
      emit(
        state.copyWith(
          previous: '',
          operator: null,
          current: resultStr,
          overwrite: true,
          display: resultStr,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          previous: '',
          operator: null,
          current: '',
          overwrite: true,
          display: 'Error',
        ),
      );
    }
  }

  void _onClearPressed(ClearPressed event, Emitter<CalculatorState> emit) {
    emit(CalculatorState.initial());
  }

  void _onDeletePressed(DeletePressed event, Emitter<CalculatorState> emit) {
    if (state.overwrite) {
      emit(state.copyWith(current: '', display: '0', overwrite: false));
      return;
    }

    if (state.current.isNotEmpty) {
      final newCurrent = state.current.substring(0, state.current.length - 1);
      final display = newCurrent.isEmpty ? '0' : newCurrent;
      emit(state.copyWith(current: newCurrent, display: display));
    }
  }

  String _formatResult(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    } else {
      return value
          .toStringAsFixed(8)
          .replaceAll(RegExp(r'0+$'), '')
          .replaceAll(RegExp(r'\.$'), '');
    }
  }
}
