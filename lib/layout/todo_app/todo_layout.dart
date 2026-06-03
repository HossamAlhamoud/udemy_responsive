import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:sqflite/sqflite.dart';
import 'package:udemy/shared/components/componentes.dart';
import 'package:udemy/shared/components/constants.dart';
import 'package:udemy/shared/cubit/cubit.dart';
import 'package:udemy/shared/cubit/states.dart';

class HomeLayout extends StatelessWidget
{
  var scaffoldkey = GlobalKey<ScaffoldState>();
  var formkey = GlobalKey<FormState>();
  var titleController = TextEditingController();
  var timeController = TextEditingController();
  var dateController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (BuildContext context) => AppCubit()..creatDatabase(),
        child: Builder(
            builder: (context) {
              return BlocConsumer<AppCubit, AppStates>(
                listener: (context, state) {
                  if(state is AppInsertDatabaseState)
                    {
                      Navigator.pop(context);
                    }
                },
                builder: (context, state) {
                  AppCubit cubit = AppCubit.get(context);
                  return Scaffold(
                    key: scaffoldkey,
                    appBar: AppBar(
                      title: Text(
                        cubit.titles[cubit.currentIndex],
                      ),
                      backgroundColor: Colors.blue,
                    ),
                    body: ConditionalBuilder(
                      condition: state is! AppGetDatabaseloadingState,
                      builder: (context) => cubit.screens[cubit.currentIndex],
                      fallback: (context) =>
                          Center(child: CircularProgressIndicator()),
                    ),
                    floatingActionButton: FloatingActionButton(
                      onPressed: () {
                        if (cubit.isBottomSheetShown) {
                          if (formkey.currentState!.validate()) {
                            cubit.insertDatabase(title: titleController.text, time: timeController.text, date: dateController.text);
                            titleController.clear();
                            timeController.clear();
                            dateController.clear();
                          }
                        } else {
                          scaffoldkey.currentState?.showBottomSheet(
                                (context) =>
                                Container(
                                  color: Colors.white,
                                  padding: EdgeInsets.all(20.0),
                                  child: Form(
                                    key: formkey,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        defaultFormField(
                                            isread: false,
                                            controller: titleController,
                                            type: TextInputType.text,
                                            validate: (String? value) {
                                              if (value!.isEmpty) {
                                                return 'title must not be empty';
                                              }
                                              return null;
                                            },
                                            label: 'Task Title',
                                            prefix: Icons.title),
                                        SizedBox(
                                          height: 10.0,
                                        ),
                                        defaultFormField(
                                            isread: true,
                                            controller: timeController,
                                            type: TextInputType.datetime,
                                            validate: (String? value) {
                                              if (value!.isEmpty) {
                                                return 'time must not be empty';
                                              }
                                              return null;
                                            },
                                            onTap: () {
                                              showTimePicker(
                                                context: context,
                                                initialTime: TimeOfDay.now(),
                                              ).then((value) {
                                                timeController.text =
                                                    value!.format(context)
                                                        .toString();
                                              });
                                            },
                                            label: 'Task Time',
                                            prefix: Icons.watch_later_outlined),
                                        SizedBox(
                                          height: 10.0,
                                        ),
                                        defaultFormField(
                                            isread: true,
                                            controller: dateController,
                                            type: TextInputType.datetime,
                                            validate: (String? value) {
                                              if (value!.isEmpty) {
                                                return 'date must not be empty';
                                              }
                                              return null;
                                            },
                                            onTap: () {
                                              showDatePicker(
                                                  context: context,
                                                  firstDate: DateTime.now(),
                                                  lastDate: DateTime.parse(
                                                      '2025-12-31')
                                              ).then((value) {
                                                print(DateFormat.yMMMd().format(
                                                    value!));
                                                dateController.text =
                                                    DateFormat.yMMMd().format(
                                                        value!);
                                              });
                                            },
                                            label: 'Task Date',
                                            prefix: Icons.calendar_month)
                                      ],
                                    ),
                                  ),
                                ),
                            elevation: 15.0,
                          )
                              .closed
                              .then((value) {
                            cubit.changeBottomSheetState(
                                isShow: false, icon: Icons.edit);
                          }
                          );
                          cubit.changeBottomSheetState(
                              isShow: true, icon: Icons.add);
                        };
                      },
                      child: Icon(
                        AppCubit.get(context).fabicon,
                      ),
                    ),
                    bottomNavigationBar: BottomNavigationBar(
                      type: BottomNavigationBarType.fixed,
                      currentIndex: AppCubit
                          .get(context).currentIndex,
                      onTap: (index) {
                        AppCubit.get(context).changeIndex(index);
                      },
                      items:
                      [
                        BottomNavigationBarItem(
                          icon: Icon(Icons.table_rows_sharp),
                          label: 'Tasks',
                        ),
                        BottomNavigationBarItem(
                          icon: Icon(Icons.check_circle),
                          label: 'Done',
                        ),
                        BottomNavigationBarItem(
                          icon: Icon(Icons.archive),
                          label: 'Archived',
                        ),
                      ],
                    ),
                  );
                },
              );
            }
        )
    );
  }
}

