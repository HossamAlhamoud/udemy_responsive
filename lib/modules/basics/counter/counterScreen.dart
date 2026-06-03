import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:udemy/modules/basics/counter/cubit/cubit.dart';
import 'package:udemy/modules/basics/counter/cubit/states.dart';

class counterScreen extends StatelessWidget {


  @override
  Widget build(BuildContext context) {

    return BlocProvider(
      create: (BuildContext context) => CounterCubit(),
      child: BlocConsumer< CounterCubit , CounterStates >(
        listener: (context, state) {
          if (state is CounterMinusState) 
            {
              print('minus state ${state.counter}');
            }
          if (state is CounterPlusState)
          {
            print('plus state ${state.counter}');
          }
          if (state is CounterInitialState)
          {
            print('initial state ${state.counter}');
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.blue,
              title: Text(
                'Counter',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton(onPressed: ()
                      {
                        CounterCubit.get(context).minus();
                      },
                          child: Text(
                            'MINUS',
                            style: TextStyle(
                                fontSize: 20.0,
                                color:Colors.blue
                            ),
                          )),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20.0,
                        ),
                        child: Text(
                          '${CounterCubit.get(context).counter}',
                          style: TextStyle(
                            fontSize: 30.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      TextButton(onPressed: ()
                      {
                        CounterCubit.get(context).plus();
                      }
                        ,child: Text(
                          'PLUS',
                          style: TextStyle(
                              fontSize: 20.0,
                              color:Colors.blue
                          ),
                        ),
                      ),
                    ],
                  ),
                  TextButton(onPressed: ()
                      {
                        CounterCubit.get(context).clear();
                      }
                      ,child: Text(
                        'CLEAR',
                        style: TextStyle(
                          fontSize: 20.0,
                          color: Colors.blue,
                        ),
                      ))
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}



