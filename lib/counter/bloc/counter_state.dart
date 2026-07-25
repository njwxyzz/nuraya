import 'package:equatable/equatable.dart';

class CounterState extends Equatable {
  final int count;
  final int target;

  const CounterState({
    this.count = 0,
    this.target = 33,
  });

  bool get reachedTarget => count >= target;

  CounterState copyWith({int? count, int? target}) {
    return CounterState(
      count: count ?? this.count,
      target: target ?? this.target,
    );
  }

  @override
  List<Object> get props => [count, target];
}