import 'package:bloc/bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:udemy/layout/news_app/news_layout.dart';
import 'package:udemy/layout/shop_app/cubit/cubit.dart';
import 'package:udemy/layout/shop_app/shop_layout.dart';
import 'package:udemy/layout/social_app/cubit/cubit.dart';
import 'package:udemy/layout/social_app/social_layout.dart';
import 'package:udemy/layout/todo_app/todo_layout.dart';
import 'package:udemy/modules/shop_app/login/shop_login_screen.dart';
import 'package:udemy/modules/shop_app/on_boarding/on_boarding_screen.dart';
import 'package:udemy/modules/social_app/social_login_screen/social_login_screen.dart';
import 'package:udemy/shared/bloc_observer.dart';
import 'package:flutter/services.dart';
import 'package:udemy/shared/components/constants.dart';
import 'package:udemy/shared/cubit/states.dart';
import 'package:udemy/shared/network/local/cache_helper.dart';
import 'package:udemy/shared/network/remote/dio_helper.dart';
import 'package:udemy/shared/styles/themes.dart';
import 'layout/news_app/cubit/cubit.dart';
import 'package:udemy/shared/cubit/cubit.dart';

void main() async
{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  Bloc.observer = MyBlocObserver();
  DioHelper.init();
  await CacheHelper.init();

  bool? isDark = CacheHelper.getData(key: 'isDark');

  Widget widget;
  //bool? onBoarding = CacheHelper.getData(key: 'onBoarding');
  //token = CacheHelper.getData(key: 'token');
   uId = CacheHelper.getData(key: 'uId');

 /* if(onBoarding != null)
    {
      if(token != null) widget = ShopLayout();
      else widget = ShopLoginScreen();
    } else {
    widget = OnBoardingScreen();
  } */

  if(uId != null)
  {
    widget = SocialLayout();
  } else {
    widget = SocialLoginScreen();
  }
  runApp(MyApp(
    isDark: isDark,
    startWidget: widget,
  ));
}

class MyApp extends StatelessWidget
{

  final bool? isDark;
  final Widget startWidget;


  const MyApp({
    super.key,
    required this.isDark,
    required this.startWidget,
  });
  @override
  Widget build(BuildContext context)
  {
  return MultiBlocProvider(
    providers: [
      BlocProvider(
          create: (context) => AppCubit()),
      BlocProvider(
          create: (context) => NewsCubit()..getBusiness()..getSports()..getHealth()),
      BlocProvider(
          create: (context) => SocialCubit()..getUserData()),
    ],
    child: BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context,state) {
        return MaterialApp(
          debugShowCheckedModeBanner: false ,
          theme: ligthTheme,
          themeMode: ThemeMode.light,
          darkTheme: darkTheme,
          home: startWidget,

        );
      },
    ),
  );
  }

}