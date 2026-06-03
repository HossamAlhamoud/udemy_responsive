import 'package:udemy/models/shop_app/login_model.dart';

abstract class ShopLoginStates {}

class ShopLoginInitialState extends ShopLoginStates {}

class ShopLoginLoadingState extends ShopLoginStates {}

class ShopLoginSuccessState extends ShopLoginStates {
  final ShopLoginModel loginModel;

  ShopLoginSuccessState(this.loginModel);
}

class ShopLoginErorrState extends ShopLoginStates
{
  final String error;

  ShopLoginErorrState(this.error);
}

class ShopLoginChangePasswordVisibilityState extends ShopLoginStates {}
