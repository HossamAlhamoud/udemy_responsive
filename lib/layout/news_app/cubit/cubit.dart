import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:udemy/layout/news_app/cubit/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:udemy/layout/news_app/cubit/states.dart';
import 'package:udemy/modules/news_app/business/business_screen.dart';
import 'package:udemy/modules/news_app/science/science_screen.dart';
import 'package:udemy/modules/news_app/sports/sports_screen.dart';
import 'package:udemy/shared/network/remote/dio_helper.dart';

class NewsCubit extends Cubit<NewsStates>
{
  NewsCubit() : super(NewsInitialState());
  static NewsCubit get(context) => BlocProvider.of(context);
int currentIndex = 0;
List<BottomNavigationBarItem> bottomItems = [
  BottomNavigationBarItem(
    icon: Icon(
      Icons.business_outlined,
    ),
    label: 'Business'
  ),
  BottomNavigationBarItem(
      icon: Icon(
        Icons.sports,
      ),
      label: 'Sports'
  ),
  BottomNavigationBarItem(
      icon: Icon(
        Icons.science_rounded,
      ),
      label: 'Health'
  ),
];
List<Widget> screens = [
  BusinessScreen(),
  SportsScreen(),
  HealthScreen(),
];
void changeBottomNavBar(int index)
{
  currentIndex = index;
  if(index == 1)
    getSports();
  if(index == 2)
    getHealth();
  emit(NewsBottomNavState());
}
List<dynamic> business = [];

  void getBusiness () {
  emit(NewsGetBusinessLoadingState());
  DioHelper.getData(
      url: 'top-headlines',
      query: {
        'country' : 'us',
        'lang' : 'en',
        'category' : 'business',
        'token': '7d9f9dbd7009263946ee31af1561a5ff',
      }
  ).then((value) {
    business = value.data['articles'];
    print(business[0]['title']);
    emit(NewsGetBusinessSuccessState());
  }).catchError((error) {
    print(error.toString());
    emit(NewsGetBusinessErrorState(error.toString()));
  });
}

List<dynamic> sports = [];

  void getSports () {
    emit(NewsGetSportsLoadingState());
    if(sports.length == 0)
      {
        DioHelper.getData(
            url: 'top-headlines',
            query: {
              'country' : 'us',
              'lang' : 'en',
              'topic' : 'sports',
              'token': '7d9f9dbd7009263946ee31af1561a5ff',
            }
        ).then((value) {
          sports = value.data['articles'];
          print(sports[0]['title']);
          emit(NewsGetSportsSuccessState());
        }).catchError((error) {
          print(error.toString());
          emit(NewsGetSportsErrorState(error.toString()));
        });
      }else {
      emit(NewsGetSportsSuccessState());
    }
  }

List<dynamic> health = [];

  void getHealth () {
    emit(NewsGetHealthLoadingState());
    if(health.length == 0)
      {
        DioHelper.getData(
            url: 'top-headlines',
            query: {
              'country' : 'us',
              'lang' : 'en',
              'category' : 'health',
              'token': '7d9f9dbd7009263946ee31af1561a5ff',
            }
        ).then((value) {
          health = value.data['articles'];
          print(health[0]['title']);
          emit(NewsGetHealthSuccessState());
        }).catchError((error) {
          print(error.toString());
          emit(NewsGetHealthErrorState(error.toString()));
        });
      }else {
      emit(NewsGetHealthSuccessState());
    }
  }

  List<dynamic> search = [];

  void getSearch (String value) {

    emit(NewsGetHealthLoadingState());
    DioHelper.getData(
        url: 'search',
        query: {
          'q' : '$value',
          'token': '7d9f9dbd7009263946ee31af1561a5ff',
        }
    ).then((value) {
      search = value.data['articles'];
      print(search[0]['title']);
      emit(NewsGetSearchSuccessState());
    }).catchError((error) {
      print(error.toString());
      emit(NewsGetSearchErrorState(error.toString()));
    });
  }
}



