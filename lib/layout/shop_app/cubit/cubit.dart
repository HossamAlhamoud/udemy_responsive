import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:udemy/layout/shop_app/cubit/states.dart';
import 'package:udemy/models/shop_app/categories_model.dart';
import 'package:udemy/models/shop_app/home_model.dart';
import 'package:udemy/models/shop_app/favorites_model.dart';
import 'package:udemy/models/shop_app/login_model.dart';
import 'package:udemy/modules/shop_app/cateogries/cateogries_screen.dart';
import 'package:udemy/modules/shop_app/favourites/favourites_sceern.dart';
import 'package:udemy/modules/shop_app/products/products_screen.dart';
import 'package:udemy/modules/shop_app/settings/settings_screen.dart';
import 'package:udemy/shared/components/constants.dart';
import 'package:udemy/shared/network/end_points.dart';
import 'package:udemy/shared/network/remote/dio_helper.dart';
import 'package:udemy/models/shop_app/change_favorites_model.dart';

class ShopCubit extends Cubit<ShopStates> {
  ShopCubit() : super (ShopInitialState());

  static ShopCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;

  List<Widget> bottomScreens= [
    ProductsScreen(),
    CateogriesScreen(),
    FavouritesScreen(),
    SettingsScreen(),
  ];

  void ChangeBottom(int index)
  {
    currentIndex = index;
    emit(ShopChangeBottomNavState());
  }
  HomeModel? homeModel;

  Map<int , bool> favorites = {};
  void getHomeData()
  {
    emit(ShopLoadingHomeState());

    DioHelper.getData(
      url: HOME,
      token: token,
    ).then((value)
    {homeModel= HomeModel.fromJson(value.data);

      homeModel?.data?.products.forEach((element)
      {
        favorites.addAll({
          element.id!: element.in_favorites!,
        });
      });
      emit(ShopSuccessHomeState());
    }).catchError((error)
    {
      emit(ShopErrorHomeState());
    });
  }

  CategoriesModel? categoriesModel;

  void getCategories()
  {
    DioHelper.getData(
      url: GET_CATEGORIES,
      token: token,
    ).then((value)
    {
      categoriesModel= CategoriesModel.fromJson(value.data);
      emit(ShopSuccessCategoriesState());
    }).catchError((error)
    {
      emit(ShopErrorCategoriesState());
    });
  }

  late ChangeFavoritesModel changeFavoritesModel;

  void changeFavorites(int productId)
  {
    favorites[productId] = !favorites[productId]!;

    emit(ShopChangeFavoritesState());
    DioHelper.postData(
        url: FAVORITES,
        data: {
          'product_id' : productId,
        },
        token: token,
    )
      .then((value) {
        changeFavoritesModel = ChangeFavoritesModel.formJson(value.data);
        if(!changeFavoritesModel.status)
          {
            favorites[productId] = !favorites[productId]!;
          } else {
            getFavorites();
          }
        emit(ShopSuccessChangeFavoritesState(changeFavoritesModel));
    })
      .catchError((error){
      favorites[productId] = !favorites[productId]!;
      emit(ShopErrorChangeFavoritesState());
    });
  }

  FavoritesModel? favoritesModel;

  void getFavorites()
  {
    if (token == null || token!.isEmpty) return;

    emit(ShopLoadingGetFavoritesState());

    DioHelper.getData(
      url: FAVORITES,
      token: token,
    ).then((value)
    {
      favoritesModel = FavoritesModel.fromJson(value.data);
      emit(ShopSuccessGetFavoritesState());
    }).catchError((error)
    {
      emit(ShopErrorGetFavoritesState());
    });
  }

  ShopLoginModel? usermodel;

  void getUserData()
  {
    if (token == null || token!.isEmpty) return;

    emit(ShopLoadingUserDataState());

    DioHelper.getData(
      url: PROFILE,
      token: token,
    ).then((value)
    {
      usermodel = ShopLoginModel.fromJson(value.data);
      emit(ShopSuccessUserDataState(usermodel));
    }).catchError((error)
    {
      emit(ShopErrorUserDataState());
    });
  }

  void UpdateUserData({
    required String name,
    required String email,
    required String phone,
  })
  {
    if (token == null || token!.isEmpty) return;

    emit(ShopLoadingUpdateUserState());

    DioHelper.putData(
      url: UPDATE_PROFILE,
      token: token,
      data: {
        'name' : name,
        'email' : email,
        'phone' : phone,
      },
    ).then((value)
    {
      usermodel = ShopLoginModel.fromJson(value.data);
      emit(ShopSuccessUpdateUserState(usermodel));
    }).catchError((error)
    {
      emit(ShopErrorUpdateUserState());
    });
  }
}