abstract class CounterStates {}

class CounterInitialState extends CounterStates {
  final int counter;

  CounterInitialState(this.counter);
}

class CounterMinusState extends CounterStates
{
  final int counter;

  CounterMinusState(this.counter);
}

class CounterPlusState extends CounterStates
{
  final int counter;

  CounterPlusState(this.counter);
}