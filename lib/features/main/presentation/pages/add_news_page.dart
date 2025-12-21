import 'package:flutter/material.dart';

class AddNewsPage extends StatefulWidget {
  const AddNewsPage({ Key? key }) : super(key: key);

  @override
  _AddNewsPageState createState() => _AddNewsPageState();
}

class _AddNewsPageState extends State<AddNewsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Add News'),),);
  }
}