import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:udemy/layout/news_app/cubit/cubit.dart';
import 'package:udemy/layout/news_app/cubit/states.dart';
import 'package:udemy/modules/news_app/search/search_screen.dart';
import 'package:udemy/shared/components/componentes.dart';
import 'package:udemy/shared/cubit/cubit.dart';

class NewsLayout extends StatelessWidget {
  const NewsLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NewsCubit, NewsStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = NewsCubit.get(context);
        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'News App',
            ),
            actions: [
              IconButton(onPressed: (){
                navigateTo(context, const NewsSearchScreen());
              }, icon: const Icon(
                Icons.search,
              )),
              IconButton(onPressed: ()
              {
                AppCubit.get(context).changeAppMode();

              }, icon: const Icon(
                Icons.brightness_4,
              ))
            ],
          ),
          body: cubit.screens[cubit.currentIndex],
          bottomNavigationBar: BottomNavigationBar(
            items: cubit.bottomItems,
            currentIndex: cubit.currentIndex,
            onTap: (index)
            {
              cubit.changeBottomNavBar(index);
            },
          ),
        );
      },
    );
  }
}
