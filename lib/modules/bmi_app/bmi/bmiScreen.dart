import 'dart:math';
import 'package:flutter/material.dart';
import 'package:udemy/modules/bmi_app/bmi_result/bmi_ResultScreen.dart';
class bmiScreen extends StatefulWidget {

  @override
  State<bmiScreen> createState() => _bmiScreenState();
}
bool isMale = true;
double haight = 120.0;
int weight = 40;
int age = 18;
class _bmiScreenState extends State<bmiScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text('BMI Calculator',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child:
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: ()
                      {
                       setState(()
                       {
                        isMale = true;
                       });
                      },
                      child: Container(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image(
                                image: AssetImage('Image/male.png'),
                              height: 90.0,
                              width: 90.0,
                            ),
                            SizedBox(
                              height: 5.0,
                            ),
                            Text(
                              'MALE',
                              style: TextStyle(
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.0),
                          color: isMale ? Colors.blue : Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 20.0,
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: ()
                      {
                        setState(()
                        {
                         isMale =false;
                        });
                      },
                      child: Container(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image(
                              image: AssetImage('Image/female.png',),
                              height: 90.0,
                              width: 90.0,
                            ),
                            SizedBox(
                              height: 5.0,
                            ),
                            Text(
                              'FEMALE',
                              style: TextStyle(
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.0),
                          color: isMale ? Colors.grey : Colors.blue,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
              ),
              child: Container(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('HEIGHT',
                    style:TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20.0,
                    )
                      ,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text('${haight.round()}',
                        style: TextStyle(
                          fontSize: 30.0,
                          fontWeight: FontWeight.bold,
                        ),
                        ),
                        SizedBox(
                          height: 5.0,
                        ),
                        Text('CM',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15.0,
                        ),
                        ),
                      ],
                    ),
                    Slider(
                      value: haight,
                      max: 240.0,
                      min: 80.0,
                      onChanged: (value) {
                        setState(()
                        {
                         haight = value;
                        });
                      } ,
                    ),
                  ],
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.0,),
                  color: Colors.grey,
                ),

              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'WEIGHT',
                            style: TextStyle(
                              fontSize: 27.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '$weight',
                            style: TextStyle(
                              fontSize: 23.0,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              FloatingActionButton(onPressed: ()
                              {
                                setState(()
                                {
                                  weight--;
                                });
                              },
                              child: Icon(Icons.remove,
                                color: Colors.white,
                              ),
                                heroTag: 'Weight-',
                                mini: true,
                              ),
                              FloatingActionButton(onPressed: ()
                              {
                                setState(() {
                                  weight++;
                                });
                              },
                                child: Icon(Icons.add,
                                  color: Colors.white,
                                ),
                                heroTag: 'Weight+',
                                mini: true,
                              ),

                            ],
                          ),
                        ],
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.0,),
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 20.0,
                  ),
                  Expanded(
                    child: Container(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'AGE',
                            style: TextStyle(
                              fontSize: 27.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '$age',
                            style: TextStyle(
                              fontSize: 23.0,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              FloatingActionButton(onPressed: ()
                              {
                                setState(() {
                                  age--;
                                });
                              },
                                child: Icon(Icons.remove,
                                color: Colors.white,
                                ),
                                heroTag: 'Age-',
                                mini: true,
                              ),
                              FloatingActionButton(onPressed: ()
                              {
                                setState(()
                                {
                                  age++;
                                });
                              },
                                child: Icon(Icons.add,
                                  color: Colors.white,
                                ),
                                heroTag: 'Age+',
                                mini: true,
                              ),

                            ],
                          ),
                        ],
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.0,),
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            height: 100.0,
            width: double.infinity,
            child: MaterialButton(
                onPressed: ()
                {
                  double result = weight / pow(haight / 100, 2);
                  print(result.round());

                  Navigator.push(context,
                  MaterialPageRoute(
                      builder: (context) => bmi_ResultScreen(
                        result: result.round(),
                        age: age,
                        ismale: isMale,
                      ),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(
                    bottom: 40.0
                  ),
                  child: Text(
                    'CALCULATE',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20.0,
                    ),
                  ),
                ),
                color: Colors.blue,
            ),
          )
        ],
      ),
    );
  }
}
