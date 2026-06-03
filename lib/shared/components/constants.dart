// POST
// UPDATE
// DELETE
// GET

// base url : https://newsapi.org/
// method (url) : v2/top-headlines?
// queries : country=eg&category=business&apikey=65f7f556ec76449fa7dc7c0069f040ca


// https://gnews.io/api/v4/search?q=tesla&lang=en&max=10&token=35a8918e9b9499523d34635d3e2786e9

import 'package:udemy/modules/shop_app/login/shop_login_screen.dart';
import 'package:udemy/shared/components/componentes.dart';
import 'package:udemy/shared/network/local/cache_helper.dart';


void signOut(context)
{
  CacheHelper.removeData(key: 'token').then((value) {
    if(value!)
    {
      navigateAndFinish(context, ShopLoginScreen());
    }
  });
}
String? token;

String? uId = '';


