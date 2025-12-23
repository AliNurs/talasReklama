import 'package:flutter/material.dart';

class ExamplePage extends StatefulWidget {
  const ExamplePage({ Key? key }) : super(key: key);

  @override
  _ExamplePageState createState() => _ExamplePageState();
}

class _ExamplePageState extends State<ExamplePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('Example', style: TextStyle(fontSize: 24),)),
    );
  }
}