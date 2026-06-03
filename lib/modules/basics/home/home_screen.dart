import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context)
  {
    return  Scaffold
    (
      appBar: AppBar(
      leading: Icon(
        Icons.menu,
        ),
        title: Text(
            'First App'
        ),
        actions: [

          IconButton(
              onPressed: ()
              {
                print('search');
              },
              icon:Icon(
              Icons.search,
              ),),
          IconButton(
              onPressed: ()
        {
                print('NotificationButton');
        },
              icon:Icon(
          Icons.notification_important,
        ), )
        ],
        backgroundColor:Colors.blue,
        centerTitle: true,
        elevation: 100,
      ),

      body: SingleChildScrollView(
        child: Column(
         
         children: [
           Padding(
             padding: const EdgeInsets.all(30.0),
             child: Container(
               decoration: BoxDecoration(
                 borderRadius: BorderRadius.circular(20.0),
               ),
               clipBehavior: Clip.antiAliasWithSaveLayer,
               child: Stack(
                 alignment: Alignment.bottomCenter,
                 children: [
                   Image(
                        image:NetworkImage('https://www.wallart.com/media/catalog/product/cache/5b18b93ddbe5d6592c6b175f41d24454/w/0/w02842-small.jpg') ,
                    width: 200.0,
                    height: 200.0,
                    fit: BoxFit.cover,
                   ),
                   Container(
                     padding: EdgeInsets.symmetric(
                       vertical: 5.0,
                     ),
                     width: 200.0,
                     color: Colors.black.withOpacity(.6),
                     child: Text(
                           'Lavender',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 20.0,
                              color: Colors.white,
                            ),

                       ),
                   ),
                 ],
               ),
             ),
           ),
             ],
             ),
      ),

    );
  }

}

