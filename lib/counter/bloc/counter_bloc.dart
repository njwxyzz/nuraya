import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter_event.dart';
import 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterState()) {
    on<CounterIncremented>(_onIncremented);
    on<CounterReset>(_onReset);
    on<CounterTargetChanged>(_onTargetChanged);
  }

  void _onIncremented(CounterIncremented event, Emitter<CounterState> emit) {
    emit(state.copyWith(count: state.count + 1));
  }

  void _onReset(CounterReset event, Emitter<CounterState> emit) {
    emit(state.copyWith(count: 0));
  }

  void _onTargetChanged(CounterTargetChanged event, Emitter<CounterState> emit) {
    emit(state.copyWith(target: event.newTarget, count: 0));
  }
}