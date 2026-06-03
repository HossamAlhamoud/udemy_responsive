import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:udemy/modules/basics/counter/cubit/states.dart';

class CounterCubit extends Cubit<CounterStates>
{
  CounterCubit(): super(CounterInitialState(0));
  static CounterCubit get(context)=> BlocProvider.of(context);
  int counter = 0;
  void minus ()
  {
    counter--;
    emit(CounterMinusState(counter));
  }
  void plus ()
  {
    counter++;
    emit(CounterPlusState(counter));
  }
  void clear ()
  {
    counter=0;
    emit(CounterInitialState(counter));
  }
}