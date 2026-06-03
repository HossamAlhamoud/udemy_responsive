import 'package:flutter/material.dart';

class Messengerscreen extends StatelessWidget {
  const Messengerscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        titleSpacing: 18.0,
        backgroundColor: Colors.black,
        title: Row(
          children: [
            CircleAvatar(
              radius: 20.0,
              backgroundImage: NetworkImage('https://scontent-hou1-1.xx.fbcdn.net/v/t39.30808-6/487808863_4135533366693371_5855626375950068129_n.jpg?stp=dst-jpg_s960x960_tt6&_nc_cat=110&ccb=1-7&_nc_sid=cc71e4&_nc_ohc=4hVb3EJCpvMQ7kNvwGmF-rq&_nc_oc=Adn3qkAb3OTS7UltOn2PFhcXzgr4IGJPMI8DfF2KPwubFoNR0AEW6aqS3dNQtnuzjg0&_nc_zt=23&_nc_ht=scontent-hou1-1.xx&_nc_gid=RTMqDGi3svO56xh0T4_DlQ&oh=00_AfVC1aftqh-D6fWjNVN0TWSkmJE7SD3jSfm2wRCZJkzh9w&oe=68A118A2'),
            ),
            SizedBox(
              width: 10.0,
            ),
            Text('Chats',
            style: TextStyle(
              color: Colors.white,
            ),),
          ],
        ),
        actions: [
          IconButton(onPressed: (){} , icon: CircleAvatar(
            radius: 15.0,
            backgroundColor: Colors.black,
            child: Icon(
              Icons.camera_alt,
              color: Colors.white,
            ),
          )),
          IconButton(onPressed: (){}, icon: CircleAvatar(
            backgroundColor:Colors.black,
            radius: 15.0,
            child: Icon(
              Icons.edit,
              color: Colors.white,
            ),
          ),),
        ],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(7.0),
                  height: 40.0,
                  decoration: BoxDecoration(
                    color:Colors.grey[700],
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  child: Row(
                   children: [
                     Icon(Icons.search,
                     color: Colors.white,),
                     SizedBox(
                       width: 10.0,
                     ),
                     Text('Search',
                     style: TextStyle(
                       color: Colors.white
                     ),),
                   ],
                  ),
                ),
                SizedBox(
                  height: 20.0,
                ),
                Container(
                height: 95.0,
                child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) =>  BildStoryItem(),
                    separatorBuilder: (context, index ) => SizedBox(
                      width: 5.0,
                    ),
                    itemCount: 10,
                ),
              ),
                ListView.separated(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context,index) => BildChatItem(),
                    separatorBuilder: (context,index) => SizedBox(
                      height: 4.0,
                    ),
                    itemCount: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget BildStoryItem() => Row(
    children: [
      Container(
        width: 60.0,
        child: Column(
          children: [
            Stack(
              alignment: AlignmentDirectional.bottomEnd,
              children: [
                CircleAvatar(
                  radius: 27.0,
                  backgroundImage: NetworkImage('https://scontent-nrt1-2.xx.fbcdn.net/v/t39.30808-6/487808863_4135533366693371_5855626375950068129_n.jpg?stp=dst-jpg_s960x960_tt6&_nc_cat=110&ccb=1-7&_nc_sid=cc71e4&_nc_ohc=k1qOnWyEdqYQ7kNvwFdR-23&_nc_oc=AdlAkzKoUvrDZgzIaWneRt_c1vmHz0IUMdlbycfak8hf4GwcjSAeyfKax5ugHQSMCgU&_nc_zt=23&_nc_ht=scontent-nrt1-2.xx&_nc_gid=GOvGMXWPz5OcV5xUV8fi_g&oh=00_AfXjD-aMXnSpNfl6hpTapqb2MFU0F4IUSxMioOZlGhImrA&oe=68ABDCE2') ,
                ),
                CircleAvatar(
                  radius: 8.0,
                  backgroundColor: Colors.black,
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: 3.0,
                    bottom: 3.0,
                  ),
                  child: CircleAvatar(
                    radius: 5.0,
                    backgroundColor: Colors.green,
                  ),
                ),
              ],
            ),
            SizedBox(
                width: 5.0
            ),
            Text('Hossam Al-Hamoud',
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    ],
  );
  Widget BildChatItem() => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Stack(
        alignment: AlignmentDirectional.bottomEnd,
        children: [
          CircleAvatar(
            radius: 28.0,
            backgroundImage: NetworkImage('https://scontent-hou1-1.xx.fbcdn.net/v/t39.30808-6/487808863_4135533366693371_5855626375950068129_n.jpg?stp=dst-jpg_s960x960_tt6&_nc_cat=110&ccb=1-7&_nc_sid=cc71e4&_nc_ohc=4hVb3EJCpvMQ7kNvwGmF-rq&_nc_oc=Adn3qkAb3OTS7UltOn2PFhcXzgr4IGJPMI8DfF2KPwubFoNR0AEW6aqS3dNQtnuzjg0&_nc_zt=23&_nc_ht=scontent-hou1-1.xx&_nc_gid=RTMqDGi3svO56xh0T4_DlQ&oh=00_AfVC1aftqh-D6fWjNVN0TWSkmJE7SD3jSfm2wRCZJkzh9w&oe=68A118A2'),
          ),
          CircleAvatar(
            radius: 8.0,
            backgroundColor: Colors.black,
          ),
          Padding(
            padding: const EdgeInsetsDirectional.only(
              end: 3.0,
              bottom: 3.0,
            ),
            child: CircleAvatar(
              radius: 5.0,
              backgroundColor: Colors.green,
            ),
          ),
        ],
      ),
      SizedBox(
        width: 7.0,
      ),
      Padding(
        padding: EdgeInsetsDirectional.only(
          top: 4.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hossam Al Hamoud',
              style: TextStyle(
                fontSize: 18.0,
                color: Colors.white,
              ),
            ),
            Row(
              children: [
                Text('Hello bro',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
                SizedBox(
                  width: 2.0,
                ),
                Text('.',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
                SizedBox(
                  width: 2.0,
                ),
                Text('09:30',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      Padding(
        padding: const EdgeInsetsDirectional.only(
          start: 70.0,
          top: 20.0
        ),
        child: CircleAvatar(
          radius: 5.0,
          backgroundColor: Colors.blue,
        ),
      ),
    ],
  );

}
