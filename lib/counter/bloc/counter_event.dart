import 'package:equatable/equatable.dart';

abstract class CounterEvent extends Equatable {
  const CounterEvent();

  @override
  List<Object> get props => [];
}

class CounterStarted extends CounterEvent {
  const CounterStarted();
}

class CounterIncremented extends CounterEvent {
  const CounterIncremented();
}

class CounterReset extends CounterEvent {
  const CounterReset();
}

class CounterTargetChanged extends CounterEvent {
  final int newTarget;

  const CounterTargetChanged(this.newTarget);

  @override
  List<Object> get props => [newTarget];
}