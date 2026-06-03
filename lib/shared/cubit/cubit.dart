import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sqflite/sqflite.dart';
import 'package:udemy/modules/todo_app/archived_tasks/archived_tasks_screen.dart';
import 'package:udemy/modules/todo_app/done_tasks/done_tasks_screen.dart';
import 'package:udemy/modules/todo_app/new_tasks/new_tasks_screen.dart';
import 'package:udemy/shared/cubit/states.dart';
import 'package:udemy/shared/network/local/cache_helper.dart';

class AppCubit extends Cubit<AppStates>
{
  List <Map> newtasks = [];
  List <Map> donetasks = [];
  List <Map> archivedtasks = [];

  late Database database;
  AppCubit() : super(AppInitialState())
  {
    creatDatabase();
  }

  static AppCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;
  List <Widget> screens = [
    NewTasksScreen(),
    DoneTasksScreen(),
    ArchivedTasksScreen(),
  ];
  List <String> titles = [
    'Tasks',
    'Done Tasks',
    'Archived Tasks',
  ];
  void changeIndex (int index)
  {
    currentIndex=index;
    emit(AppChangeBottomNavBarState());
  }
  bool isBottomSheetShown = false;
  IconData fabicon = Icons.edit;
  void changeBottomSheetState({
    required bool isShow,
    required IconData icon,
  }) {
    isBottomSheetShown = isShow;
    fabicon = icon;
    emit(AppChangeBottomSheetState());
  }

  Future<void> creatDatabase () async
  {
    openDatabase(
      'todo.db',
      version: 1,
      onCreate: (database , version)
      {
        print('database created');
        database.execute('CREATE TABLE tasks (id INTEGER PRIMARY KEY, title TEXT, time TEXT, date TEXT, status TEXT)').then((value)
        {
          print('table created');
        }).catchError((error){
          print('Error when creating table ${error.toString()}');
        });
      },
      onOpen: (database)
      {
         getDataFromDatabase(database);
        print('database opened');
      },
    ).then((value)
    {
      database= value;
      emit(AppCreateDatabaseState());
    });
  }


  insertDatabase({
    required String title,
    required String time,
    required String date,
  }) async {
    await database.transaction((txn) async {
      int id = await txn.rawInsert(
          'INSERT INTO tasks (title, time, date, status) VALUES(?, ?, ?, ?)',
        [title, time, date, "new"]
      );
      print('$id inserted successfully');
      emit(AppInsertDatabaseState());
      getDataFromDatabase(database);
    });
  }
  void getDataFromDatabase (database)
  {
    emit(AppGetDatabaseloadingState());
    newtasks = [];
    donetasks = [];
    archivedtasks = [];
    database.rawQuery('SELECT * FROM tasks').then((value)
    {
      value.forEach((element) {
        if(element['status'] == 'new')
          newtasks.add(element);
        else if(element['status'] == 'done')
          donetasks.add(element);
        else if(element['status'] == 'archived')
          archivedtasks.add(element);
      });
      emit(AppGetDatabaseState());
    });
  }

  Future<void> updateData ({
    required String status,
    required int id,
}) async
  {
    database.rawUpdate(
      'UPDATE Tasks SET status = ? WHERE id =?',
      ['$status', id],
    ).then((value) {
      getDataFromDatabase (database);
      emit(AppUpdateDatabaseloadingState());
    });
  }
  Future<void> deleteData({
    required int id,
}) async
  {
    database.rawDelete(
      'DELETE FROM Tasks WHERE id =?',
      [id],
    ).then((value) {
      getDataFromDatabase (database);
      emit(AppDeleteFromDatabaseState());
    });
  }
  bool isDark = false;

  void changeAppMode({bool? fromShared})
  {
    if(fromShared != null)
      {
        isDark= fromShared;
        emit(AppChangeModeState());
      }
    else
    {
      isDark = !isDark;
      CacheHelper.putBoolean(key: 'isDark', value: isDark).then((value) {
        emit(AppChangeModeState());
      });
    }
  }
}