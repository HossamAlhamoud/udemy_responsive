import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:udemy/layout/shop_app/cubit/cubit.dart';
import 'package:udemy/layout/shop_app/cubit/states.dart';
import 'package:udemy/modules/shop_app/login/shop_login_screen.dart';
import 'package:udemy/modules/shop_app/search/search_screen.dart';
import 'package:udemy/shared/components/componentes.dart';
import 'package:udemy/shared/network/local/cache_helper.dart';

class ShopLayout extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShopCubit,ShopStates>(
      listener: (context,state) {},
      builder: (context,state) {
        var cubit = ShopCubit.get(context);

        return Scaffold(
          appBar: AppBar(
            title: Text(
              'Salla',
              style: TextStyle(
                fontSize: 20.0,
              ),
            ),
            actions: [
              IconButton(onPressed: ()
              {
                navigateTo(context, SearchScreen());
              }, icon: Icon(Icons.search),)
            ],
          ),
          body: cubit.bottomScreens[cubit.currentIndex],
            bottomNavigationBar: BottomNavigationBar(
              onTap: (index)
              {
                cubit.ChangeBottom(index);
              },
              currentIndex: cubit.currentIndex,
              items: [
                BottomNavigationBarItem(
                    icon: Icon(
                        Icons.home
                    ),
                    label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                      Icons.table_rows,
                  ),
                  label: 'Cateogries',
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                      Icons.production_quantity_limits,
                  ),
                  label: 'Products',
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                      Icons.settings,
                  ),
                  label: 'Settings',
                ),

              ],
            ),
        );
      },
    );
  }
}
