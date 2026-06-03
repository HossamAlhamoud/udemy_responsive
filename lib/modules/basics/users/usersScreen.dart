import 'package:flutter/material.dart';
import 'package:udemy/models/user/user_model.dart';

class usersScreen extends  StatelessWidget {
  final List<UserModel> users=[
    UserModel(
      id: 1,
      name: 'Hossam AL Hamoud',
      phone: '+963934838874'
    ),
    UserModel(
        id: 2,
        name: 'Leen Hasan',
        phone: '+963993720640'
    ),
    UserModel(
        id: 3,
        name: 'Haidar AL Hamoud',
        phone: '+963993178291'
    ),
    UserModel(
        id: 4,
        name: 'Layal Hasan',
        phone: '+963988371831'
    ),
    UserModel(
        id: 5,
        name: 'Ali',
        phone: '+963987654321'
    ),
    UserModel(
        id: 1,
        name: 'Hossam AL Hamoud',
        phone: '+963934838874'
    ),
    UserModel(
        id: 2,
        name: 'Leen Hasan',
        phone: '+963993720640'
    ),
    UserModel(
        id: 3,
        name: 'Haidar AL Hamoud',
        phone: '+963993178291'
    ),
    UserModel(
        id: 4,
        name: 'Layal Hasan',
        phone: '+963988371831'
    ),
    UserModel(
        id: 5,
        name: 'Ali',
        phone: '+963987654321'
    ),
    UserModel(
        id: 1,
        name: 'Hossam AL Hamoud',
        phone: '+963934838874'
    ),
    UserModel(
        id: 2,
        name: 'Leen Hasan',
        phone: '+963993720640'
    ),
    UserModel(
        id: 3,
        name: 'Haidar AL Hamoud',
        phone: '+963993178291'
    ),
    UserModel(
        id: 4,
        name: 'Layal Hasan',
        phone: '+963988371831'
    ),
    UserModel(
        id: 5,
        name: 'Ali',
        phone: '+963987654321'
    ),
  ];
  usersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          'Users',
          style: TextStyle(
            color: Colors.white,
          ),
          ),
        ),
      body: ListView.separated(
          itemBuilder: (context,index) => BuildUserItem(users[index]),
          separatorBuilder: (context,index) => Container(
            width: double.infinity,
            height: 1.0,
            color: Colors.grey[300],
          ),
          itemCount:users.length)
      );
  }

Widget BuildUserItem(UserModel user) => Padding(
  padding: const EdgeInsets.all(8.0),
  child: Row(
    children: [
      CircleAvatar(
        backgroundColor: Colors.blue,
        radius: 25.0,
        child: Text(
          '${user.id}',
          style: TextStyle(
              fontSize: 25.0,
              color: Colors.white
          ),
        ),
      ),
      SizedBox(
        width: 20.0,

      ),
      Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${user.name}',
            style: TextStyle(
              fontSize: 20.0,
              color: Colors.black,
            ),
          ),
          SizedBox(
            height: 0.0,
          ),
          Text(
            '${user.phone}',
          ),
        ],
      ),
    ],
  ),
);
}
