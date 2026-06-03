import 'package:flutter/material.dart';
import 'package:udemy/shared/styles/icon_broken.dart';

class FeedsScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      child: Column(
        children: [
          Card(
            elevation: 20.0,
            margin: EdgeInsets.all(6.0),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            child: Stack(
              alignment: AlignmentDirectional.centerStart,
              children: [
                Image(
                  image: NetworkImage(
                      'https://img.freepik.com/premium-photo/image-young-happy-woman-standing-blue-wall-woman-peep-out-hole-wall-looking-side-take-selfie-mobile-phone_192729-1256.jpg?uid=R238999405&ga=GA1.1.2076520796.1775904064&w=740&q=80'
                  ),
                  fit: BoxFit.cover,
                  height: 200.0,
                  width: double.infinity,
                ),
                Container(
                  margin: EdgeInsets.only(
                    left: 15.0,
                    bottom: 25.0,
                  ),
                  child: Text(
                    'communicate\nwith friends',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ]
            ),
          ),
          ListView.separated(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) => buildPostItem(context),
            separatorBuilder: (context, index) => SizedBox(
              height: 8.0,
            ),
            itemCount: 10,
          ),
          SizedBox(
            height: 5.0,
          ),
        ],
      ),
    );
  }
  Widget buildPostItem(context) => Card(
    elevation: 15.0,
    clipBehavior: Clip.antiAliasWithSaveLayer,
    margin: EdgeInsets.symmetric(
      horizontal: 6.0,
    ),
    child: Padding(
      padding: const EdgeInsets.all(6.0),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 25.0,
                backgroundImage: NetworkImage(
                    'https://img.freepik.com/free-photo/pretty-young-model-fashion-t-shirt-hat-transperent-glasses-with-phone-her-hands-isolated-green-background_231208-4913.jpg?uid=R238999405&ga=GA1.1.2076520796.1775904064&w=740&q=80'),
              ),
              SizedBox(
                width: 15.0,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'mary Ali',
                          style: TextStyle(
                            height: 1.3,
                          ),
                        ),
                        SizedBox(
                          width: 2.0,
                        ),
                        Icon(
                          Icons.check_circle,
                          color: Colors.blueAccent,
                          size: 15.0,
                        ),
                      ],
                    ),
                    Text(
                      'April 11, 2026 at 15:57 pm',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 15.0,
              ),
              IconButton(
                onPressed: (){},
                icon: Icon(
                  Icons.more_horiz,
                  size: 20.0,
                ),
              ),

            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 10.0,
            ),
            child: Container(
              width: double.infinity,
              height: 1.0,
              color: Colors.grey[300],
            ),
          ),
          Text(
            'Music is a universal language, but English songs hold a unique position in global culture. From the catchy beats of Pop to the soulful storytelling of Country, English music transcends borders and connects people from different backgrounds.',
            style: TextStyle(
              height: 1.2,
              fontSize: 16.0,
              fontWeight: FontWeight.w500,
            ),
          ),
          Container(
            height: 150.0,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.0),
              image: DecorationImage(
                image: NetworkImage(
                  'https://img.freepik.com/free-photo/beautiful-female-model-listening-music-headphones-holding-lolipop-mobile-phone-posing-sunglasses-standing-pink-background_1258-300448.jpg',
                ),
                fit: BoxFit.cover,

              ),
            ),
          ),
          SizedBox(
            height: 5.0,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 10.0,
            ),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 5.0,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            IconBroken.Heart,
                            color: Colors.red,
                            size: 20.0,
                          ),
                          SizedBox(
                            width: 5.0,
                          ),
                          Text(
                            '1200',
                            style: TextStyle(
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                    onTap: () {},
                  ),
                ),

                Expanded(
                  child: InkWell(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 5.0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Icon(
                            IconBroken.Chat,
                            color: Colors.amber,
                            size: 20.0,
                          ),
                          SizedBox(
                            width: 5.0,
                          ),
                          Text(
                            '1200 comment',
                            style: TextStyle(
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                    onTap: () {},
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              bottom: 2.0,
            ),
            child: Container(
              width: double.infinity,
              height: 1.0,
              color: Colors.grey[300],
            ),
          ),
          SizedBox(
            height: 5.0,
          ),
          Row(
            children: [
              Expanded(
                child: InkWell(
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 20.0,
                        backgroundImage: NetworkImage(
                            'https://img.freepik.com/free-photo/pretty-young-model-fashion-t-shirt-hat-transperent-glasses-with-phone-her-hands-isolated-green-background_231208-4913.jpg?uid=R238999405&ga=GA1.1.2076520796.1775904064&w=740&q=80'),
                      ),
                      SizedBox(
                        width: 15.0,
                      ),
                      Text(
                        'Write a comment ...',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                  onTap: () {},
                ),
              ),
              InkWell(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 5.0,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        IconBroken.Heart,
                        color: Colors.red,
                        size: 20.0,
                      ),
                      SizedBox(
                        width: 5.0,
                      ),
                      Text(
                        'Like',
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ),
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
