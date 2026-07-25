import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'counter_event.dart';
import 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterState()) {
    on<CounterStarted>(_onStarted);
    on<CounterIncremented>(_onIncremented);
    on<CounterReset>(_onReset);
    on<CounterTargetChanged>(_onTargetChanged);
  }

  Future<void> _onStarted(
      CounterStarted event, Emitter<CounterState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    final savedCount = prefs.getInt('count') ?? 0;
    final savedTarget = prefs.getInt('target') ?? 33;
    emit(state.copyWith(count: savedCount, target: savedTarget));
  }

  Future<void> _onIncremented(
      CounterIncremented event, Emitter<CounterState> emit) async {
    final newCount = state.count + 1;
    emit(state.copyWith(count: newCount));
    await _saveToPrefs(count: newCount);
  }

  Future<void> _onReset(
      CounterReset event, Emitter<CounterState> emit) async {
    emit(state.copyWith(count: 0));
    await _saveToPrefs(count: 0);
  }

  Future<void> _onTargetChanged(
      CounterTargetChanged event, Emitter<CounterState> emit) async {
    emit(state.copyWith(target: event.newTarget, count: 0));
    await _saveToPrefs(count: 0, target: event.newTarget);
  }

  Future<void> _saveToPrefs({int? count, int? target}) async {
    final prefs = await SharedPreferences.getInstance();
    if (count != null) await prefs.setInt('count', count);
    if (target != null) await prefs.setInt('target', target);
  }
}