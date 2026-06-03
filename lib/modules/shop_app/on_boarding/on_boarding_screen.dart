import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:udemy/modules/shop_app/login/shop_login_screen.dart';
import 'package:udemy/shared/components/componentes.dart';
import 'package:udemy/shared/network/local/cache_helper.dart';
import 'package:udemy/shared/styles/colors.dart';

class BoardingModel
{
  final String image;
  final String title;
  final String body;

  BoardingModel ({
    required this.image,
    required this.title,
    required this.body,
});
}
class OnBoardingScreen extends StatefulWidget {
  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  var boardController = PageController();

  List<BoardingModel> boarding = [
    BoardingModel(
        image: 'assets/Image/onBoard_1.jpg',
        title: 'On Board 1',
        body: 'On Board 1 body'),
    BoardingModel(
        image: 'assets/Image/onBoard_1.jpg',
        title: 'On Board 2',
        body: 'On Board 2 body'),
    BoardingModel(
        image: 'assets/Image/onBoard_1.jpg',
        title: 'On Board 3',
        body: 'On Board 3 body'),
  ];

  bool isLast = false;

  void submit()
  {
    CacheHelper.saveData(key: 'onBoarding', value: true).then((value) {
      navigateAndFinish(
          context,
          ShopLoginScreen()
      );
    }).catchError((error) {
      print(error.toString());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          defaultTextButton(
            function: submit,
            text: 'skip',),

        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(27.0),
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                onPageChanged: (index) {
                  if(index ==boarding.length -1)
                    {
                      setState(() {
                        isLast = true;
                      });
                    }
                  else
                  {
                    setState(() {
                      isLast = false;
                    });
                  }

                },
                physics: BouncingScrollPhysics(),
                controller: boardController,
                itemBuilder: (context, index) => buildBoardingItme(boarding[index]),
                itemCount: boarding.length,
              ),
            ),
            SizedBox(
              height: 40.0,
            ),
            Row(
              children: [
                SmoothPageIndicator(
                  controller: boardController,
                  count: boarding.length,
                  effect: ExpandingDotsEffect(
                    dotColor: Colors.grey,
                    activeDotColor: defaultColor,
                    dotHeight: 10,
                    dotWidth: 10,
                    expansionFactor: 4,
                    spacing: 5.0
                  ),
                ),
                Spacer(),
                FloatingActionButton(
                  onPressed: ()
                  {
                    if(isLast)
                      {
                        submit();
                      } else
                      {
                        boardController.nextPage
                          (
                          duration: Duration(
                            milliseconds: 700,
                          ),
                          curve: Curves.fastLinearToSlowEaseIn,
                        );
                      }
                  },
                  child: Icon(
                    Icons.arrow_forward_rounded,
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildBoardingItme(BoardingModel model) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(
        child: Image(
          image: AssetImage('${model.image}'),
        ),
      ),
      SizedBox(
        height: 30.0,
      ),
      Text(
        '${model.title}',
        style: TextStyle(
          fontSize: 24.0,
        ),
      ),
      SizedBox(
        height: 15.0,
      ),
      Text(
        '${model.body}',
        style: TextStyle(
          fontSize: 18.0,
        ),
      ),
    ],
  );
}
