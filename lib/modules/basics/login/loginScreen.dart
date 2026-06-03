import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:udemy/shared/components/componentes.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var emailController = TextEditingController ();

  var passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  bool isPassword = true;

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
            child: Center(
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    Text(
                    'Login',
                     style: TextStyle(
                       fontSize: 40.0,
                       fontWeight: FontWeight.bold,
                     ),
                  ),
                  SizedBox(
                    height: 40.0,
                  ),
                  defaultFormField(
                    controller: emailController,
                    type: TextInputType.text,
                    validate: (value)
                    {
                      if(value == null || value.isEmpty)
                      {
                        return 'Email must not be Empty';
                      }
                      return null;
                    },
                    label: 'Email',
                    prefix: Icons.email,
                  ),
                  SizedBox(
                    height: 15.0,
                  ),
                  defaultFormField
                    (
                      controller: passwordController,
                      type: TextInputType.text,

                      validate: (value)
                      {
                        if(value == null || value.isEmpty)
                        {
                          return 'Password must not be Empty';
                        }
                        return null;
                      },
                      suffix: isPassword ? Icons.visibility : Icons.visibility_off,
                      isPassword: isPassword,
                      suffixPressed: ()
                      {
                        setState(() {
                          isPassword = !isPassword;
                        });
                      },
                      label: 'Password',
                      prefix: Icons.lock,
                    ),
                  SizedBox(
                    height: 20.0,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    width: double.infinity,
                    child: MaterialButton(
                        onPressed: ()
                        {
                         if(formKey.currentState!.validate())
                           {
                             print(emailController.text);
                             print(passwordController.text);
                           };
                        },
                      child: Text(
                        'Login',
                        style: TextStyle
                          (
                          color: Colors.white
                        ),

                      ),
                    ),
                  ),
                  // defaultButton(
                  //     function: ()
                  //     {
                  //           if (formKey.currentState != null && formKey.currentState!.validate() )
                  //             {
                  //               print(emailController.text);
                  //               print(passwordController.text);
                  //             };
                  //     },
                  //     text:'login'
                  // ),
                  SizedBox(
                    height: 10.0,
                  ),
                  defaultButton
                    (
                      function: ()
                      {
                        print(emailController.text);
                        print(passwordController.text);
                      },
                      text:'register'
                  ),
                  SizedBox(
                    height: 15.0,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Don\'t have an account?'),
                      TextButton(onPressed:(){}, child: Text(
                        'Register Now'
                      ),),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
