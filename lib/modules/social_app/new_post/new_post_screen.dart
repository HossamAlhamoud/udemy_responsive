import 'package:flutter/material.dart';
import 'package:udemy/shared/components/componentes.dart';

class NewPostScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: defaultAppBar(
        context: context,
        title: 'Create Post',
      ),
    );
  }
}
